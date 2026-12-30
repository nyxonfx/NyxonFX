import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:arman_vpn/l10n/app_localizations.dart';
import 'package:arman_vpn/nyx/email_request.dart';
import 'package:arman_vpn/nyx/email_request_ui.dart';
import 'package:arman_vpn/nyx/remote_config.dart';
import 'package:arman_vpn/ui/app.dart';

const _relay = 'https://relay.example.workers.dev/request';

void main() {
  group('validation', () {
    test('Telegram usernames: 5–32, letter first, @ optional', () {
      for (final ok in [
        '@nyxonfx',
        'nyxonfx',
        'abcde',
        'a_b_c1',
        '@${'a' * 32}',
      ]) {
        expect(telegramProblem(ok), isNull, reason: ok);
      }
      for (final bad in [
        '@abcd',
        '1abcde',
        'abcde_',
        'ab cde',
        'ab-cde',
        'a' * 33,
        'ab__cd',
        '@@abcde',
      ]) {
        expect(telegramProblem(bad), FieldProblem.invalid, reason: bad);
      }
      expect(telegramProblem(''), isNull);
    });

    test('Rubika IDs and emails', () {
      expect(rubikaProblem('@ali.reza_1'), isNull);
      expect(rubikaProblem('ab'), FieldProblem.invalid);
      expect(rubikaProblem('9abc'), FieldProblem.invalid);
      expect(emailProblem(''), FieldProblem.required);
      expect(emailProblem('name@gmail.com'), isNull);
      expect(emailProblem(' a.b+c@mail.example.ir '), isNull);
      for (final bad in [
        'name@',
        'name@gmail',
        '@gmail.com',
        'a b@c.com',
        'name@gmail.c',
      ]) {
        expect(emailProblem(bad), FieldProblem.invalid, reason: bad);
      }
    });

    test('Telegram or Rubika is required, and every field must be valid', () {
      expect(
        emailRequestFormValid(telegram: '', rubika: '', email: 'a@b.co'),
        isFalse,
      );
      expect(
        emailRequestFormValid(
          telegram: '@nyxonfx',
          rubika: '',
          email: 'a@b.co',
        ),
        isTrue,
      );
      expect(
        emailRequestFormValid(telegram: '', rubika: 'rubi1', email: 'a@b.co'),
        isTrue,
      );
      expect(
        emailRequestFormValid(
          telegram: '@abc',
          rubika: 'rubi1',
          email: 'a@b.co',
        ),
        isFalse,
      );
      expect(
        emailRequestFormValid(telegram: '@nyxonfx', rubika: '', email: 'bad'),
        isFalse,
      );
    });
  });

  group('puzzle', () {
    test('three distinct tiles, one O, decoys from A–Z without O', () {
      for (var seed = 0; seed < 200; seed++) {
        final p = LetterPuzzle(random: math.Random(seed));
        expect(p.tiles, hasLength(3));
        expect(p.tiles.where((t) => t == 'O'), hasLength(1));
        expect(p.tiles.toSet(), hasLength(3));
        for (final t in p.tiles) {
          expect(RegExp(r'^[A-Z]$').hasMatch(t), isTrue);
          if (t != 'O') expect('OQD'.contains(t), isFalse);
        }
      }
    });

    test('a wrong tile reshuffles, the O solves', () {
      final p = LetterPuzzle(random: math.Random(7));
      final decoy = p.tiles.firstWhere((t) => t != 'O');
      expect(p.drop(decoy), isFalse);
      expect(p.solved, isFalse);
      expect(p.misses, 1);
      expect(p.tiles, contains('O'));
      expect(p.drop('O'), isTrue);
      expect(p.solved, isTrue);
      p.reset();
      expect(p.solved, isFalse);
    });
  });

  group('request', () {
    test('the form becomes the relay\'s JSON', () {
      final r = EmailRequest.fromForm(
        service: EmailRequestService.proton,
        telegram: 'nyxonfx',
        rubika: '',
        email: ' me@gmail.com ',
        locale: 'fa',
        random: math.Random(1),
        now: DateTime.utc(2026, 12, 30),
      );
      final j = r.toJson();
      expect(
        j.keys,
        containsAll([
          'service',
          'telegram',
          'rubika',
          'email',
          'appVersion',
          'locale',
          'nonce',
          'ts',
        ]),
      );
      expect(j['service'], 'proton');
      expect(j['telegram'], '@nyxonfx');
      expect(j['rubika'], '');
      expect(j['email'], 'me@gmail.com');
      expect(
        j['ts'],
        DateTime.utc(2026, 12, 30).millisecondsSinceEpoch ~/ 1000,
      );
      expect((j['nonce']! as String).length, 32);
      expect(r.toText(), contains('Telegram: @nyxonfx'));
      expect(r.toText(), isNot(contains('Rubika')));
    });

    test('the relay\'s answers', () {
      expect(
        readRelayAnswer(200, '{"ok":true,"requestId":"R-1"}'),
        isA<EmailRequestSent>(),
      );
      final rate = readRelayAnswer(
        429,
        '{"ok":false,"error":"rate"}',
        retry: '600',
      );
      expect(rate, isA<EmailRequestFailed>());
      expect(
        (rate as EmailRequestFailed).reason,
        EmailRequestFailure.rateLimited,
      );
      expect(rate.retryAfter, const Duration(minutes: 10));
      expect(
        (readRelayAnswer(
          400,
          '{"ok":false,"error":"email"}',
        ) as EmailRequestFailed).reason,
        EmailRequestFailure.rejected,
      );
      expect(
        (readRelayAnswer(502, 'Bad gateway') as EmailRequestFailed).reason,
        EmailRequestFailure.network,
      );
      expect(
        (readRelayAnswer(200, '{"ok":true}') as EmailRequestFailed).reason,
        EmailRequestFailure.network,
      );
    });

    test('the placeholder relay is not used', () async {
      expect(emailRequestUrlUsable(emailRequestDefaultUrl), isFalse);
      expect(emailRequestUrlUsable('http://relay.example/request'), isFalse);
      expect(emailRequestUrlUsable(_relay), isTrue);
      final r = await EmailRequestClient.send(
        EmailRequest.fromForm(
          service: EmailRequestService.firefox,
          telegram: 'nyxonfx',
          rubika: '',
          email: 'a@b.co',
          locale: 'en',
        ),
        url: emailRequestDefaultUrl,
      );
      expect(
        (r as EmailRequestFailed).reason,
        EmailRequestFailure.notConfigured,
      );
    });

    test('a failed post is reported as a network failure', () async {
      EmailRequestClient.post = (url, body, proxy) async =>
          throw Exception('offline');
      final r = await EmailRequestClient.send(
        EmailRequest.fromForm(
          service: EmailRequestService.firefox,
          telegram: 'nyxonfx',
          rubika: '',
          email: 'a@b.co',
          locale: 'en',
        ),
        url: _relay,
      );
      expect((r as EmailRequestFailed).reason, EmailRequestFailure.network);
    });
  });

  testWidgets('the card opens the intro, Continue opens the form', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('fa'),
        localizationsDelegates: VpnApp.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(
          body: Center(
            child: EmailRequestCard(service: EmailRequestService.proton),
          ),
        ),
      ),
    );
    final l = AppLocalizations.of(
      tester.element(find.byType(EmailRequestCard)),
    );
    expect(find.text('ساخت ایمیل خودکار'), findsOneWidget);
    await tester.tap(find.byType(EmailRequestCard));
    await tester.pumpAndSettle();
    expect(find.textContaining('سلام کاربر محترم'), findsOneWidget);
    await tester.tap(find.text(l.nyxEmailContinue));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('NYXONFX'), findsOneWidget);
    expect(find.text('فرم درخواست ساخت ایمیل'), findsOneWidget);
    expect(find.text(l.nyxEmailForProton), findsOneWidget);
  });

  testWidgets('Send waits for a valid form and the solved puzzle', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(900, 2200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    String? sent;
    EmailRequestClient.post = (url, body, proxy) async {
      sent = body;
      return (200, '{"ok":true,"requestId":"NX-7Q2"}', null);
    };
    final puzzle = LetterPuzzle(random: math.Random(3));
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: VpnApp.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: EmailRequestPage(
            service: EmailRequestService.firefox,
            puzzle: puzzle,
          ),
        ),
      ),
    );
    final l = AppLocalizations.of(
      tester.element(find.byType(EmailRequestPage)),
    );
    ButtonStyleButton send() => tester.widget<ButtonStyleButton>(
      find.byKey(const ValueKey('email-request-send')),
    );
    expect(send().onPressed, isNull);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'nyxonfx');
    await tester.enterText(fields.at(2), 'me@gmail.com');
    await tester.pump();
    // The form is valid, the puzzle is not solved yet.
    expect(send().onPressed, isNull);

    // A wrong tile first: it shakes and the tiles are dealt again.
    Future<void> dragTile(String letter) async {
      final tile = find.text(letter).last;
      await tester.ensureVisible(tile);
      await tester.pump(const Duration(milliseconds: 50));
      final slot = find.byKey(const ValueKey('puzzle-slot'));
      final g = await tester.startGesture(tester.getCenter(tile));
      await g.moveBy(const Offset(0, -20));
      await tester.pump();
      await g.moveTo(tester.getCenter(slot));
      await tester.pump();
      await g.up();
      await tester.pump(const Duration(milliseconds: 600));
    }

    final decoy = puzzle.tiles.firstWhere(
      (t) => t != 'O' && t != 'N' && t != 'Y' && t != 'X' && t != 'F',
      orElse: () => '',
    );
    if (decoy.isNotEmpty) {
      await dragTile(decoy);
      expect(puzzle.solved, isFalse);
      expect(puzzle.misses, 1);
      expect(find.text(l.nyxPuzzleWrong), findsOneWidget);
    }
    await dragTile('O');
    expect(puzzle.solved, isTrue);
    expect(send().onPressed, isNotNull);

    await tester.ensureVisible(
      find.byKey(const ValueKey('email-request-send')),
    );
    await tester.tap(find.byKey(const ValueKey('email-request-send')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    // In tests the relay URL is the placeholder unless one is given: the
    // client is called with the remote one, so check what happened.
    if (emailRequestUrlUsable(RemoteConfig.instance.emailRequestUrl)) {
      expect(sent, contains('"telegram":"@nyxonfx"'));
      expect(find.text(l.nyxEmailRequestId('NX-7Q2')), findsOneWidget);
    } else {
      expect(find.text(l.nyxEmailFailNotConfigured), findsOneWidget);
      expect(find.text(l.nyxEmailViaTelegram), findsOneWidget);
    }
  });
}
