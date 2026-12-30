// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'NyxonFX';

  @override
  String get navOverview => 'Ringkasan';

  @override
  String get navAccounts => 'Akun';

  @override
  String get navSettings => 'Pengaturan';

  @override
  String get stateConnected => 'Terhubung';

  @override
  String get stateConnecting => 'Menghubungkan…';

  @override
  String get stateWaiting => 'Menunggu';

  @override
  String get waitingForAccount =>
      'Tambahkan Firefox Account di halaman Akun untuk terhubung.';

  @override
  String get waitingForEnabledAccount =>
      'Semua akun dinonaktifkan. Aktifkan salah satu di halaman Akun.';

  @override
  String get stateError => 'Error';

  @override
  String get stateUnknown => 'Tidak diketahui';

  @override
  String get restartProxy => 'Mulai ulang proxy';

  @override
  String copied(String value) {
    return '$value disalin';
  }

  @override
  String get activeAccount => 'Akun aktif';

  @override
  String get noActiveAccount => 'Tidak ada akun aktif';

  @override
  String get quotaNotRead => 'Kuota belum dicek';

  @override
  String get unlimited => 'Tanpa batas';

  @override
  String usedOf(String used, String limit) {
    return '$used dari $limit terpakai';
  }

  @override
  String resets(String date) {
    return 'reset $date';
  }

  @override
  String switchAt(int percent) {
    return 'Ganti akun pada $percent%';
  }

  @override
  String get publicIp => 'IP publik';

  @override
  String get testConnection => 'Uji koneksi';

  @override
  String get testing => 'Menguji…';

  @override
  String get testFailed => 'Gagal';

  @override
  String milliseconds(int value) {
    return '$value ms';
  }

  @override
  String get justNow => 'baru saja';

  @override
  String minutesAgo(int n) {
    return '$n menit lalu';
  }

  @override
  String hoursAgo(int n) {
    return '$n jam lalu';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari lalu',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return 'pukul $time';
  }

  @override
  String durationDays(int d, int h) {
    return '${d}h ${h}j';
  }

  @override
  String durationHours(int h, int m) {
    return '${h}j ${m}m';
  }

  @override
  String durationMinutes(int m, int s) {
    return '${m}m ${s}d';
  }

  @override
  String durationSeconds(int s) {
    return '${s}d';
  }

  @override
  String accountsGuide(String size) {
    return 'Setiap Firefox Account punya kuota $size per bulan. Anda bisa menambahkan beberapa akun: saat satu habis, aplikasi otomatis pindah ke akun berikutnya.';
  }

  @override
  String get accountsGuideUnlimited =>
      'Akun Firefox saat ini punya kuota tanpa batas.';

  @override
  String accountsOrderNote(int percent) {
    return 'Sesuai urutan daftar ini: masing-masing sampai $percent%, yang terakhir sampai datanya habis.';
  }

  @override
  String get addAccount => 'Tambah akun';

  @override
  String lowQuotaNotice(String size) {
    return 'Kuota akun ini hampir habis. Tambahkan akun lain untuk mendapat $size lagi.';
  }

  @override
  String get noAccounts => 'Belum ada akun';

  @override
  String get noAccountsHint => 'Tambahkan Firefox Account untuk terhubung.';

  @override
  String get delayTestFailed =>
      'Tidak dapat mengukur jeda server. Periksa internet Anda.';

  @override
  String get delayFromLastTest => 'Dari tes sebelumnya';

  @override
  String get createAccountTitle => 'Belum punya Firefox Account?';

  @override
  String get createAccountHint =>
      'Buat gratis di accounts.firefox.com, lalu kembali dan tekan Tambah akun.';

  @override
  String get moveUp => 'Naikkan';

  @override
  String get moveDown => 'Turunkan';

  @override
  String get statusActive => 'Aktif';

  @override
  String get statusReady => 'Siap';

  @override
  String get statusNeedsSignIn => 'Perlu masuk';

  @override
  String get statusRefused => 'Ditolak';

  @override
  String get statusReserved => 'Cadangan';

  @override
  String get statusUnavailable => 'Tidak tersedia';

  @override
  String statusUnavailableUntil(String date) {
    return 'Tidak tersedia hingga $date';
  }

  @override
  String get statusDisabled => 'Nonaktif';

  @override
  String get statusEnabled => 'Aktif';

  @override
  String get useNow => 'Gunakan sekarang';

  @override
  String get signInAgain => 'Masuk lagi';

  @override
  String reasonQuotaThreshold(int percent) {
    return 'Akun ini telah memakai $percent% datanya, jadi akun berikutnya mengambil alih.';
  }

  @override
  String get reasonQuotaExhausted =>
      'Kuota bulan ini habis; dipakai lagi setelah reset bulanan.';

  @override
  String get reasonSignInRequired => 'Masuk lagi untuk memakai akun ini.';

  @override
  String get reasonSignInConfirm =>
      'Mozilla meminta konfirmasi masuk: tekan Masuk lagi (hanya perlu kode).';

  @override
  String reasonSignInFailed(String detail) {
    return 'Masuk otomatis gagal ($detail). Masuk lagi.';
  }

  @override
  String reasonSignInWait(String time) {
    return 'Masuk otomatis terakhir segera berhenti berfungsi; percobaan berikutnya pukul $time.';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return 'Masuk otomatis tidak selesai ($detail); dicoba lagi pukul $time.';
  }

  @override
  String get reasonNotEntitled =>
      'Mozilla menolak akun ini. Masuk lagi ke akun ini; jika ditolak lagi, Mozilla tidak memberi VPN untuk akun ini (sering akun dengan email sementara), jadi tambahkan akun lain.';

  @override
  String get more => 'Lainnya';

  @override
  String get refreshQuota => 'Perbarui kuota';

  @override
  String get remove => 'Hapus';

  @override
  String get removeTitle => 'Hapus akun?';

  @override
  String removeBody(String name) {
    return '$name dan data login yang tersimpan akan dihapus dari komputer ini. Anda bisa menambahkannya lagi nanti.';
  }

  @override
  String get unlimitedQuota => 'Kuota tanpa batas';

  @override
  String get signInTitle => 'Masuk';

  @override
  String get signInIntro => 'Masuk dengan Firefox Account.';

  @override
  String get email => 'Email';

  @override
  String get emailInvalid => 'Masukkan email akun';

  @override
  String get password => 'Kata sandi';

  @override
  String get passwordEmpty => 'Masukkan kata sandi';

  @override
  String get show => 'Tampilkan';

  @override
  String get hide => 'Sembunyikan';

  @override
  String get signIn => 'Masuk';

  @override
  String get continueLabel => 'Lanjutkan';

  @override
  String get done => 'Selesai';

  @override
  String get close => 'Tutup';

  @override
  String get noBrowserTitle => 'Tidak ada browser di perangkat ini';

  @override
  String get noBrowserText => 'Buka alamat ini di ponsel atau komputer Anda:';

  @override
  String get cancel => 'Batal';

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String get signingIn => 'Sedang masuk…';

  @override
  String get accountReady => 'Akun siap';

  @override
  String get accountReadyHint => 'Akun ditambahkan di urutan terakhir.';

  @override
  String get captchaLabel => 'Teks pada gambar';

  @override
  String get codeLabel => 'Kode';

  @override
  String get captchaBroken => 'Gambar CAPTCHA tidak dapat ditampilkan.';

  @override
  String stepEmailCode(String email) {
    return 'Mozilla mengirim kode ke $email. Masukkan di sini.';
  }

  @override
  String get stepTotp => 'Masukkan kode dari aplikasi autentikator Anda.';

  @override
  String stepUnblockCode(String email) {
    return 'Mozilla menganggap upaya masuk ini tidak biasa dan mengirim kode buka blokir ke $email. Masukkan di sini.';
  }

  @override
  String get stepCaptcha => 'Ketik teks pada gambar.';

  @override
  String stepEmailLink(String email) {
    return 'Buka tautan konfirmasi yang dikirim Mozilla ke $email. Proses akan berlanjut otomatis.';
  }

  @override
  String get signInFailed => 'Akun tidak ditambahkan.';

  @override
  String get signInCancelled => 'Masuk dibatalkan.';

  @override
  String get signInNoAccount => 'Tidak ada Firefox Account dengan email ini.';

  @override
  String get signInNoAccountHint =>
      'Periksa emailnya, atau buat Firefox Account gratis dengan email ini di situs Mozilla, konfirmasi dari kotak masuk Anda, lalu tambahkan di sini.';

  @override
  String get createAccountButton => 'Buat Firefox Account';

  @override
  String get signInWrongPassword => 'Kata sandi salah.';

  @override
  String get signInNoPassword =>
      'Akun ini tidak punya kata sandi: dibuat dengan masuk lewat Google atau Apple. Atur kata sandi, lalu masuk di sini dengannya.';

  @override
  String get setPasswordButton => 'Atur kata sandi';

  @override
  String get signInTooManyAttempts =>
      'Terlalu banyak percobaan. Tunggu sebentar lalu coba lagi.';

  @override
  String get signInUnblockRejected =>
      'Kode pembuka blokir tidak diterima. Gunakan kode dari email terbaru Mozilla.';

  @override
  String get signInWrongCode =>
      'Kode salah atau kedaluwarsa. Gunakan kode dari email terbaru Mozilla; kode lama tidak berlaku lagi saat kode baru dikirim.';

  @override
  String get signInWrongTotp =>
      'Kode salah. Masukkan kode yang ditampilkan aplikasi autentikator sekarang.';

  @override
  String get signInTooManyCodes =>
      'Terlalu banyak kode salah. Mulai masuk dari awal.';

  @override
  String get signInTimedOut => 'Proses masuk terlalu lama. Mulai lagi.';

  @override
  String get signInNetwork =>
      'Mozilla tidak dapat dihubungi. Periksa internet Anda lalu coba lagi.';

  @override
  String get signInDns =>
      'DNS tidak menjawab. Aktifkan DNS sistem di Pengaturan, atau atur ulang pengaturan.';

  @override
  String get coreConnecting => 'Menghubungkan ke core…';

  @override
  String get coreLost => 'Koneksi ke core terputus. Mencoba lagi…';

  @override
  String get cantReachCore => 'Tidak dapat terhubung ke core';

  @override
  String get startingCore => 'Memulai core…';

  @override
  String get retry => 'Coba lagi';

  @override
  String errNoCore(String path) {
    return 'Program core tidak ditemukan di samping aplikasi ($path).';
  }

  @override
  String errCoreExited(String detail) {
    return 'Core berhenti: $detail';
  }

  @override
  String get errNotAnswering => 'Core tidak merespons.';

  @override
  String get errRefused =>
      'Core menolak aplikasi; mungkin core ini milik salinan aplikasi lain.';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsNoMatch => 'Tidak ada yang cocok';

  @override
  String get sectionGeneral => 'Umum';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSystem => 'Bawaan sistem';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get closeBehavior => 'Saat menutup jendela';

  @override
  String get closeAsk => 'Selalu tanya';

  @override
  String get closeTray => 'Minimalkan ke tray';

  @override
  String get closeQuit => 'Keluar dari aplikasi';

  @override
  String get sectionConnection => 'Koneksi';

  @override
  String get localProxy => 'Proxy lokal';

  @override
  String get systemProxy => 'Proxy sistem';

  @override
  String get sectionRouting => 'Perutean';

  @override
  String get routingDirect => 'Koneksi langsung untuk situs lokal';

  @override
  String get routingDirectHint =>
      'Situs dan IP dari negara yang dipilih tidak lewat VPN, jadi lebih cepat dibuka dan hemat kuota.';

  @override
  String get region => 'Negara';

  @override
  String get regionIr => 'Iran';

  @override
  String get regionCn => 'Tiongkok';

  @override
  String get regionRu => 'Rusia';

  @override
  String get regionAf => 'Afganistan';

  @override
  String get regionTr => 'Turki';

  @override
  String get regionId => 'Indonesia';

  @override
  String get regionBr => 'Brasil';

  @override
  String get regionNone => 'Tidak ada';

  @override
  String get saved => 'Tersimpan';

  @override
  String get dataFolder => 'Folder data';

  @override
  String get openFolder => 'Buka folder';

  @override
  String get unofficialNote =>
      'Klien tidak resmi. Tidak berafiliasi dengan Mozilla.';

  @override
  String get closeTitle => 'Tutup jendela?';

  @override
  String get closeBody =>
      'Saat di tray, VPN tetap terhubung. Keluar akan memutus VPN.';

  @override
  String get rememberChoice => 'Ingat pilihan saya';

  @override
  String get minimizeToTray => 'Minimalkan ke tray';

  @override
  String get quit => 'Keluar';

  @override
  String get trayOpen => 'Buka';

  @override
  String get trayQuit => 'Keluar';

  @override
  String get trayProxyOnly => 'Hanya layanan proxy';

  @override
  String get traySetSystemProxy => 'Atur proxy sistem';

  @override
  String errPortInUse(String port) {
    return 'Port $port dipakai program lain, sehingga aplikasi tidak dapat terhubung ke core.';
  }

  @override
  String proxyPortInUse(String port) {
    return 'Port $port dipakai program lain, sehingga proxy tidak dapat dimulai.';
  }

  @override
  String get changePort => 'Ganti port';

  @override
  String get portDialogTitle => 'Pilih port';

  @override
  String portDialogBody(String port) {
    return 'Port $port sudah dipakai. Berikut port yang masih kosong; Anda juga bisa mengetik port lain.';
  }

  @override
  String get portChangeBody =>
      'Aplikasi terhubung ke port ini. Pilih antara 1024 dan 65535.';

  @override
  String get portLabel => 'Port';

  @override
  String get portInvalid => 'Masukkan port dari 1024 hingga 65535';

  @override
  String get portBusy => 'Port ini juga sedang dipakai';

  @override
  String get portInUse => 'Program lain memakai port ini';

  @override
  String get save => 'Simpan';

  @override
  String get proxyPort => 'Port proxy';

  @override
  String get appPort => 'Port aplikasi';

  @override
  String get welcomeTitle => 'Selamat datang';

  @override
  String get welcomeBody =>
      'Pilih bahasa dan negara Anda. Situs dari negara Anda dibuka langsung tanpa VPN, jadi lebih cepat dan hemat kuota.';

  @override
  String get start => 'Mulai';

  @override
  String routingSuggestTitle(String country) {
    return 'Buka situs $country secara langsung?';
  }

  @override
  String routingSuggestBody(String country) {
    return 'Situs dan IP $country akan dibuka langsung tanpa VPN. Anda bisa mengubahnya di Perutean.';
  }

  @override
  String get yes => 'Ya';

  @override
  String get notNow => 'Nanti saja';

  @override
  String get navServers => 'Server';

  @override
  String get navLogs => 'Log';

  @override
  String get realDelay => 'Ping asli';

  @override
  String noticePort(String port) {
    return 'Proxy Mozilla tidak bisa terhubung ke port $port. Hanya port 80, 443, 8080, dan 8443 yang bisa lewat VPN.';
  }

  @override
  String get noticeCommand => 'Jenis koneksi ini tidak didukung oleh VPN.';

  @override
  String noticeTimes(int count, String time) {
    return '$count kali, terakhir $time';
  }

  @override
  String get dismiss => 'Tutup';

  @override
  String get modeRecommended => 'Disarankan';

  @override
  String get modeFastest => 'Tercepat';

  @override
  String get modeRecommendedHint => 'Mozilla memilihkan lokasi untuk Anda.';

  @override
  String get modeFastestHint =>
      'Lokasi dengan ping terendah, dipilih di setiap koneksi.';

  @override
  String get testDelay => 'Uji ping asli';

  @override
  String get testingDelay => 'Menguji… bisa sampai satu menit';

  @override
  String get search => 'Cari';

  @override
  String get noAnswer => 'Tidak merespons';

  @override
  String get noLocationAnswered =>
      'Tidak ada server yang menjawab; server diblokir di internet ini. Aktifkan WARP di Pengaturan agar aplikasi menguji lewat WARP.';

  @override
  String get noLocationAnsweredWarp =>
      'Tidak ada server yang menjawab, bahkan lewat WARP. Coba internet lain.';

  @override
  String get noLocationAnsweredPlain =>
      'Tidak ada server yang menjawab. Coba internet lain.';

  @override
  String get noLocationAnsweredWarpLater =>
      'Tidak ada server yang menjawab. WARP masih mencari jalan; uji lagi sebentar lagi.';

  @override
  String get dataUsage => 'Penggunaan data';

  @override
  String get usageToday => 'Hari ini';

  @override
  String get usageYesterday => 'Kemarin';

  @override
  String get usageNone => 'Belum ada yang digunakan.';

  @override
  String get usageDown => 'Unduh';

  @override
  String get usageUp => 'Unggah';

  @override
  String get usageVpn => 'Lalu lintas VPN';

  @override
  String get usageDirect => 'Lalu lintas langsung';

  @override
  String get usageReset => 'Atur ulang penggunaan data';

  @override
  String get usageResetTitle => 'Atur ulang penggunaan data';

  @override
  String get usageResetBody =>
      'Statistik penggunaan semua hari akan dihapus dan tidak dapat dibatalkan.';

  @override
  String get usageResetConfirm => 'Atur ulang';

  @override
  String get usageTotal => 'Total';

  @override
  String get usageAll => 'Semua';

  @override
  String get usageWeek => '7 hari terakhir';

  @override
  String get usageMonth => '30 hari terakhir';

  @override
  String usagePage(int page, int pages) {
    return 'Halaman $page dari $pages';
  }

  @override
  String get usageNewer => 'Hari lebih baru';

  @override
  String get usageOlder => 'Hari lebih lama';

  @override
  String delayProgress(int done, int total) {
    return '$done dari $total diuji';
  }

  @override
  String get stopDelayTest => 'Hentikan';

  @override
  String testedAgo(String ago) {
    return 'Diuji $ago';
  }

  @override
  String delaySummary(int answered, int total) {
    return '$answered dari $total merespons';
  }

  @override
  String get noServers =>
      'Belum ada server. Server akan muncul setelah core terhubung ke Mozilla.';

  @override
  String get levelAll => 'Semua';

  @override
  String get filter => 'Filter';

  @override
  String get follow => 'Gulir otomatis';

  @override
  String get clear => 'Bersihkan';

  @override
  String get copyAll => 'Salin';

  @override
  String get logsCopied => 'Log disalin';

  @override
  String get noLogs => 'Belum ada baris log.';

  @override
  String get sectionAccounts => 'Ganti akun otomatis';

  @override
  String get switchThreshold => 'Ganti akun pada';

  @override
  String get switchThresholdHint =>
      'Pindah ke akun berikutnya saat kuota sudah terpakai sebanyak ini.';

  @override
  String get signInMethod => 'Metode masuk';

  @override
  String get signInMethodBrowser => 'Masuk lewat peramban';

  @override
  String get signInMethodApi => 'Masuk langsung';

  @override
  String get browserSignInBroken => 'Halaman masuk tidak dapat dibuka.';

  @override
  String get browserSignInBlocked =>
      'Mozilla tidak menyelesaikan langkah terakhir untuk menambahkan akun (HTTP 406).';

  @override
  String get browserSignInFallback => 'Masuk dengan email dan kata sandi';

  @override
  String get backupExport => 'Simpan cadangan';

  @override
  String get backupImport => 'Impor cadangan';

  @override
  String backupSaved(String name) {
    return 'Tersimpan: $name';
  }

  @override
  String get backupImportTitle => 'Tambahkan akun-akun ini?';

  @override
  String get backupAccountExists =>
      'Sudah ada; info masuknya diambil dari file';

  @override
  String get backupImportAction => 'Tambah';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count akun ditambahkan',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'Server DNS';

  @override
  String get dnsSystem => 'Sistem';

  @override
  String get dnsAuto => 'Otomatis (Cloudflare, Google, Quad9)';

  @override
  String get dnsCustom => 'Kustom';

  @override
  String get dnsCustomHint =>
      'Satu per baris: https://…/dns-query, tls://…, atau alamat IP.';

  @override
  String get dnsFallback => 'Gunakan DNS sistem sebagai cadangan';

  @override
  String get testDns => 'Uji DNS';

  @override
  String get transport => 'Protokol';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'Versi IP';

  @override
  String get ipVersionAuto => 'Otomatis (IPv4 dulu, lalu IPv6)';

  @override
  String get ipVersionDual => 'Keduanya sekaligus (dual-stack)';

  @override
  String get ipVersionV6First => 'IPv6 dulu, lalu IPv4';

  @override
  String get ipVersionV4 => 'Hanya IPv4';

  @override
  String get ipVersionV6 => 'Hanya IPv6';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint =>
      'Ukuran paket antarmuka VPN, 1280 hingga 9000. Kosong: otomatis.';

  @override
  String get tunMtuInvalid => 'Angka dari 1280 hingga 9000, atau kosong';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => 'Langsung';

  @override
  String get directRulesHint =>
      'Situs dan alamat di daftar ini dibuka tanpa VPN, langsung lewat internet Anda sendiri.';

  @override
  String get restoreRegionRules => 'Pulihkan aturan negara';

  @override
  String get blockRules => 'Blokir';

  @override
  String get blockRulesHint =>
      'Situs dan alamat di daftar ini diblokir: misalnya iklan, atau situs yang tidak pernah ingin Anda buka.';

  @override
  String get proxyRules => 'Selalu lewat proxy';

  @override
  String get proxyRulesHint =>
      'Situs dan alamat di daftar ini selalu lewat proxy, meski juga ada di daftar Langsung atau Blokir.';

  @override
  String get rulesTitle => 'Aturan';

  @override
  String get ruleSyntaxTitle => 'Cara menulis aturan';

  @override
  String get resolveDomains => 'Terapkan aturan IP ke domain';

  @override
  String get routingLists => 'File geo';

  @override
  String routingMissingTags(String rules) {
    return 'Dilewati karena daftar tidak punya tag tersebut: $rules. Sumber daftar lain mungkin punya.';
  }

  @override
  String get listSourceNoIranTitle => 'Daftar ini tidak lengkap untuk Iran';

  @override
  String listSourceNoIran(String source, String better) {
    return '$source tidak punya daftar situs Iran, jadi situs itu lewat VPN. Untuk Iran, $better lebih baik.';
  }

  @override
  String get listSourceNoIranConfirm => 'Tetap pakai';

  @override
  String get listSource => 'Sumber daftar';

  @override
  String get listSourceCustom => 'Diatur manual';

  @override
  String listsUpdatedAgo(String ago) {
    return 'Diperbarui $ago';
  }

  @override
  String get updateLists => 'Perbarui file geo';

  @override
  String get listsUpdated => 'File geo telah diperbarui.';

  @override
  String get testDestination => 'Uji tujuan';

  @override
  String get destinationHint => 'Domain, alamat IP, atau URL';

  @override
  String get check => 'Periksa';

  @override
  String get routeDirect => 'Langsung';

  @override
  String get routeProxy => 'Melalui VPN';

  @override
  String get routeBlock => 'Diblokir';

  @override
  String ruleMatched(String rule) {
    return 'Aturan: $rule';
  }

  @override
  String get portRefusedNote =>
      'Proxy Mozilla tidak bisa terhubung ke port ini.';

  @override
  String get sectionAdvanced => 'Lanjutan';

  @override
  String get tlsFragment => 'Fragmentasi TLS';

  @override
  String get tlsFragmentAuto => 'Otomatis';

  @override
  String get tlsFragmentAutoHint =>
      'Mencoba cara lain jika koneksi biasa gagal.';

  @override
  String get tlsFragmentOff => 'Nonaktif';

  @override
  String get tlsFragmentFirstByte => 'Byte pertama';

  @override
  String get tlsFragmentSni => 'Nama server (SNI)';

  @override
  String get tlsFragmentFirstByteHint =>
      'Memisahkan header TLS pada byte pertama (0x16)';

  @override
  String get tlsFragmentSniHint =>
      'Membagi nama server (SNI) ke beberapa paket TCP';

  @override
  String get tlsFragmentRecord => 'Rekaman TLS';

  @override
  String get tlsFragmentRecordHint =>
      'Membagi nama server (SNI) ke dua rekaman TLS';

  @override
  String get tlsFragmentOffHint => 'Koneksi TLS biasa';

  @override
  String get sectionBypass => 'Jika Mozilla diblokir';

  @override
  String get sharedRelay => 'Relai bersama';

  @override
  String get sharedRelayHint =>
      'Gunakan relai bersama aplikasi jika Mozilla memblokir wilayah Anda. Relai pribadi yang aktif diprioritaskan.';

  @override
  String get personalRelay => 'Relai pribadi';

  @override
  String get apiRelay => 'Server relay';

  @override
  String get apiRelayUse => 'Gunakan server relay';

  @override
  String get apiRelayHint =>
      'Cloudflare Worker milik Anda, atau relay.php di hosting Anda sendiri.\nHanya dipakai saat Mozilla tidak menjawab langsung: proses masuk, akun, dan daftar server melewatinya, bukan lalu lintas VPN.';

  @override
  String get upstreamProxy => 'Proxy upstream';

  @override
  String get upstreamProxyOn => 'Proxy upstream aktif';

  @override
  String get upstreamProxyAddress => 'Alamat proxy';

  @override
  String get upstreamProxyPort => 'Port';

  @override
  String get upstreamProxyHint =>
      'Koneksi ke Mozilla melewati proxy ini, untuk jaringan yang memblokir atau memperlambat Mozilla.\nJika proxy berjalan di perangkat ini, keluarkan dari VPN.';

  @override
  String get upstreamProxyInvalid =>
      'Masukkan alamat proxy, misalnya 127.0.0.1.';

  @override
  String get upstreamProxyInvalidPort => 'Masukkan port dari 1 sampai 65535.';

  @override
  String get upstreamProxyOwn =>
      'Itu proxy milik aplikasi ini. Masukkan yang lain.';

  @override
  String get apiRelayInvalid => 'Harus berupa alamat https://.';

  @override
  String get listenAddress => 'Akses proxy';

  @override
  String get listenLocal => '127.0.0.1 · hanya perangkat ini';

  @override
  String get listenAll => '0.0.0.0 · semua jaringan (LAN)';

  @override
  String get proxyUsername => 'Nama pengguna proxy';

  @override
  String get proxyPassword => 'Kata sandi proxy';

  @override
  String get proxyLoginHint =>
      'Aplikasi harus login dengan data ini. Kosongkan keduanya jika tidak perlu login.';

  @override
  String get loginBothOrNone => 'Isi keduanya, atau biarkan keduanya kosong.';

  @override
  String get proxyLogin => 'Login proxy';

  @override
  String get idleSleep => 'Tidur jika tidak aktif selama';

  @override
  String get sleepNever => 'Tidak pernah';

  @override
  String sleepMinutes(int count) {
    return '$count menit';
  }

  @override
  String get sleepHour => '1 jam';

  @override
  String get showPublicIp => 'Tampilkan IP publik';

  @override
  String get speedInNotification => 'Tampilkan kecepatan di notifikasi';

  @override
  String get showAppModeSwitch => 'Ganti mode VPN dengan cepat';

  @override
  String get liveTraffic => 'Kecepatan saat ini';

  @override
  String get totalTraffic => 'Total lalu lintas';

  @override
  String get verboseLogs => 'Log terperinci';

  @override
  String get webDashboard => 'Dasbor web';

  @override
  String get webDashboardOpen => 'Buka';

  @override
  String get webDashboardHint => 'Pengaturan lanjutan dan alat lainnya';

  @override
  String numberInvalid(int min, int max) {
    return 'Masukkan angka dari $min hingga $max';
  }

  @override
  String get notifySwitchedTitle => 'Akun diganti';

  @override
  String notifySwitchedBody(String name) {
    return 'Sekarang menggunakan $name.';
  }

  @override
  String get notifySignInTitle => 'Perlu masuk';

  @override
  String get notifySignInBody =>
      'Sebuah akun harus masuk lagi di halaman Akun.';

  @override
  String get navAbout => 'Tentang';

  @override
  String get appVersionLabel => 'Versi aplikasi';

  @override
  String get coreVersionLabel => 'Versi core';

  @override
  String get checkUpdates => 'Periksa pembaruan';

  @override
  String get checkingUpdates => 'Memeriksa…';

  @override
  String get upToDate => 'Anda memiliki versi terbaru.';

  @override
  String updateAvailable(String version) {
    return 'Versi $version tersedia.';
  }

  @override
  String updateRequired(String version) {
    return 'Perbarui ke versi $version. Pembaruan ini diperlukan.';
  }

  @override
  String get download => 'Unduh';

  @override
  String updateCheckFailed(String error) {
    return 'Tidak dapat memeriksa pembaruan: $error';
  }

  @override
  String get updateCheckNoNetwork =>
      'Tidak dapat menghubungi GitHub. Periksa koneksi internet Anda lalu coba lagi.';

  @override
  String get updateNow => 'Perbarui';

  @override
  String updateDownloading(String version) {
    return 'Mengunduh versi $version…';
  }

  @override
  String updateReady(String version) {
    return 'Versi $version siap dipasang.';
  }

  @override
  String updateInstalling(String version) {
    return 'Memasang versi $version. Aplikasi akan tertutup lalu terbuka lagi.';
  }

  @override
  String updateFailed(String version) {
    return 'Gagal memperbarui ke versi $version.';
  }

  @override
  String updateDone(String version) {
    return 'Diperbarui ke versi $version.';
  }

  @override
  String updateRolledBack(String version) {
    return 'Pembaruan ke versi $version tidak selesai, jadi aplikasi kembali ke versi sebelumnya.';
  }

  @override
  String updateDenied(String version) {
    return 'Sistem tidak mengizinkan aplikasi mengganti berkasnya, jadi versi $version tidak terpasang. Unduh dan pasang secara manual.';
  }

  @override
  String updateDeniedMac(String version) {
    return 'macOS tidak mengizinkan aplikasi memperbarui dirinya ke versi $version. Izinkan Arman VPN di System Settings › Privacy & Security › App Management, atau unduh versi baru.';
  }

  @override
  String get repoNotSet => 'Repositori GitHub belum diatur.';

  @override
  String get sourceCode => 'Kode sumber';

  @override
  String get tapToConnect => 'Klik untuk terhubung';

  @override
  String get tapToDisconnect => 'Klik untuk memutus koneksi';

  @override
  String get startOnBoot => 'Mulai saat sistem menyala';

  @override
  String get connectOnStartup => 'Sambungkan saat sistem menyala';

  @override
  String get autostartShowsWindow => 'Tampilkan jendela aplikasi';

  @override
  String get proxyServiceActive => 'Layanan proxy aktif';

  @override
  String get navHome => 'Beranda';

  @override
  String get groupApp => 'Aplikasi';

  @override
  String get groupNetwork => 'Jaringan';

  @override
  String get stateOff => 'Tidak terhubung';

  @override
  String get tapToConnectPhone => 'Ketuk untuk terhubung';

  @override
  String get tapToDisconnectPhone => 'Ketuk untuk memutus koneksi';

  @override
  String get tapToConnectTv => 'Tekan OK untuk terhubung';

  @override
  String get tapToDisconnectTv => 'Tekan OK untuk memutus koneksi';

  @override
  String lanAddress(String address) {
    return 'LAN $address';
  }

  @override
  String get recommendedLocation => 'Lokasi yang disarankan';

  @override
  String dataLeftOf(String limit) {
    return 'dari $limit';
  }

  @override
  String get homeLocation => 'Lokasi';

  @override
  String get connectedTo => 'Terhubung ke';

  @override
  String get vpnNotAllowed =>
      'VPN memerlukan izin Anda. Ketuk tombol lagi dan izinkan.';

  @override
  String get dataUsedTitle => 'Data terpakai';

  @override
  String get monthlyData => 'Kuota';

  @override
  String get bypassApps => 'Proxy per aplikasi';

  @override
  String get appClipboardImport => 'Impor dari papan klip';

  @override
  String get appClipboardExport => 'Ekspor ke papan klip';

  @override
  String get appClipboardUnavailable => 'Papan klip tidak dapat diakses.';

  @override
  String get appClipboardNoMatches =>
      'Tidak ada aplikasi terinstal yang cocok dengan nama paket di papan klip.';

  @override
  String get appClipboardMerge => 'Gabungkan';

  @override
  String get appClipboardReplace => 'Ganti';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ditemukan $count aplikasi terinstal yang cocok. Tambahkan ke pilihan saat ini atau ganti pilihan?',
    );
    return '$_temp0';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikasi diimpor.',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nama paket disalin.',
    );
    return '$_temp0';
  }

  @override
  String get connectRetrying => 'Tidak dapat terhubung. Periksa internet Anda.';

  @override
  String get failUnreachable =>
      'Tidak dapat menjangkau server Mozilla. Coba koneksi internet lain.';

  @override
  String get failUpstreamProxy =>
      'Tidak dapat menjangkau Mozilla melalui proxy upstream. Pastikan proxy berjalan.';

  @override
  String get failInsideVpn =>
      'Internet ini sudah melewati VPN. Matikan VPN tersebut.';

  @override
  String get failRefused =>
      'Server Mozilla menolak koneksi. Coba lagi dalam beberapa menit.';

  @override
  String get failLocationRefused =>
      'Negara ini tidak terbuka untuk akun Anda. Pilih negara lain.';

  @override
  String get useRecommendedLocation => 'Gunakan lokasi yang disarankan';

  @override
  String exitMismatch(String exit, String chosen) {
    return 'Anda memilih $chosen, tetapi IP Anda berada di $exit.';
  }

  @override
  String get failSignIn =>
      'Sesi masuk akun ini sudah kedaluwarsa. Masuk lagi di halaman Akun.';

  @override
  String get failQuota => 'Kuota bulan ini habis. Tambahkan akun lain.';

  @override
  String get failNotEntitled =>
      'Mozilla tidak mengizinkan akun ini memakai VPN. Tambahkan akun lain.';

  @override
  String get failRegion =>
      'Mozilla tidak menyediakan layanannya di negara Anda.';

  @override
  String get failServer =>
      'Layanan Mozilla sedang bermasalah sementara. Aplikasi akan mencoba lagi sendiri.';

  @override
  String get failNoAccount => 'Tidak ada akun yang siap. Buka halaman Akun.';

  @override
  String get failTestSite =>
      'Terhubung ke server, tetapi situs tidak terbuka. Coba negara lain.';

  @override
  String get failOther => 'Tidak dapat terhubung. Coba lagi.';

  @override
  String get failNoInternet =>
      'Tidak ada internet. Periksa Wi-Fi atau data seluler.';

  @override
  String get waitingForNetwork => 'Menunggu koneksi internet…';

  @override
  String proxyStartFailed(String port) {
    return 'Proxy tidak dapat dimulai di port $port. Pilih port lain.';
  }

  @override
  String get connectionSettings => 'Pengaturan koneksi';

  @override
  String get appModeExclude => 'Kecualikan aplikasi terpilih';

  @override
  String get appModeInclude => 'Hanya aplikasi terpilih';

  @override
  String get appModeExcludeHint =>
      'Aplikasi terpilih terhubung langsung, tidak lewat VPN; misalnya aplikasi bank yang menolak IP luar negeri.';

  @override
  String get appModeIncludeHint =>
      'Hanya aplikasi terpilih yang lewat VPN; aplikasi lain terhubung langsung.';

  @override
  String get modeAllApps => 'Semua aplikasi';

  @override
  String get modeAllAppsHint => 'Semua aplikasi lewat VPN';

  @override
  String get modeSelectedApps => 'Aplikasi terpilih';

  @override
  String get modeSelectedAppsHint => 'Hanya aplikasi terpilih';

  @override
  String selectedAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikasi lewat VPN',
    );
    return '$_temp0';
  }

  @override
  String bypassAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikasi langsung',
    );
    return '$_temp0';
  }

  @override
  String get allTrafficThroughVpn => 'Semua lalu lintas ponsel lewat VPN.';

  @override
  String fromRegionList(String region) {
    return 'Disarankan: ada di daftar $region';
  }

  @override
  String get modeProxy => 'Proxy';

  @override
  String get connectionMode => 'Mode koneksi';

  @override
  String get modeProxyHint =>
      'Hanya aplikasi yang diatur memakai proxy yang lewat proxy.';

  @override
  String get modeSystemProxyHint =>
      'Windows dan sebagian besar aplikasi lewat proxy.';

  @override
  String get modeSystemProxyHintOther =>
      'Browser dan sebagian besar aplikasi lewat proxy.';

  @override
  String get suggestedApps => 'Aplikasi yang disarankan';

  @override
  String get showSystemApps => 'Tampilkan aplikasi sistem';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikasi yang disarankan dipilih',
      one: '1 aplikasi yang disarankan dipilih',
      zero: 'Aplikasi yang disarankan sudah dipilih',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => 'Otomatis';

  @override
  String get locationsSection => 'Lokasi';

  @override
  String get dnsSummaryOk => 'DNS terenkripsi berfungsi';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nama tidak dapat di-resolve',
      one: '1 nama tidak dapat di-resolve',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return 'melalui $server';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'DNS jaringan Anda menjawab $count nama dengan alamat pemblokiran. Aplikasi ini tidak memakai jawaban tersebut.',
      one: 'DNS jaringan Anda menjawab 1 nama dengan alamat pemblokiran. Aplikasi ini tidak memakai jawaban tersebut.',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => 'Jawaban:';

  @override
  String get dnsNetworkAnswer => 'DNS jaringan:';

  @override
  String get dnsFiltered => 'diblokir';

  @override
  String get rulesSyntaxTitle => 'Satu aturan per baris';

  @override
  String get ruleDomain => 'Situs dan subdomainnya';

  @override
  String get ruleFull => 'Persis nama ini';

  @override
  String get ruleKeyword => 'Nama yang mengandung kata ini';

  @override
  String get ruleGeosite => 'Situs dari sebuah tag di file geo';

  @override
  String get ruleGeoip => 'Alamat dari sebuah negara di file geo';

  @override
  String get ruleIp => 'Alamat atau jaringan';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => 'Hanya proxy';

  @override
  String get noNetwork =>
      'Tidak ada koneksi internet. Nyalakan Wi-Fi atau data seluler.';

  @override
  String get blockAds => 'Blokir iklan';

  @override
  String systemProxyTakenBy(String address) {
    return 'Program lain mengubah proxy sistem ke $address, jadi lalu lintas tidak melewati VPN.';
  }

  @override
  String get systemProxyTakenOff =>
      'Program lain mematikan proxy sistem, jadi lalu lintas tidak melewati VPN.';

  @override
  String get setSystemProxyAgain => 'Atur lagi';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return 'Semua lalu lintas $os lewat VPN.';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting => 'Menunggu izin untuk memasang layanan TUN…';

  @override
  String get tunInstallCancelled =>
      'Mode TUN memerlukan izin administrator sekali. Izin tidak diberikan, jadi mode tidak berubah.';

  @override
  String tunInstallFailed(String error) {
    return 'Tidak dapat memasang layanan TUN: $error';
  }

  @override
  String get tunStarting => 'Menyalakan mode TUN…';

  @override
  String get tunFailed => 'Mode TUN tidak dapat menyala. Mencoba lagi…';

  @override
  String get tunLost => 'Mode TUN berhenti tiba-tiba. Mencoba lagi…';

  @override
  String get tunNotRunning => 'Layanan TUN tidak berjalan. Mencoba lagi…';

  @override
  String get tunMissing => 'Layanan TUN belum dipasang.';

  @override
  String get tunOutdated =>
      'Layanan TUN lebih lama dari aplikasi ini. Pasang lagi untuk memakai mode TUN.';

  @override
  String get tunAppOutdated =>
      'Layanan TUN lebih baru dari aplikasi ini. Perbarui aplikasi untuk memakai mode TUN.';

  @override
  String get tunBusy => 'Salinan lain Arman VPN sedang memakai mode TUN.';

  @override
  String get tunNoDriver =>
      'Driver TUN sistem tidak tersedia. Mulai ulang komputer lalu coba lagi.';

  @override
  String get tunInstall => 'Pasang';

  @override
  String get tunInstallAgain => 'Pasang lagi';

  @override
  String get trayTunMode => 'Mode TUN (semua aplikasi)';

  @override
  String get removeTunService => 'Hapus layanan TUN';

  @override
  String get removeTunServiceHint =>
      'Menghapus layanan sistem yang dipakai mode TUN. Memilih TUN lagi akan memasangnya kembali.';

  @override
  String get tunServiceRemoved => 'Layanan TUN telah dihapus.';

  @override
  String get tunInstallPrompt =>
      'Arman VPN ingin memasang layanan untuk mode TUN.';

  @override
  String get tunRemovePrompt => 'Arman VPN ingin menghapus layanan mode TUN.';

  @override
  String tunRemoveFailed(String error) {
    return 'Tidak dapat menghapus layanan TUN: $error';
  }

  @override
  String get sectionTun => 'Pengaturan TUN';

  @override
  String get tunPrograms => 'Program yang melewati VPN';

  @override
  String get tunProgramsHint =>
      'Terhubung langsung, tidak lewat Mozilla. Hanya untuk program yang berfungsi tanpa VPN.';

  @override
  String get tunProgramsEmpty => 'Belum ada program.';

  @override
  String get addProgram => 'Tambah program';

  @override
  String get programFiles => 'Program';

  @override
  String get tunProgramAll => 'Semua lalu lintas langsung';

  @override
  String get tunProgramAllHint => 'Seluruh program terhubung langsung.';

  @override
  String get tunProgramUdp => 'Hanya UDP langsung';

  @override
  String get tunProgramUdpHint =>
      'Hanya UDP-nya yang terhubung langsung; sisanya lewat VPN.';

  @override
  String get udpNoticeSetting => 'Pemberitahuan UDP yang diblokir';

  @override
  String udpNoticeBody(String program) {
    return 'Lalu lintas UDP $program tidak lewat VPN.';
  }

  @override
  String upstreamLoopBody(String address) {
    return 'Proxy upstream $address ada di komputer ini, tetapi programnya tidak ditemukan. Tambahkan ke “Program yang melewati VPN” (Pengaturan, TUN), atau koneksinya kembali berputar ke VPN.';
  }

  @override
  String upstreamLoopBodyMac(String address) {
    return 'Proxy upstream $address ada di komputer ini, dan dalam mode TUN koneksinya kembali berputar ke VPN. Gunakan mode proxy sistem, atau proxy di perangkat lain.';
  }

  @override
  String get dontShowAgain => 'Jangan tampilkan lagi';

  @override
  String get addRunningProgram => 'Dari program yang berjalan';

  @override
  String get addProgramFile => 'Pilih file…';

  @override
  String get addProgramName => 'Ketik nama…';

  @override
  String get programNameHint =>
      'Nama file program, misalnya steam.exe; * berarti teks apa saja (steam* adalah semua program Steam).';

  @override
  String get runningProgramsEmpty => 'Tidak ada program lain yang berjalan.';

  @override
  String get tabLog => 'Log';

  @override
  String get tabConnections => 'Koneksi';

  @override
  String get connectionsEmpty => 'Belum ada koneksi.';

  @override
  String connectionsOpen(int count) {
    return '$count terbuka';
  }

  @override
  String get connTime => 'Waktu';

  @override
  String get connRoute => 'Aturan';

  @override
  String get connDestination => 'Tujuan';

  @override
  String get connInbound => 'Masuk';

  @override
  String get connProtocol => 'Protokol';

  @override
  String get connColumns => 'Kolom';

  @override
  String get connTraffic => 'Lalu lintas';

  @override
  String get connDuration => 'Durasi';

  @override
  String get connRouteVpn => 'Proxy';

  @override
  String get connRouteDirect => 'Langsung';

  @override
  String get connRouteBlocked => 'Diblokir';

  @override
  String get connRoutePort => 'Port ditolak';

  @override
  String get connRouteFailed => 'Gagal';

  @override
  String get testRelay => 'Uji kesehatan relai';

  @override
  String get relayTestTitle => 'Uji kesehatan relai';

  @override
  String get relayTestHint =>
      'Hanya memeriksa relai. Tidak mengirim permintaan Mozilla atau informasi akun.';

  @override
  String get relayTestPassed => 'Relai siap';

  @override
  String get relayTestFailed => 'Kesehatan relai tidak dapat dipastikan';

  @override
  String get relayTestCopy => 'Salin laporan';

  @override
  String get relayTestInterrupted =>
      'Pengujian berakhir sebelum hasil lengkap diterima.';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint =>
      'Saat jaringan Anda memblokir Mozilla, koneksi melewati WARP dari Cloudflare.';

  @override
  String get warpUnavailable => 'WARP tidak disertakan dalam versi ini.';

  @override
  String get warpServer => 'Server WARP';

  @override
  String get warpSitesSee => 'Yang dilihat situs';

  @override
  String get warpLog => 'Log WARP';

  @override
  String get warpHelped => 'Tersambung melalui WARP';

  @override
  String get warpNetwork => 'Jaringan Anda';

  @override
  String get warpTest => 'Uji WARP';

  @override
  String get warpTesting => 'Menguji…';

  @override
  String get warpTestFailed => 'Tidak berfungsi';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'Jalur keluar WARP sendiri';

  @override
  String get warpLogCopy => 'Salin log';

  @override
  String get warpLogClear => 'Hapus log';

  @override
  String get warpPath => 'Jalur koneksi';

  @override
  String get warpOnlyWarnTitle => 'Pakai WARP saja?';

  @override
  String get warpOnlyWarn =>
      'Mozilla tidak akan dipakai, dan semua koneksi lewat WARP. Anda yakin?';

  @override
  String get warpOnlyConfirm => 'Nyalakan';

  @override
  String get warpAdvanced => 'Pengaturan WARP';

  @override
  String get warpSni => 'SNI';

  @override
  String get warpSniInvalid => 'Masukkan domain seperti chatgpt.com';

  @override
  String get warpEndpoint => 'Endpoint';

  @override
  String get warpEndpointInvalid =>
      'Masukkan IP dan port seperti 162.159.198.1:443';

  @override
  String get warpWay => 'Fragment';

  @override
  String get warpSniSuggested => 'Nama yang disarankan';

  @override
  String get warpSniInUse => 'sedang dipakai';

  @override
  String get warpScan => 'Scan mode';

  @override
  String get warpMtu => 'MTU';

  @override
  String get warpMtuInvalid => 'Angka dari 576 sampai 1500';

  @override
  String get warpFingerprint => 'TLS fingerprint';

  @override
  String get warpTransport => 'Transport';

  @override
  String get warpNoize => 'Obfuscation profile';

  @override
  String get warpNoizeH3Only => 'Hanya dengan HTTP/3';

  @override
  String get warpServices => 'Aplikasi lewat WARP';

  @override
  String get warpServicesHint =>
      'Apa pun yang Anda pilih atau tambahkan di sini lewat WARP, bukan Mozilla. Jika WARP tidak terhubung, lewat Mozilla.';

  @override
  String get serviceTelegram => 'Telegram';

  @override
  String get serviceInstagram => 'Instagram';

  @override
  String get serviceWhatsapp => 'WhatsApp';

  @override
  String get serviceYoutube => 'YouTube';

  @override
  String get warpRules => 'Situs lain';

  @override
  String get warpRulesHint => 'Domain atau IP, satu per baris';

  @override
  String get warpOtherPorts => 'Port yang tidak didukung Mozilla';

  @override
  String get warpOtherPortsHint =>
      'Lalu lintas TCP dan UDP di port ini lewat WARP.';

  @override
  String get failWarp => 'WARP sedang mencari jalur koneksi. Harap tunggu.';

  @override
  String get upstreamProxyTest => 'Uji';

  @override
  String get upstreamProxyWorks => 'Proxy berfungsi';

  @override
  String get upstreamProxyNoAnswer =>
      'Tidak ada balasan melalui proxy ini. Periksa alamat, port, dan info masuknya.';

  @override
  String get warpMode => 'Mode WARP';

  @override
  String get warpModeAuto => 'Otomatis';

  @override
  String get warpModeAutoHint =>
      'Terhubung langsung ke Mozilla dulu, lalu lewat WARP jika gagal.';

  @override
  String get warpModeAlways => 'Selalu lewat WARP';

  @override
  String get warpModeAlwaysHint => 'Koneksi ke Mozilla selalu lewat WARP.';

  @override
  String get warpModeOnly => 'Hanya WARP';

  @override
  String get warpModeOnlyHint => 'Mozilla dilewati dan semuanya lewat WARP.';

  @override
  String get warpModeOff => 'Mati';

  @override
  String get warpModeOffHint => 'WARP tidak dipakai.';

  @override
  String get failWarpGaveUp => 'WARP gagal tersambung. Coba lagi.';

  @override
  String get resetSettings => 'Atur ulang pengaturan';

  @override
  String get resetSettingsText => 'Yakin ingin kembali ke pengaturan bawaan?';

  @override
  String get reset => 'Atur ulang';

  @override
  String get resetSettingsDone => 'Pengaturan diatur ulang';

  @override
  String get nyxConnect => 'Connect';

  @override
  String get nyxDisconnect => 'Disconnect';

  @override
  String get nyx3dDepth => '3D depth effects';

  @override
  String get nyxAcceptContinue => 'Accept & Continue';

  @override
  String get nyxAcceptNeeded => 'Accept the rules to continue.';

  @override
  String get nyxAcceptTerms => 'I accept the rules';

  @override
  String get nyxAccountsBackup => 'Firefox accounts and backup';

  @override
  String get nyxAddConfig => 'Add config';

  @override
  String get nyxAddConfigHint =>
      'Paste a subscription link, or one or more config links (vless, vmess, trojan, ss, hysteria2, tuic), one per line.';

  @override
  String get nyxAddConfigTitle => 'Add configs';

  @override
  String get nyxAdvanced => 'All network settings';

  @override
  String get nyxAdvancedHint =>
      'WARP, relay, TLS fragment, upstream proxy, and more';

  @override
  String nyxAllConfigs(int count) {
    return 'All $count configs';
  }

  @override
  String get nyxAllow => 'Allow';

  @override
  String get nyxAllowed => 'Allowed';

  @override
  String get nyxAnimatedBackground => 'Animated background';

  @override
  String get nyxAutoConnect => 'Auto-connect on start';

  @override
  String get nyxAutoSwitch => 'Auto-switch before full';

  @override
  String get nyxBeforeYouStart => 'Before you start';

  @override
  String get nyxBlurStrength => 'Blur strength';

  @override
  String nyxCacheCleared(String size) {
    return 'Cache cleared ($size)';
  }

  @override
  String get nyxClassicDashboard => 'Classic dashboard';

  @override
  String get nyxClearCache => 'Clear cache';

  @override
  String get nyxConfigs => 'Configs';

  @override
  String nyxConfigsAdded(int count) {
    return '$count configs added';
  }

  @override
  String nyxConfigsCount(int count) {
    return 'Configs ($count)';
  }

  @override
  String get nyxConfigsEmpty =>
      'No configs yet. Add a subscription link or paste config links.';

  @override
  String get nyxConnecting => 'Connecting…';

  @override
  String get nyxCore => 'Core';

  @override
  String get nyxCoreValue => 'Firefox · sing-box soon';

  @override
  String get nyxCreateFirefoxAccount => 'Create Firefox Account';

  @override
  String get nyxCredits =>
      'Based on Arman VPN (armanlife/arman-vpn-client). Free software under the GNU GPL-3.0: the source stays open.';

  @override
  String get nyxCustomColor => 'Custom color';

  @override
  String get nyxCustomDns => 'Custom DNS';

  @override
  String get nyxData => 'Data';

  @override
  String get nyxDelete => 'Delete';

  @override
  String get nyxEdgeConfirm => 'I\'ve added NyxonFX to the Edge panel';

  @override
  String get nyxEdgeNeeded =>
      'Add NyxonFX to the Edge panel and confirm it to continue.';

  @override
  String get nyxEdgeNotOpened =>
      'Couldn\'t open the settings. Open Settings › Display › Edge panels yourself.';

  @override
  String get nyxEdgeOpen => 'Open Edge panel settings';

  @override
  String get nyxEdgeOpenedDisplay =>
      'Display settings opened: tap Edge panels.';

  @override
  String get nyxEdgeOpenedSettings =>
      'Settings opened: go to Display › Edge panels.';

  @override
  String get nyxEdgePanel => 'Edge panel';

  @override
  String get nyxEdgePanelShortcut => 'Edge panel shortcut';

  @override
  String get nyxEdgeStep1 =>
      'Turn on Edge panels and open the Apps panel\'s Edit.';

  @override
  String get nyxEdgeStep2 =>
      'Find NyxonFX in the list and drag it into the panel.';

  @override
  String get nyxEdgeStep3 => 'Come back here and confirm below.';

  @override
  String get nyxEdgeTitle => 'Add NyxonFX to Samsung Edge panel';

  @override
  String get nyxEmail => 'Email';

  @override
  String get nyxEngineMissingText =>
      'Connecting through public configs works in the Android app. On this device your configs are saved and can be pinged; use Firefox 50GB to connect.';

  @override
  String get nyxEngineMissingTitle => 'Android only';

  @override
  String get nyxEngineNote =>
      'Public configs are run by unknown third parties: don\'t use them for anything private. On Android, a ping is a real test through the config (sing-box).';

  @override
  String get nyxExportConfigs => 'Export configs (copy)';

  @override
  String nyxExported(int count) {
    return '$count config links copied';
  }

  @override
  String get nyxFaq => 'FAQ';

  @override
  String get nyxFaq50A =>
      'Each free Firefox (Mozilla) account comes with a monthly data allowance. Sign in with one or more accounts; NyxonFX uses one and switches to the next before it runs out.';

  @override
  String get nyxFaq50Q => 'How does the 50 GB plan work?';

  @override
  String get nyxFaqConfigsA =>
      'Open Configs, tap Add config, and paste a subscription link or config links. Test pings and pick one.';

  @override
  String get nyxFaqConfigsQ => 'How do I add configs?';

  @override
  String get nyxFaqProblemsA =>
      'Try another location or config, turn on WARP in All network settings, and send us your logs (Settings › Logs) on Telegram.';

  @override
  String get nyxFaqProblemsQ => 'Connection problems';

  @override
  String get nyxFirefox50 => 'Foxy Fast';

  @override
  String nyxFreePlan(String limit) {
    return 'Free $limit plan';
  }

  @override
  String get nyxGlass => 'Glass';

  @override
  String get nyxGlassOpacity => 'Glass opacity';

  @override
  String get nyxIconFollowsTheme => 'The app icon follows the theme.';

  @override
  String nyxIconNearest(String preset) {
    return 'The app icon uses the nearest preset: $preset.';
  }

  @override
  String get nyxImport => 'Import';

  @override
  String get nyxImportConfigs => 'Import configs';

  @override
  String get nyxKillSwitch => 'Kill switch (Always-on VPN)';

  @override
  String get nyxKillSwitchHint =>
      'In Android\'s VPN settings, turn on Always-on VPN and Block connections without VPN for NyxonFX.';

  @override
  String nyxLeft(String size) {
    return '$size left';
  }

  @override
  String nyxMs(int ms) {
    return '$ms ms';
  }

  @override
  String get nyxNoConfigYet => 'No config chosen';

  @override
  String get nyxNoFirefoxAccount =>
      'No Firefox account yet. Create one or sign in below.';

  @override
  String get nyxNotConnected => 'Not connected';

  @override
  String get nyxNothingImported => 'No new configs found';

  @override
  String get nyxNotifications => 'Notifications';

  @override
  String get nyxOpensInAppBrowser =>
      'Opens Mozilla\'s page in the in-app browser';

  @override
  String get nyxPaste => 'Paste';

  @override
  String get nyxPermBackground => 'Run in background';

  @override
  String get nyxPermNotifications => 'Notifications';

  @override
  String get nyxPermVpn => 'VPN connection';

  @override
  String get nyxPermissions => 'Permissions';

  @override
  String get nyxPingFailed => 'timeout';

  @override
  String get nyxPresetCyberCyan => 'Cyber Cyan';

  @override
  String get nyxPresetHotMagenta => 'Hot Magenta';

  @override
  String get nyxPresetIceBlue => 'Ice Blue';

  @override
  String get nyxPresetNeonViolet => 'Neon Violet';

  @override
  String get nyxPresetSolarGold => 'Solar Gold';

  @override
  String get nyxPresetToxicGreen => 'Toxic Green';

  @override
  String get nyxPublicConfigs => 'Public Configs';

  @override
  String get nyxQuickTile => 'Quick Settings tile';

  @override
  String get nyxQuickTileHint =>
      'Turn NyxonFX on or off from the notification shade';

  @override
  String nyxRenewsInDays(int days) {
    return 'Renews in $days days';
  }

  @override
  String get nyxRequired => 'Required';

  @override
  String get nyxResponseTime => 'Response time: within 24 hours';

  @override
  String get nyxRule1 => 'No illegal use';

  @override
  String get nyxRule2 => 'No data logging by NyxonFX';

  @override
  String get nyxRule3 => 'Fair use of free traffic';

  @override
  String get nyxRule4 => 'Unofficial app, not affiliated with Mozilla';

  @override
  String get nyxSeeAll => 'See all';

  @override
  String get nyxSignIn => 'Sign in';

  @override
  String get nyxSignUpHint =>
      'Enter a new email address to create your free Firefox account, then follow Mozilla\'s steps. NyxonFX activates it when you\'re signed in.';

  @override
  String get nyxSourceCode => 'Source code';

  @override
  String get nyxSpeedInNotification => 'Speed in notification';

  @override
  String get nyxSplitTunnel => 'Per-app proxy (split tunnel)';

  @override
  String nyxSubscriptionFailed(String error) {
    return 'Couldn\'t update: $error';
  }

  @override
  String nyxSubscriptionUpdated(int count) {
    return 'Subscription updated: $count new';
  }

  @override
  String get nyxSubscriptions => 'Subscriptions';

  @override
  String get nyxSupport => 'Support';

  @override
  String get nyxTelegram => 'Telegram';

  @override
  String get nyxTermsTitle => 'Terms & Rules';

  @override
  String get nyxTestAllPings => 'Test all pings';

  @override
  String get nyxThemes => 'Themes & Colors';

  @override
  String get nyxTileHint =>
      'Pull down the notification shade, tap the pencil, and drag the NyxonFX tile in.';

  @override
  String get nyxUnofficial =>
      'Unofficial client. Not affiliated with or endorsed by Mozilla.';

  @override
  String get nyxUpdateSubscription => 'Update subscription';

  @override
  String nyxUpdatedAgo(String ago) {
    return 'Updated $ago';
  }

  @override
  String nyxUsedOf(String limit) {
    return 'used of $limit';
  }

  @override
  String get nyxCreatedBy => 'Created & designed by Ramin';

  @override
  String nyxVersionLine(String version) {
    return 'NyxonFX $version';
  }

  @override
  String get nyxFreeSources => 'Free VPN sources';

  @override
  String get nyxStageWorks => 'Works';

  @override
  String get nyxStageImport => 'Import works · tunnel soon';

  @override
  String get nyxStageSoon => 'Coming soon';

  @override
  String get nyxProvFirefox => 'Free 50 GB with Firefox accounts';

  @override
  String get nyxProvPublic => 'Subscriptions and vless/vmess/trojan links';

  @override
  String get nyxProvProton => 'Free plan: sign up, then import its config';

  @override
  String get nyxProvWireGuard => 'Import a .conf file or paste it';

  @override
  String get nyxProtonSteps =>
      '1. Create a free Proton VPN account in the in-app browser.\n2. On Proton\'s Downloads page, create a WireGuard configuration for a free server and download it.\n3. Import the file here and connect from the Proton home.';

  @override
  String get nyxProtonSignUp => 'Create free account';

  @override
  String get nyxProtonDownloads => 'Open Proton downloads';

  @override
  String get nyxImportProfile => 'Import WireGuard';

  @override
  String get nyxImportProfileHint =>
      'Choose a WireGuard .conf file, or paste its text.';

  @override
  String get nyxChooseFile => 'Choose file';

  @override
  String get nyxProfileInvalid => 'That isn\'t a WireGuard profile';

  @override
  String nyxProfileAdded(String name) {
    return 'Added $name';
  }

  @override
  String get nyxProfiles => 'WireGuard profiles';

  @override
  String get nyxTunnelSoon => 'tunnel soon';

  @override
  String get nyxVipTitle => 'Unlock the VIP config';

  @override
  String get nyxVipText =>
      'The fastest config is VIP. Support NyxonFX with a star on GitHub, then enter your GitHub username to unlock it.';

  @override
  String get nyxVipStar => 'Star NyxonFX on GitHub';

  @override
  String get nyxVipUsername => 'GitHub username';

  @override
  String get nyxVipVerify => 'Verify';

  @override
  String get nyxVipChecking => 'Checking…';

  @override
  String get nyxVipUnlocked => 'Thank you! VIP unlocked.';

  @override
  String get nyxVipNotStarred =>
      'No star from this user yet. Star the project, then try again.';

  @override
  String get nyxVipRateLimited =>
      'GitHub is busy right now. Try again in a few minutes.';

  @override
  String get nyxVipOffline =>
      'Couldn\'t reach GitHub. Check the connection and try again.';

  @override
  String get nyxVipInvalidName => 'Enter a valid GitHub username';

  @override
  String get nyxOff => 'Off';

  @override
  String nyxEveryMinutes(int minutes) {
    return 'Every $minutes min';
  }

  @override
  String get nyxCleanIp => 'Clean IP scanner';

  @override
  String get nyxCleanIpHint =>
      'Scans Cloudflare\'s addresses for the quickest connection on port 443 from your network. Use one as the server address of a config that runs behind Cloudflare (keeps its SNI/Host).';

  @override
  String get nyxStartScan => 'Start scan';

  @override
  String get nyxStop => 'Stop';

  @override
  String get nyxCopy => 'Copy';

  @override
  String get nyxCopied => 'Copied';

  @override
  String get nyxApplyToConfig => 'Use in the chosen config';

  @override
  String nyxIpApplied(String name) {
    return 'Server address of $name changed';
  }

  @override
  String get nyxIpNotApplied =>
      'Choose a VLESS, VMess, Trojan, Hysteria2 or TUIC config first';

  @override
  String get nyxPingTest => 'Ping test';

  @override
  String get nyxTestUrl => 'Test URL';

  @override
  String get nyxTestUrlHint =>
      'For the real-delay test once public configs connect; today\'s ping is a TCP connect to the server.';

  @override
  String get nyxTimeoutMs => 'Timeout (ms)';

  @override
  String get nyxAutoUpdate => 'Auto-update subscriptions';

  @override
  String get nyxAutoUpdateHint =>
      'Runs while NyxonFX is open or its VPN is running; Android may pause it when the app is closed.';

  @override
  String get nyxAntiDpi => 'Anti-DPI (TLS fragment)';

  @override
  String get nyxIpv6 => 'IPv6';

  @override
  String get nyxIpv6Hint => 'IP version, in the connection settings';

  @override
  String get nyxReconnect => 'Reconnect on network change';

  @override
  String get nyxAutomatic => 'Automatic';

  @override
  String get nyxBattery => 'Battery optimization exemption';

  @override
  String get nyxTools => 'Tools';

  @override
  String get nyxConnectionType => 'Connection type';

  @override
  String get nyxTypeVpn => 'VPN (whole device)';

  @override
  String get nyxTypeVpnHint =>
      'Every app goes through NyxonFX, except bypassed apps';

  @override
  String get nyxTypePerApp => 'Per-app';

  @override
  String get nyxTypePerAppHint => 'Only the apps you choose use the VPN';

  @override
  String get nyxTypeProxy => 'Proxy only';

  @override
  String get nyxTypeProxyHint => 'No VPN: apps set to the local proxy use it';

  @override
  String get nyxBypassIran => 'Bypass Iran';

  @override
  String get nyxBypassIranHint =>
      'Iranian sites and apps go directly, so they keep working while connected';

  @override
  String nyxIranOn(int count) {
    return 'Bypass Iran is on · $count apps added to the bypass list';
  }

  @override
  String get nyxBackup => 'Back up NyxonFX settings & configs';

  @override
  String get nyxBackupCopied =>
      'Backup copied as text. Keep it somewhere safe.';

  @override
  String get nyxRestore => 'Restore from backup';

  @override
  String get nyxRestoreHint => 'Paste the backup text';

  @override
  String get nyxRestored => 'Restored';

  @override
  String get nyxRestoreInvalid => 'That isn\'t a NyxonFX backup';

  @override
  String get nyxStyles => 'Styles';

  @override
  String get nyxStyleMidnightTeal => 'Midnight Teal Glass';

  @override
  String get nyxStyleNeon3d => '3D Neon';

  @override
  String get nyxStyleAurora => 'Aurora';

  @override
  String get nyxStyleObsidian => 'Obsidian Neon';

  @override
  String get nyxStyleEclipse => 'Eclipse';

  @override
  String get nyxColorPalettes => 'Color palettes';

  @override
  String get nyxNeonPresets => 'Neon presets';

  @override
  String get nyxCuratedPalettes => 'Curated palettes';

  @override
  String get nyxPaletteMidnightTeal => 'Midnight Teal';

  @override
  String get nyxPaletteAuroraViolet => 'Aurora Violet';

  @override
  String get nyxPaletteObsidianMagenta => 'Obsidian Pink';

  @override
  String get nyxPaletteLimeVolt => 'Lime Volt';

  @override
  String get nyxPaletteEclipseGold => 'Eclipse Gold';

  @override
  String get nyxPaletteSunsetCoral => 'Sunset Coral';

  @override
  String get nyxPaletteCrimsonPulse => 'Crimson Pulse';

  @override
  String get nyxPaletteOceanBlue => 'Ocean Blue';

  @override
  String get nyxPaletteArcticFrost => 'Arctic Frost';

  @override
  String get nyxDisplay => 'Display';

  @override
  String get nyxAmoled => 'AMOLED black';

  @override
  String get nyxAmoledHint =>
      'Pure black backgrounds and darker glass; saves battery on OLED screens.';

  @override
  String get nyxDynamicColor => 'Dynamic color';

  @override
  String get nyxDynamicColorHint =>
      'Takes the accent from your wallpaper (Material You).';

  @override
  String get nyxPreview => 'Live preview';

  @override
  String get nyxPreviewProtected => 'Protected';

  @override
  String get nyxSplashBy => 'by Ramin';

  @override
  String get nyxSecConnection => 'Connection';

  @override
  String get nyxSecSecurity => 'Security & privacy';

  @override
  String get nyxSecNetwork => 'Network & DNS';

  @override
  String get nyxSecAntiFilter => 'Anti-filter';

  @override
  String get nyxSecServers => 'Servers & configs';

  @override
  String get nyxSecAppearance => 'Appearance';

  @override
  String get nyxSecTools => 'Tools & diagnostics';

  @override
  String get nyxSecData => 'Backup & data';

  @override
  String get nyxSecAbout => 'About & support';

  @override
  String nyxSecCount(int count) {
    return '$count items';
  }

  @override
  String get nyxAccountNoticeTitle => 'Before you sign in';

  @override
  String get nyxAccountNoticeBody =>
      'NyxonFX is an unofficial client: it is not made or endorsed by Mozilla. Using a Firefox account through it may go against Mozilla\'s terms, and Mozilla could limit or ban the account. Use an account you can afford to lose. Your password is used only to sign in with Mozilla, and the account\'s tokens stay on this device.';

  @override
  String get nyxAccountNoticeAgree => 'I understand, continue';

  @override
  String get nyxAccountNotice => 'Account notice';

  @override
  String get nyxDoctor => 'Connection Doctor';

  @override
  String get nyxDoctorHint =>
      'One tap tests DNS, TCP, TLS, UDP, your relay and the tunnel, then explains what is wrong';

  @override
  String get nyxDoctorRun => 'Run the test';

  @override
  String get nyxDoctorRunning => 'Testing…';

  @override
  String get nyxDoctorDns => 'DNS (finding addresses)';

  @override
  String get nyxDoctorTcp => 'TCP to Mozilla';

  @override
  String get nyxDoctorTls => 'TLS handshake';

  @override
  String get nyxDoctorUdp => 'UDP (used by HTTP/3)';

  @override
  String get nyxDoctorRelay => 'Your relay';

  @override
  String get nyxDoctorTunnel => 'Through the tunnel';

  @override
  String get nyxDoctorNoRelay => 'No relay set';

  @override
  String get nyxDoctorNotConnected => 'Not connected';

  @override
  String get nyxDoctorVerdict => 'What it means';

  @override
  String get nyxCauseOffline =>
      'Your internet isn\'t reaching anything. Check Wi-Fi or mobile data and airplane mode, or try another network.';

  @override
  String get nyxCauseDns =>
      'Addresses can\'t be found: DNS is blocked or broken on this network. Set a DNS over HTTPS server.';

  @override
  String get nyxCauseTcp =>
      'Mozilla\'s servers can\'t be reached; this network is probably filtering them. Try WARP or a relay.';

  @override
  String get nyxCauseTls =>
      'The connection opens but the secure handshake is cut: deep packet inspection (DPI). Turn on TLS fragmentation (Anti-DPI).';

  @override
  String get nyxCauseUdp =>
      'UDP is blocked on this network, so HTTP/3 can\'t work. The app falls back to HTTP/2 by itself; nothing to do.';

  @override
  String get nyxCauseRelay =>
      'Your relay isn\'t answering. Check its address or turn it off.';

  @override
  String get nyxCauseTunnel =>
      'The network is fine but the tunnel test failed: the account may be out of data or signed out. Check Accounts or choose another server.';

  @override
  String get nyxCauseOk =>
      'Everything passed. If a site still doesn\'t open, the site itself may be down or blocking VPNs.';

  @override
  String get nyxDoctorFix => 'Fix it';

  @override
  String nyxDoctorExit(String ip) {
    return 'Exit address: $ip';
  }

  @override
  String get nyxDoctorIpv6Note =>
      'IPv6 is routed into the tunnel as well, so it can\'t leak around it. The app itself stays outside the tunnel, so these tests see your own network.';

  @override
  String get nyxErrorReport => 'Error report';

  @override
  String get nyxErrorReportHint =>
      'A cleaned log for support: emails, addresses and keys removed';

  @override
  String get nyxErrorReportConsent =>
      'Review it below. Nothing leaves your phone unless you copy, save or email it yourself.';

  @override
  String get nyxReportCopy => 'Copy';

  @override
  String get nyxReportSave => 'Save';

  @override
  String get nyxReportEmail => 'Email support';

  @override
  String get nyxReportCopied => 'Report copied';

  @override
  String get nyxReportEmailHint =>
      'The report is copied: paste it into the email.';

  @override
  String get nyxReportSendTo => 'Send the report to support';

  @override
  String nyxReportTelegram(String id) {
    return 'Telegram: $id';
  }

  @override
  String nyxReportGmail(String address) {
    return 'Gmail: $address';
  }

  @override
  String get nyxTrust => 'Trust & privacy';

  @override
  String get nyxTrustHint =>
      'Privacy, where your data goes, file hashes, reporting a vulnerability';

  @override
  String get nyxTrustPrivacyTitle => 'Privacy';

  @override
  String get nyxTrustPrivacy =>
      'NyxonFX has no servers of its own, no analytics and no ads. Accounts, settings and logs stay on this device; nothing is sent to the developer.';

  @override
  String get nyxTrustPathTitle => 'Where your data goes';

  @override
  String get nyxTrustPath =>
      'Firefox 50GB: your apps → this phone\'s VPN → Mozilla\'s VPN servers → the internet. Signing in talks to accounts.firefox.com. With WARP on, some connections go through Cloudflare instead. A relay, if you set one, carries only sign-in and API requests, never your traffic. Updates and routing lists come from GitHub.';

  @override
  String get nyxTrustHashesTitle => 'Check the files';

  @override
  String get nyxTrustHashes =>
      'Each release lists the SHA-256 of every file in SHA256SUMS.txt. Compare it with the APK before installing. The code is open (GPL-3.0) and the APKs are built from it by GitHub Actions.';

  @override
  String get nyxTrustVulnTitle => 'Report a vulnerability';

  @override
  String get nyxTrustVuln =>
      'Found a security problem? Email nyxonfx@gmail.com with the subject \"Security\" instead of opening a public issue, so it can be fixed before it is shared.';

  @override
  String get nyxTrustReleases => 'Releases';

  @override
  String get nyxTrustSource => 'Source code';

  @override
  String get nyxStatDown => 'Down';

  @override
  String get nyxStatUp => 'Up';

  @override
  String get nyxStatPing => 'Ping';

  @override
  String nyxStageIp(String ip) {
    return 'IP $ip';
  }

  @override
  String get nyxRemoteUpdate => 'A new version is ready';

  @override
  String get nyxRemoteMaintenance => 'Maintenance notice';

  @override
  String get nyxRemoteNews => 'News';

  @override
  String get nyxRemoteLater => 'Later';

  @override
  String get nyxRemoteDownload => 'Download';

  @override
  String get nyxRemoteOpen => 'Open';

  @override
  String get nyxAppIcon => 'App icon';

  @override
  String get nyxAppIconAuto => 'Auto (follows the theme)';

  @override
  String get nyxAppIconHint =>
      'Some launchers take a few seconds to show the new icon, and may move it on the home screen.';

  @override
  String get nyxIconTeal => 'Midnight Teal';

  @override
  String get nyxIconObsidian => 'Obsidian Black';

  @override
  String get nyxSubStartup => 'Start & reconnect';

  @override
  String get nyxSubMode => 'How traffic goes';

  @override
  String get nyxSubProtection => 'Protection';

  @override
  String get nyxSubTransparency => 'Transparency';

  @override
  String get nyxSubDnsIp => 'DNS & IP';

  @override
  String get nyxSubRoutingTun => 'Routing & tunnel';

  @override
  String get nyxSubBypass => 'Bypass';

  @override
  String get nyxSubScanners => 'Scanners';

  @override
  String get nyxSubLook => 'Look';

  @override
  String get nyxSubShortcuts => 'Shortcuts & notifications';

  @override
  String get nyxSubDiagnostics => 'Diagnostics';

  @override
  String get nyxSubMaintenance => 'Maintenance';

  @override
  String get nyxSubBackup => 'Backup';

  @override
  String get nyxSubReset => 'Reset';

  @override
  String get nyxPublicConnected => 'Connected';

  @override
  String get nyxPublicAuto => 'Fastest server (auto)';

  @override
  String get nyxPublicAutoHint =>
      'Picks a working public server and switches when it slows down.';

  @override
  String get nyxPublicServers => 'Public servers';

  @override
  String nyxPublicServersCount(int count, int countries) {
    return '$count tested servers in $countries countries';
  }

  @override
  String get nyxPublicRefresh => 'Find servers';

  @override
  String get nyxPublicRefreshing => 'Finding and testing servers…';

  @override
  String get nyxPublicNoPool =>
      'No tested servers yet. Tap Find servers; it takes a minute or two.';

  @override
  String get nyxPublicNotice =>
      'Public servers are run by unknown third parties, who can see where your traffic goes. Don\'t use them for banking or anything private.';

  @override
  String nyxPublicStartFailed(String error) {
    return 'Couldn\'t connect: $error';
  }

  @override
  String get nyxPublicVpnDenied => 'Android didn\'t allow the VPN.';

  @override
  String get nyxPublicEngine => 'Public configs engine';

  @override
  String get nyxPublicAutoSwitch => 'Switch when slow';

  @override
  String get nyxPublicAutoSwitchHint =>
      'Checks the server every 30 seconds and moves to another one, from the same country first, when it\'s slow or fails.';

  @override
  String get nyxPublicMaxDelay => 'Slow above (ms)';

  @override
  String get nyxPublicCheckEvery => 'Check every (seconds)';

  @override
  String get nyxPublicRefreshEvery => 'Find servers again every (minutes)';

  @override
  String get nyxPublicCountry => 'Preferred country';

  @override
  String get nyxPublicCountryAny => 'Fastest anywhere';

  @override
  String get nyxPublicCountryHint =>
      'A two-letter code, such as DE; empty for any country.';

  @override
  String get nyxPublicTestUrl => 'Test URL';

  @override
  String get nyxSubServers => 'Servers';

  @override
  String get nyxSubConfigs => 'Configs & subscriptions';

  @override
  String get nyxSignedIn => 'Signed in';

  @override
  String get nyxDataSaver => 'Data Saver';

  @override
  String get nyxDataSaverHint =>
      'Iranian sites and apps skip the VPN (public configs), so they use domestic data. Off by default.';

  @override
  String get nyxDataSaverHeavy => 'Also bypass heavy background apps';

  @override
  String get nyxDataSaverHeavyHint =>
      'Play Store updates and photo backup go around the VPN. Applies the next time you connect.';

  @override
  String get nyxDataSaverOn => 'Data Saver on';

  @override
  String get nyxDataSaverOff => 'Data Saver off';

  @override
  String get nyxDataSaverReset => 'Reset usage counters';

  @override
  String get nyxDataSaverResetDone => 'Usage counters reset';

  @override
  String get nyxFrontHop => 'Firefox: how to reach Mozilla';

  @override
  String get nyxFrontHopHint =>
      'The path Firefox 50GB mode uses to reach Mozilla. Applies the next time Firefox mode starts.';

  @override
  String get nyxFrontHopRestart =>
      'Saved. Turn Firefox mode off and on to apply it.';

  @override
  String get nyxFrontHopSaved =>
      'Saved. It applies the next time Firefox mode starts.';

  @override
  String get nyxHopAuto => 'Auto';

  @override
  String get nyxHopRelay => 'Relay (default)';

  @override
  String get nyxHopWarp => 'WARP';

  @override
  String get nyxHopPublic => 'Public config';

  @override
  String get nyxHopAutoHint =>
      'For now the same as Relay: direct first, then the engine\'s own WARP fallback.';

  @override
  String get nyxHopRelayHint => 'The engine as it is. Nothing changes.';

  @override
  String get nyxHopWarpHint =>
      'Through Cloudflare WARP from the start. WARP may still look Iranian to Mozilla.';

  @override
  String get nyxHopPublicHint =>
      'Through the best public config in the pool. The reliable path; refresh the pool first.';

  @override
  String get nyxUsageMonth => 'This month\'s data';

  @override
  String get nyxUsageDomestic => 'Domestic';

  @override
  String get nyxUsageInternational => 'International';

  @override
  String get nyxUsageSaved => 'Saved ≈';

  @override
  String get nyxUsageCaveat =>
      'An estimate: your operator decides what it bills as domestic. Irancell bills everything as international while a VPN is on.';

  @override
  String get nyxSignupGuide => 'Sign-up guide';

  @override
  String get nyxSignupDirect =>
      'No public config is ready, so this page opens directly and may be filtered. Connect first, or refresh the public pool.';

  @override
  String get nyxGuideNoAutofill =>
      'You fill every form yourself. NyxonFX never fills or creates accounts for you.';

  @override
  String get nyxGuideMozilla1 => 'Turn NyxonFX on first.';

  @override
  String get nyxGuideMozilla2 => 'Open the sign-up page here.';

  @override
  String get nyxGuideMozilla3 => 'Use a real email you can open (Gmail).';

  @override
  String get nyxGuideMozilla4 => 'Enter the code Mozilla emails you.';

  @override
  String get nyxGuideMozilla5 => 'Add the account in Accounts.';

  @override
  String get nyxGuideProton1 => 'Connect first (any mode).';

  @override
  String get nyxGuideProton2 => 'Open account.proton.me/signup.';

  @override
  String get nyxGuideProton3 => 'Pick the Free plan.';

  @override
  String get nyxGuideProton4 => 'Verify with the code sent to your email.';

  @override
  String get nyxGuideProton5 => 'Downloads › WireGuard: download a config.';

  @override
  String get nyxGuideProton6 => 'Import the .conf file here.';

  @override
  String get nyxWgImport => 'Import a WireGuard file (.conf)';

  @override
  String get nyxWgNoFile => 'No WireGuard file yet';

  @override
  String get nyxWgNotInBuild =>
      'This build cannot run WireGuard yet; the file is kept for when it can.';

  @override
  String get nyxWgOpensInApp =>
      'Sign-up pages open in the in-app browser, through a working config.';

  @override
  String get nyxWgSignUp => 'Sign up';

  @override
  String get nyxWgGetConfig => 'Config';

  @override
  String get nyxAllSettings => 'All settings';

  @override
  String get nyxRailDoctor => 'Doctor';

  @override
  String get nyxRailShare => 'Share';

  @override
  String get nyxRailAuto => 'Auto select';

  @override
  String get nyxRailProtocol => 'Protocol';

  @override
  String get nyxRailTheme => 'Theme';

  @override
  String get nyxGroupConnection => 'Connection';

  @override
  String get nyxGroupApp => 'App';

  @override
  String get nyxGroupData => 'Data';

  @override
  String get nyxAutoSwitchFull => 'Auto-switch when full';

  @override
  String get nyxTrademarks =>
      'The NyxonFX name, logo and artwork are trademarks, not GPL (TRADEMARKS.md)';

  @override
  String get nyxIconNX => 'NX Shield (main)';

  @override
  String get nyxFullEffects => 'Full effects';

  @override
  String get nyxFullEffectsHint =>
      'Live glass blur and moving backgrounds. Heavier on the phone; off is the light, fast look.';

  @override
  String get nyxEffectsOnlyFull =>
      'Blur and the moving background apply with Full effects on.';

  @override
  String get nyxSecAdvanced => 'Advanced';

  @override
  String get nyxNoVpnSignup =>
      'Sign up / sign in to Firefox, no other VPN needed';

  @override
  String get nyxNoVpnSignupHint =>
      'Mozilla\'s page opens through a free public config inside the app. You type everything yourself.';

  @override
  String get nyxPublicPathStarting =>
      'Opening a path to Mozilla through a public config…';

  @override
  String get nyxPublicPathFinding =>
      'Finding a working public config (up to two minutes)…';

  @override
  String get nyxPublicPathOn => 'Through a public config: no other VPN needed.';

  @override
  String get nyxPublicPathFailed =>
      'No public config answered, so Mozilla\'s page opens directly (with TLS fragmentation).';

  @override
  String get nyxSecRouting => 'Routing';

  @override
  String get nyxReconnectHint =>
      'Always on: when Wi-Fi or mobile data changes, the VPN reconnects by itself';

  @override
  String get nyxIranDirect => 'Iranian sites & apps direct';

  @override
  String get nyxIranDirectHint =>
      'Iranian sites and apps skip the VPN in both modes, so they stay fast and use domestic data';

  @override
  String get nyxSecureDns => 'Secure DNS';

  @override
  String get nyxSecureDnsHint => 'DNS over HTTPS and the servers the VPN asks';

  @override
  String get nyxDiagnose => 'Diagnose';

  @override
  String get nyxDiagnoseHint =>
      'One tap: network, tunnel and server checks, the ping test and an error report';

  @override
  String get nyxDiagnosePublic => 'Public config (delay through it)';

  @override
  String get nyxBackupRestore => 'Backup & Restore';

  @override
  String get nyxBackupRestoreHint =>
      'Settings, configs, subscriptions and Firefox accounts';

  @override
  String get nyxSubscriptionBackup => 'Copy subscription links';

  @override
  String nyxSubscriptionsCopied(int count) {
    return '$count subscription links copied';
  }

  @override
  String get nyxShortcuts => 'Shortcuts';

  @override
  String get nyxShortcutsHint =>
      'Quick Settings tile, home-screen widget and Edge panel';

  @override
  String get nyxHomeWidget => 'Home-screen widget';

  @override
  String get nyxHomeWidgetHint =>
      'The VPN\'s state and one-tap connect on your home screen';

  @override
  String get nyxHomeWidgetManual =>
      'Long-press your home screen, tap Widgets and drag NyxonFX in.';

  @override
  String get nyxIpVersion => 'IPv4 / IPv6 & core';

  @override
  String get nyxIpVersionHint =>
      'The IP version and the core\'s connection settings';

  @override
  String get nyxNetworkDashboard => 'Network settings & classic dashboard';

  @override
  String get nyxNetworkDashboardHint =>
      'Classic dashboard, Firefox servers, relay, upstream proxy and every network setting';

  @override
  String get nyxServiceTest => 'Test';

  @override
  String get nyxServiceTestTitle => 'Services through this server';

  @override
  String get nyxServiceBlocked => 'Blocked here';

  @override
  String get nyxServiceFail => 'Unreachable';

  @override
  String get nyxServiceTesting => 'Testing…';

  @override
  String get nyxServiceAgain => 'Test again';

  @override
  String get nyxServiceNoEngine =>
      'The service test runs through the public configs engine (Android).';

  @override
  String get nyxServiceNote =>
      'Blocked here: the service answered but refuses this server\'s country (HTTP 403 or a region page). Unreachable: no answer within 8 seconds.';

  @override
  String get nyxSmartActivate => 'Smart Activate';

  @override
  String get nyxSmartStepSaved => 'Testing your good configs…';

  @override
  String get nyxSmartStepPool => 'Picking the fastest public config…';

  @override
  String get nyxSmartStepFirefox => 'Connecting Firefox 50 GB…';

  @override
  String get nyxSmartStepMirrors => 'Fetching fresh configs through mirrors…';

  @override
  String get nyxSmartStepFragment => 'Firefox with TLS fragmentation…';

  @override
  String get nyxSmartStepSni => 'Firefox with SNI split…';

  @override
  String get nyxSmartStepRecord => 'Firefox with split TLS records…';

  @override
  String get nyxSmartDonePublic => 'Connected with the fastest public config';

  @override
  String get nyxSmartDoneFirefox => 'Connected with Firefox 50 GB';

  @override
  String get nyxSmartNone =>
      'Nothing connected. Turn on Iran emergency mode in Settings › Connection to try every anti-filter method.';

  @override
  String get nyxSmartNoneEmergency =>
      'Nothing connected, even with every anti-filter method. Try again later or on another network.';

  @override
  String get nyxRotateExit => 'Rotate exit';

  @override
  String get nyxRotateExitHint =>
      'While a public config is connected, moves to another fast one every few minutes. It changes the exit address only, not your device\'s fingerprint.';

  @override
  String get nyxEmergency => 'Iran emergency mode';

  @override
  String get nyxEmergencyHint =>
      'When nothing connects, Smart Activate tries in turn: fresh configs through mirrors, Firefox with TLS fragmentation, SNI split and split records, then public configs. The method that worked stays set.';

  @override
  String get nyxShareQr => 'Share as QR';

  @override
  String get nyxShareQrTooLong =>
      'This link is too long for a QR code; share or copy it instead.';

  @override
  String get nyxShareQrNote =>
      'Anyone with this link can use this public config. Scan it in NyxonFX or any v2ray client.';

  @override
  String get nyxShareLink => 'Share';

  @override
  String get nyxCopyLink => 'Copy link';

  @override
  String get nyxLinkCopied => 'Link copied';

  @override
  String get nyxConfigMenu => 'More';

  @override
  String get nyxUsage => 'Usage';

  @override
  String get nyxUsageHint =>
      'Data today, connected time and Firefox 50 GB left';

  @override
  String get nyxUsageToday => 'Data today';

  @override
  String get nyxUsageConnected => 'Connected for';

  @override
  String get nyxUsageNotConnected => 'Not connected';

  @override
  String get nyxUsageFirefoxLeft => 'Firefox left';

  @override
  String nyxUsageOf(String total) {
    return 'of $total';
  }

  @override
  String get nyxUsagePublicToday => 'Public configs today';

  @override
  String get nyxUsageFirefoxToday => 'Firefox 50 GB today';

  @override
  String get nyxUsageNote =>
      'Counted on this phone. Firefox left is the active account\'s own counter from Mozilla. A public config\'s connected time starts when the app first saw it connected.';

  @override
  String get nyxThemeTeal => 'NX Teal';

  @override
  String get nyxThemeGold => 'NX Gold';

  @override
  String get nyxThemeViolet => 'NX Violet';

  @override
  String get nyxThemeTealHint =>
      'Charcoal matte with electric teal. The default.';

  @override
  String get nyxThemeGoldHint => 'Graphite with warm gold.';

  @override
  String get nyxThemeVioletHint => 'Near black with violet and magenta.';

  @override
  String get nyxThemesHint =>
      'Six looks and your own, all light on the phone: matte cards, soft shadows, no live blur.';

  @override
  String get nyxSignupLoading => 'Loading the page through the proxy…';

  @override
  String get nyxSignupLoadFailedTitle => 'The page did not open';

  @override
  String get nyxSignupLoadFailedBody =>
      'This route may be filtered or slow. Try another config, or one of the official addresses below: they open through the same proxy.';

  @override
  String get nyxSignupNextConfig => 'Retry through another config';

  @override
  String get nyxSignupRetry => 'Try again';

  @override
  String get nyxSignupAltLinks => 'Other official addresses';

  @override
  String get nyxSignupSystemBrowser => 'Open in the phone\'s browser';

  @override
  String get nyxSignupFindingNext => 'Testing the next fastest config…';

  @override
  String get nyxSignupNextConfigOn => 'Now through another config.';

  @override
  String get nyxSignupNoOtherConfig =>
      'No other config answered; the page keeps its route.';

  @override
  String get nyxSignupFragment => 'Open with TLS fragmentation (no config)';

  @override
  String get nyxEmailAutoTitle => 'Automatic email creation';

  @override
  String get nyxEmailAutoCardHint =>
      'Can\'t reach the sign-up page, or don\'t know how to make an email? Support makes one for you.';

  @override
  String get nyxEmailAutoIntro =>
      'Hello, dear user. If you could not reach the site to sign up, or you don\'t know how to make an email address, fill in the request form and be a little patient: support will create the email and send it to you.';

  @override
  String get nyxEmailContinue => 'Continue';

  @override
  String get nyxEmailFormTitle => 'Email creation request form';

  @override
  String get nyxEmailForFirefox => 'For: an email for a Firefox account';

  @override
  String get nyxEmailForProton => 'For: a Proton account';

  @override
  String get nyxEmailTelegram => 'Telegram ID';

  @override
  String get nyxEmailRubika => 'Rubika ID';

  @override
  String get nyxEmailEmail => 'Email';

  @override
  String get nyxEmailEmailHint => 'Your current email, for support\'s answer';

  @override
  String get nyxEmailContactRule =>
      'Fill in Telegram or Rubika (at least one).';

  @override
  String get nyxEmailTelegramInvalid =>
      '5–32 letters, digits or _, starting with a letter';

  @override
  String get nyxEmailRubikaInvalid =>
      '3–32 letters, digits, _ or ., starting with a letter';

  @override
  String get nyxEmailEmailInvalid => 'Enter a valid email, like name@gmail.com';

  @override
  String get nyxEmailRequired => 'Required';

  @override
  String get nyxEmailNoPassword =>
      'Never send a password: support only needs your ID and email.';

  @override
  String get nyxPuzzleTitle => 'Security check';

  @override
  String get nyxPuzzleHint =>
      'Press and drag the missing letter into the glowing slot.';

  @override
  String get nyxPuzzleWrong =>
      'Not that one. The letters were shuffled; try again.';

  @override
  String get nyxPuzzleSolved => 'Verified';

  @override
  String get nyxPuzzleSlot => 'Empty slot in the word';

  @override
  String nyxPuzzleTile(String letter) {
    return 'Letter $letter, drag it to the slot';
  }

  @override
  String get nyxEmailSubmit => 'Send request';

  @override
  String get nyxEmailSending => 'Sending, through a config where needed…';

  @override
  String get nyxEmailSentTitle => 'Request sent';

  @override
  String get nyxEmailSentBody =>
      'Support will contact you soon via Telegram/Rubika.';

  @override
  String nyxEmailRequestId(String id) {
    return 'Request ID: $id';
  }

  @override
  String get nyxEmailFailedTitle => 'The request was not sent';

  @override
  String get nyxEmailFailNetwork =>
      'Support\'s server could not be reached, directly or through a config.';

  @override
  String get nyxEmailFailRate =>
      'Too many requests from this network. Please try again in an hour.';

  @override
  String nyxEmailFailRejected(String detail) {
    return 'Support\'s server did not accept the form ($detail).';
  }

  @override
  String get nyxEmailFailNotConfigured =>
      'Requests are not open in this version yet. Send it on Telegram instead.';

  @override
  String get nyxEmailViaTelegram =>
      'Copy the request and send it on Telegram @nyxonfx';

  @override
  String get nyxEmailCopied => 'Request copied. Paste it in the chat.';

  @override
  String get nyxEmailDone => 'Done';

  @override
  String get nyxCompatTitle => 'Compatibility test';

  @override
  String get nyxCompatMatrix => 'PLATFORM COMPATIBILITY MATRIX';

  @override
  String get nyxCompatButton => 'CONFIG TEST';

  @override
  String get nyxCompatOptimizedRoute => 'OPTIMIZED ROUTE';

  @override
  String get nyxCompatSuitableFor => 'SUITABLE FOR APP';

  @override
  String get nyxCompatNotRunYet => 'Not tested yet. Tap CONFIG TEST.';

  @override
  String nyxCompatVpnOn(String name) {
    return 'VPN connected · $name';
  }

  @override
  String get nyxCompatVpnOff => 'VPN off: routes are tested on their own';

  @override
  String nyxCompatLastTest(String when) {
    return 'Last test: $when';
  }

  @override
  String get nyxCompatNever => 'never';

  @override
  String get nyxCompatJustNow => 'just now';

  @override
  String nyxCompatMinutesAgo(int n) {
    return '$n min ago';
  }

  @override
  String nyxCompatHoursAgo(int n) {
    return '$n h ago';
  }

  @override
  String get nyxCompatStale =>
      'These results are old; access may have changed. Test again.';

  @override
  String get nyxCompatRetest => 'Test again';

  @override
  String get nyxCompatQuick => 'Quick';

  @override
  String get nyxCompatFull => 'Full';

  @override
  String get nyxCompatDisclaimer =>
      'Results are based on network access and the service\'s answer; they are not a lasting guarantee.';

  @override
  String get nyxCompatImportant => 'Important services';

  @override
  String get nyxCompatBestRoutes => 'Best route for each service';

  @override
  String get nyxCompatOk => 'Available';

  @override
  String get nyxCompatSlow => 'Slow or unstable';

  @override
  String get nyxCompatFailed => 'Failed';

  @override
  String get nyxCompatTesting => 'Testing';

  @override
  String get nyxCompatUntested => 'Not tested';

  @override
  String get nyxCompatUnknown => 'Unknown';

  @override
  String get nyxCompatGroupVideo => 'Video';

  @override
  String get nyxCompatGroupSearchAi => 'Search & AI';

  @override
  String get nyxCompatGroupMessengers => 'Messengers';

  @override
  String get nyxCompatGroupSocial => 'Social networks';

  @override
  String get nyxCompatGroupWork => 'Work & cloud tools';

  @override
  String get nyxCompatGroupStores => 'App stores & games';

  @override
  String get nyxCompatGroupNews => 'News & general sites';

  @override
  String get nyxCompatGroupCustom => 'Your services';

  @override
  String get nyxCompatStepChecking =>
      'Checking the connection and picking routes…';

  @override
  String nyxCompatStepRoute(int i, int n) {
    return 'Testing route $i of $n: DNS, destinations, latency…';
  }

  @override
  String get nyxCompatStepAlternate =>
      'Trying an alternate route for what failed…';

  @override
  String nyxCompatRouteN(int n) {
    return 'Route $n';
  }

  @override
  String get nyxCompatService => 'Service';

  @override
  String get nyxCompatSuggested => 'Suggested route';

  @override
  String get nyxCompatQuality => 'Quality';

  @override
  String get nyxCompatStable => 'Stable';

  @override
  String get nyxCompatUnstable => 'Unstable';

  @override
  String get nyxCompatLatency => 'Latency';

  @override
  String get nyxCompatTestedAt => 'Last test';

  @override
  String get nyxCompatConnect => 'Connect to this route';

  @override
  String get nyxCompatDetails => 'See details';

  @override
  String nyxCompatWhy(String why) {
    return 'Why this route: $why';
  }

  @override
  String nyxCompatWhyText(String state, int loss, String ms) {
    return '$state here, $loss% loss, $ms';
  }

  @override
  String get nyxCompatNoRoute => 'No route carried this service.';

  @override
  String nyxCompatMs(int ms) {
    return '$ms ms';
  }

  @override
  String get nyxCompatConfigId => 'Config name / ID';

  @override
  String get nyxCompatLoss => 'Packet loss';

  @override
  String get nyxCompatEncryption => 'Encryption';

  @override
  String get nyxCompatDestinations => 'Destinations tested';

  @override
  String nyxCompatLocalDns(String state) {
    return 'local DNS: $state';
  }

  @override
  String get nyxCompatDnsOk => 'ok';

  @override
  String get nyxCompatDnsPoisoned => 'filtered (block page)';

  @override
  String get nyxCompatDnsFail => 'no answer';

  @override
  String get nyxCompatRawConfig => 'Raw config (keep it private)';

  @override
  String get nyxCompatShowRaw => 'Show';

  @override
  String get nyxCompatCopyRaw => 'Copy';

  @override
  String get nyxCompatEncReality => 'TLS 1.3 with Reality';

  @override
  String get nyxCompatEncTls => 'TLS';

  @override
  String get nyxCompatEncQuic => 'QUIC (TLS 1.3)';

  @override
  String get nyxCompatEncWireGuard => 'WireGuard (Noise)';

  @override
  String nyxCompatEncShadowsocks(String method) {
    return 'Shadowsocks AEAD ($method)';
  }

  @override
  String get nyxCompatEncVmess => 'VMess\'s own encryption (no TLS)';

  @override
  String get nyxCompatEncNone => 'No encryption of its own';

  @override
  String get nyxCompatReasonTimeout => 'The service is slow to answer';

  @override
  String get nyxCompatReasonDns => 'The service\'s name could not be resolved';

  @override
  String get nyxCompatReasonTls => 'The secure connection failed';

  @override
  String get nyxCompatReasonRefused => 'The connection was refused or cut';

  @override
  String get nyxCompatReasonServer => 'The service answered with an error';

  @override
  String get nyxCompatReasonRegion =>
      'The service refuses this route\'s country';

  @override
  String get nyxCompatReasonRate =>
      'The service asked to slow down; could not judge';

  @override
  String get nyxCompatReasonNotCheckable =>
      'This service cannot be checked directly';

  @override
  String get nyxCompatReasonDest => 'The destination test could not run';

  @override
  String get nyxCompatReasonRoute => 'The route did not carry traffic';

  @override
  String get nyxCompatReasonSlow => 'It answered, but slowly';

  @override
  String get nyxCompatReasonPartial =>
      'Some of its destinations did not answer';

  @override
  String get nyxCompatReasonNoEngine =>
      'This build has no public-config engine';

  @override
  String get nyxCompatReasonNoRoutes =>
      'No public config to test yet; refresh the pool';

  @override
  String get nyxCompatHistory => 'Quality history';

  @override
  String get nyxCompatHistoryEmpty => 'The history fills as you test.';

  @override
  String get nyxCompatHistoryLegend =>
      'line: average latency · bars: services that answered';

  @override
  String get nyxCompat6h => '6 h';

  @override
  String get nyxCompat24h => '24 h';

  @override
  String get nyxCompat7d => '7 days';

  @override
  String get nyxCompatShare => 'Share report';

  @override
  String get nyxCompatShareHint =>
      'Only overall results and safe technical details; no config links or addresses.';

  @override
  String get nyxCompatEditServices => 'Edit services';

  @override
  String get nyxCompatAddService => 'Add a service';

  @override
  String get nyxCompatServiceName => 'Name';

  @override
  String get nyxCompatServiceUrl => 'Address (https://…)';

  @override
  String get nyxCompatServiceInvalid => 'Give a name and an https address.';

  @override
  String get nyxCompatLowData => 'Low-data mode';

  @override
  String get nyxCompatLowDataHint =>
      'Fewer destinations and routes: for weak internet and less battery.';

  @override
  String get nyxCompatAutoTest => 'Test automatically';

  @override
  String get nyxCompatAutoTestHint =>
      'Every 30 min while the app is open, and when the connection drops or slows.';

  @override
  String get nyxCompatAutoSwitch => 'Switch to a better route by itself';

  @override
  String get nyxCompatAutoSwitchHint =>
      'Off: a better route is offered and you confirm.';

  @override
  String get nyxCompatAnimations => 'Animations';

  @override
  String nyxCompatBetterRoute(String route) {
    return '$route is better for your services than the connected config.';
  }

  @override
  String get nyxCompatSwitch => 'Switch';

  @override
  String nyxCompatSwitched(String route) {
    return 'Moved to $route, the better route.';
  }

  @override
  String get nyxCompatSettings => 'Test settings';

  @override
  String get nyxCompatReportCopied => 'Report copied.';

  @override
  String get nyxIconHex => 'NX Hexagon';

  @override
  String get nyxIconNeon => 'NX Neon';

  @override
  String get nyxIconHalo => 'NX Halo';

  @override
  String get nyxIconSilver => 'NX Silver';

  @override
  String get nyxThemeLight => 'NX Light';

  @override
  String get nyxThemeLightHint =>
      'Off-white and light grey with dark text and a deep violet accent. Easy to read in daylight.';

  @override
  String get nyxThemeDark => 'NX Dark';

  @override
  String get nyxThemeDarkHint =>
      'True black and neutral cards with ice blue. Saves battery on OLED screens.';

  @override
  String get nyxThemeFireGold => 'NX Fire Gold';

  @override
  String get nyxThemeFireGoldHint =>
      'Black with fiery gold and a warm orange ember glow.';

  @override
  String get nyxThemeCustom => 'Custom';

  @override
  String get nyxThemeCustomHint =>
      'Your own: pick the color, light or dark, depth, corners and glow.';

  @override
  String get nyxCustomTheme => 'Custom theme';

  @override
  String get nyxCustomAccent => 'Accent color';

  @override
  String get nyxCustomMoreColors => 'More colors';

  @override
  String get nyxCustomDark => 'Dark';

  @override
  String get nyxCustomLight => 'Light';

  @override
  String get nyxCustomDepthDark => 'Background: soft charcoal to pure black';

  @override
  String get nyxCustomDepthLight => 'Background: soft grey to white';

  @override
  String get nyxCustomCards => 'Card opacity';

  @override
  String get nyxCustomCorners => 'Corner radius';

  @override
  String get nyxCustomGlow => 'Glow';

  @override
  String get nyxCustomReset => 'Reset custom theme';

  @override
  String nyxCustomAdjusted(String direction) {
    return 'The color was made a little $direction so icons and outlines stay readable (3:1).';
  }

  @override
  String get nyxCustomDarker => 'darker';

  @override
  String get nyxCustomLighter => 'lighter';

  @override
  String get nyxCustomPreviewTitle => 'Connected';

  @override
  String get nyxCustomPreviewBody => 'This is how text and cards look.';

  @override
  String get nyxCustomPreviewButton => 'Connect';

  @override
  String get nyxTextSize => 'Text size';

  @override
  String get nyxTextSizeHint =>
      'Bigger or smaller text across the app, on top of the phone\'s own setting.';

  @override
  String get nyxTextSizeReset => 'Default size';

  @override
  String get nyxPaletteGrid => 'Grid';

  @override
  String get nyxPaletteSpectrum => 'Spectrum';

  @override
  String get nyxPaletteSliders => 'Sliders';

  @override
  String get nyxPaletteHue => 'Hue';

  @override
  String get nyxPaletteSaturation => 'Saturation';

  @override
  String get nyxPaletteBrightness => 'Brightness';

  @override
  String get nyxPaletteUse => 'Use this color';

  @override
  String get nyxAdvSection => 'Advanced features';

  @override
  String get nyxAdvSectionHint =>
      'Optional modules, all off until you turn them on. A module that is off does nothing.';

  @override
  String get nyxAdvRemove => 'Remove';

  @override
  String get nyxAdvTest => 'Test';

  @override
  String get nyxAdvTesting => 'Testing…';

  @override
  String get nyxAdvConnect => 'Connect';

  @override
  String get nyxAdvNeedsEngine =>
      'Needs the public configs engine (Android app).';

  @override
  String get nyxAdvAndroidOnly => 'Available on Android only.';

  @override
  String get nyxAdvNoConfigs =>
      'Add your own configs in the Configs tab first.';

  @override
  String get nyxAdvKill => 'Smart Kill Switch & Network Lock';

  @override
  String get nyxAdvKillHint =>
      'Always-on guidance, auto-reconnect, trusted networks';

  @override
  String get nyxAdvKillTitle => 'Kill switch';

  @override
  String get nyxAdvKillSteps =>
      'Android blocks traffic outside a VPN only through its own setting; no app can do it alone. Open the VPN settings, tap the gear beside NyxonFX, then turn on 1) Always-on VPN and 2) Block connections without VPN (lockdown). Lockdown also blocks the internet while NyxonFX switches servers or is off.';

  @override
  String get nyxAdvKillOpen => 'Open Android\'s VPN settings';

  @override
  String get nyxAdvReconnect => 'Auto-reconnect';

  @override
  String get nyxAdvReconnectHint =>
      'When the tunnel drops by itself (not when you turn it off), connect again: after 15 s, then less often.';

  @override
  String get nyxAdvLockTitle => 'Network Lock';

  @override
  String get nyxAdvLock => 'Network Lock';

  @override
  String get nyxAdvLockHint =>
      'On a network that is not trusted, with the VPN off: warn or connect';

  @override
  String get nyxAdvLockNow => 'Current network';

  @override
  String get nyxAdvLockTrusted => 'Trusted';

  @override
  String get nyxAdvLockUntrusted => 'Not trusted';

  @override
  String get nyxAdvLockWarn => 'Warn me (notification)';

  @override
  String get nyxAdvLockConnect => 'Connect the VPN by itself';

  @override
  String get nyxAdvLockTrustMobile => 'Trust mobile data';

  @override
  String get nyxAdvLockAddWifi => 'Trust the current Wi-Fi';

  @override
  String get nyxAdvLockLocationHint =>
      'Android shows the Wi-Fi\'s name only with the location permission. It stays on this phone.';

  @override
  String get nyxAdvLockNoSsid =>
      'No Wi-Fi name: connect to Wi-Fi, allow location and turn location on.';

  @override
  String get nyxAdvLockNote =>
      'Network Lock and auto-reconnect run while NyxonFX is open or connected (Android may stop a closed app). For full protection use Always-on VPN with lockdown above.';

  @override
  String get nyxAdvLockWarnTitle => 'Untrusted network';

  @override
  String nyxAdvLockWarnBody(String network) {
    return '$network is not on your trusted list and the VPN is off.';
  }

  @override
  String get nyxAdvNetWifiHidden => 'Wi-Fi (name hidden)';

  @override
  String get nyxAdvNetMobile => 'Mobile data';

  @override
  String get nyxAdvNetNone => 'Offline';

  @override
  String get nyxAdvSpeed => 'Speed test & smart select';

  @override
  String get nyxAdvSpeedRowHint =>
      'Real download test; rank configs by latency, jitter and loss';

  @override
  String get nyxAdvSpeedTitle => 'Speed test';

  @override
  String get nyxAdvSpeedHint =>
      'Downloads up to 10 MB from Cloudflare\'s speed test through the connected public config (or the chosen one) and times it.';

  @override
  String get nyxAdvSpeedRun => 'Run speed test';

  @override
  String get nyxAdvSpeedLatency => 'Latency';

  @override
  String nyxAdvSpeedFailed(String error) {
    return 'The test did not finish: $error';
  }

  @override
  String get nyxAdvSpeedNothing => 'No public config connected or chosen';

  @override
  String get nyxAdvSpeedNote =>
      'A speed test uses data (up to 10 MB). Firefox 50GB is not measured here; use Connection Doctor. Scores: median + 2 × jitter + 15 ms per lost percent; lower is better.';

  @override
  String get nyxAdvSelectTitle => 'Smart select';

  @override
  String get nyxAdvSelectHint =>
      'Each of your configs (the 12 most promising) is tested several times; the score weighs latency, jitter and packet loss.';

  @override
  String get nyxAdvSelectRun => 'Score my configs';

  @override
  String get nyxAdvSelectConnect => 'Connect to best';

  @override
  String get nyxAdvSelectNone => 'No config answered.';

  @override
  String nyxAdvSelectDone(String name) {
    return 'Chosen: $name';
  }

  @override
  String get nyxAdvAutoSelect => 'Auto select';

  @override
  String get nyxAdvAutoSelectHint =>
      'When the app starts, the best-scoring config becomes the chosen one';

  @override
  String nyxAdvProbeLine(int median, int jitter, int loss) {
    return '$median ms · jitter $jitter ms · loss $loss%';
  }

  @override
  String get nyxAdvProbeDead => 'No answer';

  @override
  String get nyxAdvProfiles => 'One-click profiles';

  @override
  String get nyxAdvProfilesHint => 'Max privacy, High speed, Streaming, Gaming';

  @override
  String get nyxAdvProfilePrivacy => 'Max privacy';

  @override
  String get nyxAdvProfilePrivacyHint =>
      'Quad9 encrypted DNS, everything through the tunnel (Iranian sites too), whole device, no WARP';

  @override
  String get nyxAdvProfileSpeed => 'High speed';

  @override
  String get nyxAdvProfileSpeedHint =>
      'Cloudflare DNS, Iranian sites direct, WARP fallback, switch away from configs over 200 ms';

  @override
  String get nyxAdvProfileStreaming => 'Streaming';

  @override
  String get nyxAdvProfileStreamingHint =>
      'Steady over fast: a config is kept through short slow spells (up to 600 ms) so videos do not stall';

  @override
  String get nyxAdvProfileGaming => 'Gaming';

  @override
  String get nyxAdvProfileGamingHint =>
      'Low delay first: configs over 150 ms are left quickly; Iranian sites direct';

  @override
  String get nyxAdvProfileActive => 'Active';

  @override
  String get nyxAdvProfileChanged => 'Changed since';

  @override
  String nyxAdvProfileApplied(String name) {
    return '$name applied';
  }

  @override
  String get nyxAdvProfileNote =>
      'A profile only sets settings that already exist (DNS, TLS fragmentation, WARP, Iranian sites direct, connection type, the public engine\'s switching). You can change any of them afterwards; the profile then shows as changed. The Firefox engine applies them at its next connect.';

  @override
  String get nyxAdvSplit => 'Smart split tunneling';

  @override
  String get nyxAdvSplitHint =>
      'Gaming and Streaming presets, app groups, search';

  @override
  String get nyxAdvSplitPresets => 'Presets';

  @override
  String get nyxAdvSplitGaming => 'Gaming mode';

  @override
  String get nyxAdvSplitStreaming => 'Streaming mode';

  @override
  String get nyxAdvSplitPresetHint =>
      'A preset adds its apps (games; or video and music apps) to the list and makes them the only ones that use the VPN. Others go direct.';

  @override
  String nyxAdvSplitPresetDone(int count) {
    return '$count apps use the VPN now';
  }

  @override
  String get nyxAdvSplitModeBypass =>
      'All apps use the VPN except the checked ones';

  @override
  String get nyxAdvSplitModeOnly => 'Only the checked apps use the VPN';

  @override
  String get nyxAdvSplitPublic => 'Apply to public configs too';

  @override
  String get nyxAdvSplitPublicHint =>
      'The same per-app list for the public configs\' VPN, from the next connect';

  @override
  String get nyxAdvSplitSearch => 'Search apps';

  @override
  String get nyxAdvSplitListOnly => 'Checked apps use the VPN:';

  @override
  String get nyxAdvSplitListBypass => 'Checked apps go direct:';

  @override
  String get nyxAdvGroupAll => 'All';

  @override
  String get nyxAdvGroupGames => 'Games';

  @override
  String get nyxAdvGroupVideo => 'Video';

  @override
  String get nyxAdvGroupAudio => 'Music';

  @override
  String get nyxAdvGroupSocial => 'Social';

  @override
  String get nyxAdvGroupOther => 'Other';

  @override
  String get nyxAdvStealth => 'Stealth mode';

  @override
  String get nyxAdvStealthHint =>
      'One switch for TLS fragmentation and WARP fallback; fragmentation for public configs';

  @override
  String get nyxAdvStealthFirefox => 'Firefox 50GB';

  @override
  String get nyxAdvStealthFrag =>
      'Server name (SNI) split across TCP packets on every connection';

  @override
  String get nyxAdvStealthWarp =>
      'WARP as the automatic fallback when Mozilla is blocked';

  @override
  String get nyxAdvStealthEch =>
      'Encrypted Client Hello stays automatic: used where the relay\'s name publishes a key; it cannot be forced';

  @override
  String get nyxAdvStealthPublic => 'Public configs (sing-box)';

  @override
  String get nyxAdvStealthPublicFrag =>
      'The TLS handshake is split across TCP segments and TLS records (sing-box\'s fragment options), from the next connect';

  @override
  String get nyxAdvStealthUnchanged => 'Left as they are';

  @override
  String get nyxAdvStealthUnchangedHint =>
      'Reality, Hysteria2, TUIC and WireGuard configs: they already hide their handshake or do not use TCP';

  @override
  String get nyxAdvStealthNote =>
      'Stealth can make connections a little slower. Turning it off puts back your earlier TLS fragmentation and WARP settings.';

  @override
  String get nyxAdvHop => 'Multi-Hop';

  @override
  String get nyxAdvHopRowHint => 'Chain two of your configs: entry → exit';

  @override
  String get nyxAdvHopTitle => 'Your chains';

  @override
  String get nyxAdvHopHint =>
      'Traffic goes to the entry server first, then to the exit server, then to the internet (sing-box dials the exit through the entry). The entry\'s operator does not see your destinations; the exit\'s does not see your address. Two hops are slower; automatic switching is off for a chain.';

  @override
  String get nyxAdvHopNew => 'New chain';

  @override
  String get nyxAdvHopEntry => 'Entry (first hop)';

  @override
  String get nyxAdvHopExit => 'Exit (seen by websites)';

  @override
  String get nyxAdvHopName => 'Name (optional)';

  @override
  String get nyxAdvHopNeedTwo => 'Add at least two configs first.';

  @override
  String get nyxAdvHopUdpNote =>
      'A Hysteria2 or TUIC exit needs an entry that carries UDP.';

  @override
  String get nyxAdvHopFailed => 'The chain did not start.';

  @override
  String get nyxAdvHopFirefox => 'Firefox 50GB chain';

  @override
  String get nyxAdvHopFirefoxHint =>
      'Front hop already chains: with Public config, Mozilla is reached through a public config (two operators).';

  @override
  String get nyxAdvHopNote =>
      'Chains are kept on this phone only. Multi-Hop hides who you are from each server; it does not make a public server trustworthy.';

  @override
  String get nyxAdvPrivacy => 'Privacy report';

  @override
  String get nyxAdvPrivacyHint =>
      'Your traffic and who carries it, on this phone only';

  @override
  String get nyxAdvPrivacyTraffic => 'Traffic (counted on this phone)';

  @override
  String get nyxAdvPrivacySession => 'This session';

  @override
  String get nyxAdvPrivacyPublicToday =>
      'Public configs, through the tunnel today';

  @override
  String get nyxAdvPrivacyDirectToday =>
      'Public configs, direct today (Iranian sites)';

  @override
  String get nyxAdvPrivacyPublicMonth =>
      'Public configs, through the tunnel this month';

  @override
  String get nyxAdvPrivacyFirefoxToday => 'Firefox 50GB today';

  @override
  String get nyxAdvPrivacyFirefoxWeek => 'Firefox 50GB, last 7 days';

  @override
  String get nyxAdvPrivacyWho => 'Who carries your traffic';

  @override
  String nyxAdvPrivacyNowPublic(String server) {
    return 'Now: a public config ($server), run by its unknown owner';
  }

  @override
  String get nyxAdvPrivacyNowFirefox =>
      'Now: Firefox 50GB, Mozilla\'s VPN servers';

  @override
  String get nyxAdvPrivacyNowOff => 'Now: not connected';

  @override
  String get nyxAdvPrivacyMozilla =>
      'Firefox 50GB: Mozilla runs the servers and sees your traffic leave them (sites see Mozilla\'s address).';

  @override
  String get nyxAdvPrivacyPublic =>
      'Public configs: whoever runs the server carries your traffic and can see where it goes. NyxonFX does not know them.';

  @override
  String get nyxAdvPrivacyWarp =>
      'With WARP on, some connections go through Cloudflare.';

  @override
  String get nyxAdvPrivacyApp => 'What NyxonFX itself does';

  @override
  String get nyxAdvPrivacyNoAnalytics =>
      'No analytics, no ads, no NyxonFX account, no servers of its own.';

  @override
  String get nyxAdvPrivacyLogs =>
      'Logs, settings, accounts and these numbers stay on this phone. An error report leaves only when you share it.';

  @override
  String get nyxAdvPrivacyFetches =>
      'It downloads, without any ID: its settings file and updates from GitHub, public config lists, and Mozilla\'s or Proton\'s pages when you sign in.';

  @override
  String get nyxAdvPrivacyThisReport =>
      'This report is built on this phone and sent nowhere.';

  @override
  String get nyxAdvPrivacyNote =>
      'Numbers come from the app\'s own meters (Data Saver\'s meter for public configs, the core\'s counter for Firefox 50GB) and may differ from your operator\'s bill.';
}
