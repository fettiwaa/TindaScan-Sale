import 'package:flutter/material.dart';

/// Label for a [ButtonSegment] that shrinks to fit instead of wrapping
/// mid-word when the segment is narrow (long Filipino words, small phones).
class SegmentLabel extends StatelessWidget {
  const SegmentLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    child: Text(text, maxLines: 1, softWrap: false),
  );
}
