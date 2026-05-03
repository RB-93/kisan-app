import 'dart:io';

import 'base_platform_detect.dart';

class PlatformDetect extends BasePlatformDetect {
  @override
  String getSource() {
    if (Platform.isAndroid) {
      return 'android';
    } else {
      return 'iOS';
    }
  }
}
