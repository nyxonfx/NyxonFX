// Renders the launch splash's frames to PNG files, for a look at it off
// the phone: flutter test tool/nyx/splash_preview_test.dart
// --dart-define=OUT=<dir> [--dart-define=FULL=true]
// Frames every 50 ms (f_000.png ...) at 412 x 915, 2x.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:arman_vpn/nyx/action_splash.dart';

const out = String.fromEnvironment('OUT', defaultValue: 'build/splash_frames');
const full = bool.fromEnvironment('FULL');

void main() {
  testWidgets('splash preview frames', (tester) async {
    tester.view.physicalSize = const Size(824, 1830);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final key = GlobalKey();
    var done = false;
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData.fromView(tester.view),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: RepaintBoundary(
            key: key,
            child: ColoredBox(
              color: const Color(0xFF000000),
              child: NyxActionSplash(
                fullEffects: full,
                onDone: () => done = true,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(seconds: 1)),
    );
    await tester.pump();
    Directory(out).createSync(recursive: true);
    for (var i = 0; !done && i < 80; i++) {
      await tester.pump(
        i == 0 ? Duration.zero : const Duration(milliseconds: 50),
      );
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      await tester.runAsync(() async {
        final image = await boundary.toImage(pixelRatio: 2);
        final png = await image.toByteData(format: ui.ImageByteFormat.png);
        image.dispose();
        File('$out/f_${i.toString().padLeft(3, '0')}.png')
            .writeAsBytesSync(png!.buffer.asUint8List());
      });
    }
  });
}
