import 'package:flutter/material.dart';

// Should be removed in the future
String? eventCode = 'HYD23';

const genericEventCode = 'KISAN2020';

String? languageSelected;

String? fcmToken = '';

bool couponRedirected = false;

String userAgent = '';

const green = Color(0xFF008940);
const darkGreen = Color(0XFF094409);
const faintGreen = Color(0xFFEBF2E9);
const lightGreen = Color(0xFF04A44E);
const paleGreen = Color(0xFFDDFFBC);
const faintGreen2 = Color(0xFFEBFFF5);
const white = Colors.white;
const black = Colors.black;
const red = Colors.red;
const coralReefRed = Color(0xFFFC7E67);

const yellow = Color(0XFFFFE44E);
const faintYellow = Color(0xFFFFEE6C);
const grey = Colors.grey;

const singleEntry = green;
const singleEntryLight = Color(0xfffafffc);
const multiEntry = Color(0xff835000);
const multiLight = Color(0xfffff9f0);

const textColor = Color(0xFF868686);

//  final lightColor =
//         name.contains('Single') ? Color(0xfff8fefb) : Color(0xfffff9f0);

const MaterialColor greenSwatch = MaterialColor(
  0xFF008940,
  <int, Color>{
    50: Color(0xFF80c4a0),
    100: Color(0xFF66b88c),
    200: Color(0xFF4dac79),
    300: Color(0xFF33a166),
    400: Color(0xFF1a9553),
    500: green, //
    600: Color(0xFF007b3a),
    700: Color(0xFF006e33),
    800: Color(0xFF00602d),
    900: Color(0xFF005226),
  },
);

const defaultPadding = 20.0;
const defaultBorderRadius = 15.0;
