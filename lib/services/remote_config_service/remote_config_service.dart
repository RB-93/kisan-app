import 'dart:convert';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

class RemoteCofigService {
  static late FirebaseRemoteConfig _config;

  static Future<void> getInstance() async {
    _config = FirebaseRemoteConfig.instance;

    await _config.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(minutes: 1, seconds: 0),
        minimumFetchInterval:
            kDebugMode ? const Duration(seconds: 5) : const Duration(hours: 6),
      ),
    );

    // const defaultValues = {
    //   'my_tickets': {
    //     "show": false,
    //     "event_code": "KISANDEC22",
    //   }
    // };

    // await _config.setDefaults(defaultValues);

    try {
      await _config.fetchAndActivate();
    } catch (e) {
      if (kDebugMode) {
        print('Fetch failed');
      }
    }
  }

  static dynamic getMap(String key) {
    final valStr = _config.getValue(key).asString();

    return json.decode(valStr);
  }

  static Future<void> fetch() async {
    try {
      await _config.fetchAndActivate();
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
