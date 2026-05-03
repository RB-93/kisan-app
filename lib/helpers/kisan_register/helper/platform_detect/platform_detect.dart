import 'platform/platform_detect_stub.dart'
    if (dart.library.html) 'platform/web_platform_detect.dart'
    if (dart.library.io) 'platform/mobile_platform_detect.dart';

class PlatformDect {
  static PlatformDetect pd = PlatformDetect();

  static String getSource() {
    return pd.getSource();
  }
}
