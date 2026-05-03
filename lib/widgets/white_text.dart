import 'package:flutter/material.dart';

class WText extends StatelessWidget {
  const WText(
    this.data, {
    super.key,
    this.fontSize = 18,
    this.fontWeight = FontWeight.w600,
  });

  final String data;
  final double fontSize;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    return Text(
      data,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Colors.white,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
    );
  }
}
