import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../constants.dart';

void snak(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(text)),
  );
}

void toast({String? msg, Color bgColor = green}) async {
  await Fluttertoast.showToast(
    msg: msg ?? '',
    backgroundColor: bgColor,
  );
}
