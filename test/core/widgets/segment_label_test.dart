import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tindascan/core/widgets/segment_label.dart';

import '../../helpers/pump_app.dart';

enum _Mode { system, light, dark }

void main() {
  testWidgets('long segment labels stay on one line on a narrow phone', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(720, 1600);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    await tester.pumpApp(
      Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(32),
          child: SegmentedButton<_Mode>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(
                value: _Mode.system,
                icon: Icon(Icons.brightness_auto),
                label: SegmentLabel('Sistema'),
              ),
              ButtonSegment(
                value: _Mode.light,
                icon: Icon(Icons.light_mode),
                label: SegmentLabel('Maliwanag'),
              ),
              ButtonSegment(
                value: _Mode.dark,
                icon: Icon(Icons.dark_mode),
                label: SegmentLabel('Madilim'),
              ),
            ],
            selected: const {_Mode.light},
            onSelectionChanged: (_) {},
          ),
        ),
      ),
    );

    for (final word in ['Sistema', 'Maliwanag', 'Madilim']) {
      final paragraph = tester.renderObject<RenderParagraph>(find.text(word));
      final oneLine = TextPainter(
        text: paragraph.text,
        textDirection: TextDirection.ltr,
        textScaler: paragraph.textScaler,
      )..layout();
      addTearDown(oneLine.dispose);
      expect(
        paragraph.size.height,
        closeTo(oneLine.height, 0.01),
        reason: '"$word" wrapped onto more than one line',
      );
    }
  });
}
