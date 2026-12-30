import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:arman_vpn/app_settings.dart';
import 'package:arman_vpn/l10n/app_localizations.dart';
import 'package:arman_vpn/nyx/verify_puzzle/verify_globe.dart';
import 'package:arman_vpn/nyx/verify_puzzle/verify_puzzle.dart';
import 'package:arman_vpn/nyx/verify_puzzle/verify_puzzle_sheet.dart';

/// A page with a button that opens the puzzle and keeps its answer.
class _Host extends StatefulWidget {
  const _Host({required this.puzzle, this.locale = 'en'});

  final VerifyPuzzle puzzle;
  final String locale;

  @override
  State<_Host> createState() => _HostState();
}

class _HostState extends State<_Host> {
  bool? result;

  @override
  Widget build(BuildContext context) => MaterialApp(
    locale: Locale(widget.locale),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Builder(
      builder: (context) => Scaffold(
        body: Center(
          child: TextButton(
            onPressed: () async {
              final ok = await showVerifyPuzzle(
                context,
                widget.puzzle,
                line: 'Germany · VLESS-Reality · 34 ms',
              );
              setState(() => result = ok);
            },
            child: Text('connect ${result ?? ''}'),
          ),
        ),
      ),
    ),
  );
}

Finder _tile(VerifyPuzzle p, String letter) => find.byKey(
  ValueKey('verify-tile-${p.tiles.indexOf(letter)}-$letter-${p.misses}'),
);

Future<void> _dragTo(WidgetTester tester, Finder tile) async {
  final g = await tester.startGesture(tester.getCenter(tile));
  await tester.pump(const Duration(milliseconds: 50));
  await g.moveTo(tester.getCenter(find.byKey(const ValueKey('verify-slot'))));
  await tester.pump(const Duration(milliseconds: 50));
  await g.up();
  await tester.pump();
}

Future<void> _frames(WidgetTester tester, int ms) async {
  for (var t = 0; t < ms; t += 50) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  group('the word', () {
    test('a Persian name reads right to left, letter by letter', () {
      final w = VerifyWord.of('آلمان', 'Germany');
      expect(w.script, VerifyScript.persian);
      expect(w.rtl, isTrue);
      expect(w.letters, ['آ', 'ل', 'م', 'ا', 'ن']);
    });

    test('an English name is in capitals', () {
      final w = VerifyWord.of('Germany', 'Germany');
      expect(w.text, 'GERMANY');
      expect(w.rtl, isFalse);
    });

    test('a script without decoys or a long name falls back', () {
      // Chinese: the English name.
      expect(VerifyWord.of('德国', 'Germany').text, 'GERMANY');
      // Too long either way: the app's name.
      expect(
        VerifyWord.of('Bonaire, Sint Eustatius and Saba', null),
        VerifyWord.app,
      );
      expect(VerifyWord.of(null, null).text, 'NYXONFX');
    });
  });

  group('the puzzle', () {
    test('deals the missing letter and two decoys, all different', () {
      for (var seed = 0; seed < 50; seed++) {
        final p = VerifyPuzzle(
          VerifyWord.of('Germany', null),
          random: math.Random(seed),
        );
        expect(p.tiles, hasLength(3));
        expect(p.tiles.toSet(), hasLength(3));
        expect(p.tiles, contains(p.answer));
        expect(p.answer, 'GERMANY'[p.missing]);
      }
    });

    test('a wrong letter deals a new puzzle; the right one solves it', () {
      final p = VerifyPuzzle(VerifyWord.app, random: math.Random(1));
      final before = p.missing;
      final wrong = p.tiles.firstWhere((t) => t != p.answer);
      expect(p.drop(wrong), isFalse);
      expect(p.solved, isFalse);
      expect(p.misses, 1);
      expect(p.missing, isNot(before));
      expect(p.drop(p.answer), isTrue);
      expect(p.solved, isTrue);
    });

    test('a Persian puzzle takes Persian decoys, none like the answer', () {
      for (var seed = 0; seed < 50; seed++) {
        final p = VerifyPuzzle(
          VerifyWord.of('آلمان', null),
          random: math.Random(seed),
        );
        final decoys = p.tiles.where((t) => t != p.answer);
        for (final d in decoys) {
          expect(RegExp(r'^[\u0600-\u06FF]$').hasMatch(d), isTrue);
          if (p.answer == 'آ') expect(d, isNot('ا'));
          if (p.answer == 'ا') expect(d, isNot('آ'));
        }
      }
    });
  });

  test('the globe has land where the continents are', () {
    expect(verifyGlobeLand(51, 10), isTrue); // Germany
    expect(verifyGlobeLand(0, 20), isTrue); // Congo
    expect(verifyGlobeLand(35, 52), isTrue); // Iran
    expect(verifyGlobeLand(0, -30), isFalse); // Atlantic
    expect(verifyGlobeLand(0, -150), isFalse); // Pacific
  });

  group('the card', () {
    testWidgets('the right piece snaps in and the connect goes ahead', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(412, 915);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final puzzle = VerifyPuzzle(VerifyWord.app, random: math.Random(4));
      await tester.pumpWidget(_Host(puzzle: puzzle));
      await tester.tap(find.text('connect '));
      await _frames(tester, 400);
      expect(find.text('Verify to connect'), findsOneWidget);
      expect(find.text('Germany · VLESS-Reality · 34 ms'), findsOneWidget);

      await _dragTo(tester, _tile(puzzle, puzzle.answer));
      expect(puzzle.solved, isTrue);
      expect(find.text('Verified. Connecting…'), findsOneWidget);
      await _frames(tester, 1200);
      expect(find.text('Verify to connect'), findsNothing);
      expect(find.text('connect true'), findsOneWidget);
    });

    testWidgets('a wrong piece shakes, deals again and keeps the card', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(412, 915);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final puzzle = VerifyPuzzle(
        VerifyWord.of('آلمان', 'Germany'),
        random: math.Random(2),
      );
      await tester.pumpWidget(_Host(puzzle: puzzle, locale: 'fa'));
      await tester.tap(find.textContaining('connect'));
      await _frames(tester, 400);
      expect(find.text('تایید برای اتصال'), findsOneWidget);

      final wrong = puzzle.tiles.firstWhere((t) => t != puzzle.answer);
      await _dragTo(tester, _tile(puzzle, wrong));
      expect(puzzle.solved, isFalse);
      expect(puzzle.misses, 1);
      expect(find.text('این قطعه نبود. یک پازل تازه'), findsOneWidget);
      await _frames(tester, 1200);
      // Still open, with the new tiles.
      expect(find.text('تایید برای اتصال'), findsOneWidget);
      expect(_tile(puzzle, puzzle.answer), findsOneWidget);

      // Closing it cancels the connect.
      await tester.tap(find.byKey(const ValueKey('verify-close')));
      await _frames(tester, 400);
      expect(find.text('تایید برای اتصال'), findsNothing);
      expect(find.text('connect false'), findsOneWidget);
    });

    testWidgets('a tap outside the card cancels', (tester) async {
      tester.view.physicalSize = const Size(412, 915);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final puzzle = VerifyPuzzle(VerifyWord.app, random: math.Random(9));
      await tester.pumpWidget(_Host(puzzle: puzzle));
      await tester.tap(find.text('connect '));
      await _frames(tester, 400);
      await tester.tapAt(const Offset(10, 10));
      await _frames(tester, 400);
      expect(find.text('Verify to connect'), findsNothing);
      expect(find.text('connect false'), findsOneWidget);
    });

    testWidgets('with the setting off, nothing is asked', (tester) async {
      late BuildContext ctx;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (c) {
              ctx = c;
              return const SizedBox();
            },
          ),
        ),
      );
      expect(await verifyBeforeConnect(ctx, enabled: false), isTrue);
      await tester.pump();
      expect(find.text('Verify to connect'), findsNothing);
    });
  });

  group('the setting', () {
    late Directory dir;
    setUp(() => dir = Directory.systemTemp.createTempSync('verify_puzzle_'));
    tearDown(() => dir.deleteSync(recursive: true));

    test('is on by default and saved when turned off', () async {
      final s = await AppSettings.load(dir.path);
      expect(s.verifyBeforeConnect, isTrue);
      expect(AppSettings.current, same(s));
      s.update(verifyBeforeConnect: false);
      await Future<void>.delayed(const Duration(milliseconds: 200));
      final again = await AppSettings.load(dir.path);
      expect(again.verifyBeforeConnect, isFalse);
      AppSettings.current = null;
    });
  });
}
