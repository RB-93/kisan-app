import 'package:flutter/material.dart';

import '../constants.dart';

class SubtitleText extends StatelessWidget {
  const SubtitleText(
    this.text, {
    super.key,
    this.color = darkGreen,
  });

  final String text;
  final Color color;

  factory SubtitleText.grey(String text) {
    return SubtitleText(
      text,
      color: Colors.grey,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        color: darkGreen,
        fontSize: 15,
      ),
    );
  }
}
