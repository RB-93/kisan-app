import 'package:flutter/material.dart';

import '../constants.dart';

Color strToColor(String colorString) {
  try {
    final color = int.parse('0xFF${colorString.replaceAll('#', '')}');
    return Color(color);
  } catch (e) {
    return green;
  }
}