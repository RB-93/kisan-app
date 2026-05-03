import 'dart:async';

import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:kisan_lite/helpers/prefs_util.dart';

class LoginState extends ChangeNotifier {
  bool? isLoggedIn;

  String? token;

  bool logoutClicked = false;

  void clickLogout() {
    logoutstream.add(true);
    logoutstream.add(false);
  }

  bool checkLoginStatus() {
    final tokenResult = PrefsUtil.prefs.getString('token');

    if (tokenResult != null) {
      token = tokenResult;
      final isExpired = tokenExpired(token!);

      if (isExpired) {
        PrefsUtil.prefs.clear();
        isLoggedIn = false;
        return false;
      }

      isLoggedIn = true;

      return true;
    } else {
      isLoggedIn = false;
      return false;
    }
  }

  Future<void> login(String token) async {
    await PrefsUtil.prefs.setString('token', token);

    this.token = token;

    isLoggedIn = true;

    notifyListeners();
  }

  Future<void> logout() async {
    await PrefsUtil.prefs.clear();

    isLoggedIn = false;

    notifyListeners();
  }

  StreamController<bool> logoutstream = StreamController.broadcast();

  bool tokenExpired(String token) {
    final expDate = JwtDecoder.getExpirationDate(token);

    if (expDate.isBefore(DateTime.now().toUtc())) {
      return true;
    }

    return false;
  }
}
