import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../core/android_core.dart';
import '../core/updates.dart';
import '../update_manifest.dart';

/// NyxonFX's native half of the in-app update (android/.../NyxUpdater.kt,
/// channel nyx/updater). A fake stands in for it in tests.
class NyxUpdaterPlatform {
  const NyxUpdaterPlatform();

  static const _channel = MethodChannel('nyx/updater');

  /// The folder the APK is downloaded to: the cache's updates folder,
  /// which the FileProvider shares with the package installer.
  Future<String> updatesDir() async =>
      await _channel.invokeMethod<String>('updatesDir') ?? '';

  /// Whether Android lets the app install packages ("Install unknown
  /// apps" on Android 8+).
  Future<bool> canInstall() async =>
      await _channel.invokeMethod<bool>('canInstall') ?? false;

  /// Opens "Install unknown apps" for this app.
  Future<bool> openInstallSettings() async =>
      await _channel.invokeMethod<bool>('openInstallSettings') ?? false;

  /// The file's SHA-256 in lowercase hex.
  Future<String> sha256(String path) async =>
      await _channel.invokeMethod<String>('sha256', {'path': path}) ?? '';

  /// Opens the package installer for [path]: 'started', 'permission' (the
  /// setting is off; its page opened), or 'failed'.
  Future<String> install(String path) async =>
      await _channel.invokeMethod<String>('install', {'path': path}) ??
      'failed';
}

/// Where an in-app update stands.
enum ApkPhase {
  /// Not started yet, or cancelled.
  idle,
  downloading,

  /// Checking the size and the checksum.
  verifying,

  /// Downloaded and checked: the installer opens (or opened).
  ready,

  /// Android asks the user to allow installs from NyxonFX first.
  permission,
  failed,
}

/// Why an in-app update failed.
enum ApkFailure { network, checksum, install }

/// The phone's processor type, for the APK to download.
@visibleForTesting
Future<String> Function() apkAbi = () =>
    AndroidCore.abi().catchError((Object _) => '');

/// The APK of [release] for processor [abi]: its link, its file name and,
/// when the manifest gives them, its size and SHA-256. The same choice as
/// [downloadUrl] (the processor's own APK, else the universal one), but
/// the version's own file rather than the newest release's, so the
/// checksum list of this version applies.
ReleaseDownload apkAsset(Release release, String abi) {
  if (release.downloads.isNotEmpty) {
    final key = release.downloads.containsKey(abi) ? abi : 'universal';
    final asset = release.downloads[key];
    if (asset == null) {
      throw const FormatException('No download for this system');
    }
    return asset;
  }
  final url = apkUrl(release.url, abi);
  return ReleaseDownload(url.substring(url.lastIndexOf('/') + 1), url);
}

/// The SHA-256 for [file] in a checksum list (`<hex>  <name>` or
/// `<hex> *<name>` per line), lowercased; '' when it is not listed.
String checksumFor(String sums, String file) {
  for (final line in const LineSplitter().convert(sums)) {
    final m = RegExp(r'^([0-9a-fA-F]{64})\s+\*?(.+?)\s*$').firstMatch(line);
    if (m != null && m[2] == file) return m[1]!.toLowerCase();
  }
  return '';
}

/// The links to try for [url], in order: itself, then through each of the
/// manifest's [mirrors] (prefixes put before a GitHub link).
List<String> downloadSources(String url, List<String>? mirrors) => [
  url,
  if (url.startsWith('https://github.com/'))
    for (final m in mirrors ?? const <String>[]) '$m$url',
];

/// Downloads one release's APK inside the app, with its progress, then
/// opens Android's package installer for it. One per version for the
/// app's run ([of]), so the dialog can close and open again on the same
/// download.
///
/// The app is left out of its own VPN (CoreService, PublicVpnService), so
/// the download goes over the phone's own network while the VPN runs; when
/// that fails and the VPN's local proxy is up ([Updates.proxy]), it tries
/// through it, then through the manifest's mirrors.
class ApkDownload extends ChangeNotifier {
  ApkDownload(
    this.release, {
    this.platform = const NyxUpdaterPlatform(),
    HttpClient Function()? client,
    String? Function()? proxy,
  }) : _client = client ?? HttpClient.new,
       _proxy = proxy ?? (() => Updates.proxy);

  static final _all = <String, ApkDownload>{};

  /// The download of [release] in this run, made on first use.
  static ApkDownload of(Release release) =>
      _all[release.version] ??= ApkDownload(release);

  @visibleForTesting
  static void reset() => _all.clear();

  final Release release;
  final NyxUpdaterPlatform platform;
  final HttpClient Function() _client;
  final String? Function() _proxy;

  ApkPhase phase = ApkPhase.idle;
  ApkFailure? failure;

  /// The reason, for a tooltip or a log.
  String detail = '';

  /// Bytes downloaded so far, and the file's size when known.
  int received = 0;
  int? total;

  /// The speed over the last few seconds, in bytes per second.
  int bytesPerSecond = 0;

  /// The downloaded APK, once [ApkPhase.ready].
  String? path;

  HttpClient? _http;
  StreamSubscription<List<int>>? _subscription;
  Completer<void>? _done;
  int _run = 0;

  /// The progress from 0 to 1, or null while the size is unknown.
  double? get fraction {
    final t = total;
    if (t == null || t <= 0) return null;
    return (received / t).clamp(0.0, 1.0);
  }

  bool get busy => phase == ApkPhase.downloading || phase == ApkPhase.verifying;

  /// The size the manifest gives the APK, before the download knows it.
  Future<int?> expectedSize() async {
    try {
      return apkAsset(release, await apkAbi()).size;
    } on FormatException {
      return null;
    }
  }

  /// Downloads the APK (again, after a failure or Cancel), checks it, and
  /// opens the installer.
  Future<void> start() async {
    if (busy) return;
    final run = ++_run;
    phase = ApkPhase.downloading;
    failure = null;
    detail = '';
    received = 0;
    bytesPerSecond = 0;
    path = null;
    notifyListeners();
    try {
      final asset = apkAsset(release, await apkAbi());
      total = asset.size;
      final dir = await platform.updatesDir();
      if (dir.isEmpty) throw const FileSystemException('No updates folder');
      final name = 'NyxonFX-${release.version}.apk';
      final file = File('$dir${Platform.pathSeparator}$name');
      _clearOthers(Directory(dir), name);
      await _download(asset, file, run);
      if (run != _run) return;
      phase = ApkPhase.verifying;
      notifyListeners();
      await _verify(asset, file);
      if (run != _run) return;
      path = file.path;
      phase = ApkPhase.ready;
      notifyListeners();
      await install();
    } on _Cancelled {
      // Cancel already said so.
    } on _ChecksumMismatch catch (e) {
      if (run != _run) return;
      _fail(ApkFailure.checksum, '$e');
    } on Exception catch (e) {
      if (run != _run) return;
      _fail(ApkFailure.network, '$e');
    }
  }

  /// Stops the download and deletes what it saved.
  void cancel() {
    if (!busy) return;
    _run++;
    _subscription?.cancel();
    _subscription = null;
    final done = _done;
    if (done != null && !done.isCompleted) {
      done.completeError(const _Cancelled());
    }
    _done = null;
    _http?.close(force: true);
    _http = null;
    phase = ApkPhase.idle;
    received = 0;
    bytesPerSecond = 0;
    notifyListeners();
  }

  /// Puts the download in a state, for tests and previews.
  @visibleForTesting
  void debugShow(
    ApkPhase phase, {
    int received = 0,
    int? total,
    int bytesPerSecond = 0,
  }) {
    this.phase = phase;
    this.received = received;
    this.total = total;
    this.bytesPerSecond = bytesPerSecond;
    notifyListeners();
  }

  /// Opens the installer for the downloaded APK; asks for the permission
  /// first when Android wants it.
  Future<void> install() async {
    final file = path;
    if (file == null) return;
    final String result;
    try {
      result = await platform.install(file);
    } on PlatformException catch (e) {
      _fail(ApkFailure.install, e.message ?? e.code);
      return;
    } on MissingPluginException catch (e) {
      _fail(ApkFailure.install, '$e');
      return;
    }
    switch (result) {
      case 'started':
        phase = ApkPhase.ready;
      case 'permission':
        phase = ApkPhase.permission;
      default:
        failure = ApkFailure.install;
        phase = ApkPhase.failed;
    }
    notifyListeners();
  }

  /// After the user came back from the settings: installs once allowed.
  Future<void> resumed() async {
    if (phase != ApkPhase.permission) return;
    bool allowed;
    try {
      allowed = await platform.canInstall();
    } on Exception {
      allowed = false;
    }
    if (allowed) await install();
  }

  Future<void> openSettings() async {
    try {
      await platform.openInstallSettings();
    } on Exception {
      // Nothing to open: the message still says what to allow.
    }
  }

  void _fail(ApkFailure why, String text) {
    failure = why;
    detail = text;
    phase = ApkPhase.failed;
    bytesPerSecond = 0;
    notifyListeners();
  }

  /// Deletes the APKs of other versions, left from earlier updates.
  static void _clearOthers(Directory dir, String keep) {
    try {
      for (final f in dir.listSync()) {
        if (f is File && f.path.endsWith('.apk') && !f.path.endsWith(keep)) {
          f.deleteSync();
        }
      }
    } on FileSystemException {
      // Only tidying.
    }
  }

  Future<void> _download(ReleaseDownload asset, File file, int run) async {
    final sources = downloadSources(asset.url, release.mirrors);
    final proxy = _proxy();
    // Directly first; then through the VPN's proxy; then the mirrors.
    final attempts = <({String url, String? proxy})>[
      (url: sources.first, proxy: null),
      if (proxy != null) (url: sources.first, proxy: proxy),
      for (final url in sources.skip(1)) (url: url, proxy: null),
    ];
    Object? last;
    for (final attempt in attempts) {
      if (run != _run) throw const _Cancelled();
      try {
        await _fetch(attempt.url, attempt.proxy, file, run);
        return;
      } on _Cancelled {
        rethrow;
      } on Exception catch (e) {
        last = e;
        received = 0;
        bytesPerSecond = 0;
        notifyListeners();
      }
    }
    throw last is Exception ? last : const HttpException('Download failed');
  }

  Future<void> _fetch(String url, String? proxy, File file, int run) async {
    final http = _http = _client()
      ..connectionTimeout = const Duration(seconds: 20)
      ..idleTimeout = const Duration(seconds: 20)
      ..findProxy = (_) => proxy == null ? 'DIRECT' : 'PROXY $proxy';
    try {
      final request = await http.getUrl(Uri.parse(url));
      request.headers.set(HttpHeaders.userAgentHeader, 'NyxonFX-updater');
      final response = await request.close();
      if (response.statusCode != HttpStatus.ok) {
        await response.drain<void>().catchError((Object _) {});
        throw HttpException('HTTP ${response.statusCode}', uri: request.uri);
      }
      if (run != _run) throw const _Cancelled();
      final length = response.contentLength;
      if (length > 0) total = length;
      final sink = file.openWrite();
      final done = _done = Completer<void>();
      var lastNotify = DateTime.now();
      final window = <(DateTime, int)>[(lastNotify, 0)];
      received = 0;
      _subscription = response
          .timeout(
            const Duration(seconds: 30),
            onTimeout: (s) {
              s.addError(const HttpException('The download stalled'));
              s.close();
            },
          )
          .listen(
            (chunk) {
              sink.add(chunk);
              received += chunk.length;
              final now = DateTime.now();
              if (now.difference(lastNotify).inMilliseconds >= 120) {
                lastNotify = now;
                window.add((now, received));
                while (window.length > 2 &&
                    now.difference(window.first.$1).inMilliseconds > 3000) {
                  window.removeAt(0);
                }
                final ms = now.difference(window.first.$1).inMilliseconds;
                if (ms > 0) {
                  bytesPerSecond = ((received - window.first.$2) * 1000 ~/ ms);
                }
                notifyListeners();
              }
            },
            onError: (Object e) {
              if (!done.isCompleted) done.completeError(e);
            },
            onDone: () {
              if (!done.isCompleted) done.complete();
            },
            cancelOnError: true,
          );
      try {
        await done.future;
      } finally {
        await sink.close();
      }
      if (run != _run) throw const _Cancelled();
      if (length > 0 && received != length) {
        throw HttpException('Got $received of $length bytes');
      }
      notifyListeners();
    } on _Cancelled {
      rethrow;
    } on Exception {
      if (run != _run) throw const _Cancelled();
      rethrow;
    } finally {
      if (run == _run) {
        _subscription = null;
        _done = null;
      }
      http.close(force: true);
      if (identical(_http, http)) _http = null;
    }
  }

  /// The file is not empty, has the manifest's size, and, when the release
  /// gives one (the manifest, or its checksum list), its SHA-256.
  Future<void> _verify(ReleaseDownload asset, File file) async {
    final size = await file.length();
    if (size == 0) throw const HttpException('The download is empty');
    if (asset.size != null && size != asset.size) {
      await _delete(file);
      throw _ChecksumMismatch('Size $size, expected ${asset.size}');
    }
    var expected = asset.sha256;
    if (expected.isEmpty && release.checksumsUrl.isNotEmpty) {
      expected = await _listedChecksum(asset.file);
    }
    if (expected.isEmpty) return;
    final actual = await platform.sha256(file.path);
    if (actual.toLowerCase() != expected) {
      await _delete(file);
      throw _ChecksumMismatch('SHA-256 $actual, expected $expected');
    }
  }

  /// [file]'s SHA-256 in the release's checksum list; '' when the list
  /// cannot be fetched or does not name it (the check is then skipped:
  /// Android itself still refuses an APK signed with another key).
  Future<String> _listedChecksum(String file) async {
    final proxy = _proxy();
    for (final p in [null, ?proxy]) {
      final http = _client()
        ..connectionTimeout = const Duration(seconds: 15)
        ..findProxy = (_) => p == null ? 'DIRECT' : 'PROXY $p';
      try {
        final request = await http.getUrl(Uri.parse(release.checksumsUrl));
        final response = await request.close().timeout(
          const Duration(seconds: 20),
        );
        if (response.statusCode != HttpStatus.ok) {
          await response.drain<void>().catchError((Object _) {});
          continue;
        }
        final text = await response
            .transform(utf8.decoder)
            .join()
            .timeout(const Duration(seconds: 20));
        return checksumFor(text, file);
      } on Exception {
        continue;
      } finally {
        http.close(force: true);
      }
    }
    return '';
  }

  static Future<void> _delete(File file) async {
    try {
      await file.delete();
    } on FileSystemException {
      // Already gone.
    }
  }

  @override
  void dispose() {
    cancel();
    super.dispose();
  }
}

class _Cancelled implements Exception {
  const _Cancelled();
}

class _ChecksumMismatch implements Exception {
  const _ChecksumMismatch(this.message);

  final String message;

  @override
  String toString() => message;
}
