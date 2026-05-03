import 'package:flutter/material.dart';

import '../constants.dart';

Color colorAccordingToBg(Color bgColor) {
  if ((bgColor.r * 0.299 + bgColor.g * 0.587 + bgColor.b * 0.114) >
      186) {
    return black;
  } else {
    return white;
  }
}
