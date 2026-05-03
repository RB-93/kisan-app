import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

class PrefsUtil {
  static late SharedPreferences prefs;

  static Future<void> getInstance() async {
    _controller.add(PrefStatus.loading);
    prefs = await SharedPreferences.getInstance();
    _controller.add(PrefStatus.done);
  }

  static final StreamController<PrefStatus> _controller = StreamController();

  static Stream instanceStream = _controller.stream;

  static Future<void> closeStream() async {
    await _controller.close();
  }
}

enum PrefStatus {
  idle,
  loading,
  done,
}
