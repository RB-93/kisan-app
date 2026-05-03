import 'package:flutter/material.dart';
// import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

Future push(BuildContext context, Widget screen) async {
  // return await pushScreen(
  //   context,
  //   screen: screen,
  //   withNavBar: false,
  // );
  return await Navigator.push(
      context, MaterialPageRoute(builder: (_) => screen));
}

void pop(BuildContext context, [Object? result]) async {
  Navigator.pop(context, result);
}

void popAll(BuildContext context) {
  Navigator.of(context).popUntil((route) => route.isFirst);
}

Future replace(BuildContext context, Widget screen) async {
  return await Navigator.pushReplacement(
      context, MaterialPageRoute(builder: (_) => screen));
}
