import 'package:package_info_plus/package_info_plus.dart';

class AppInfo {
  static late PackageInfo _packageInfo;

  static late String appName;
  static late String packageName;
  static late String version;
  static late String buildNumber;

  static Future<void> getInfo() async {
    _packageInfo = await PackageInfo.fromPlatform();
    appName = _packageInfo.appName;
    packageName = _packageInfo.packageName;
    version = _packageInfo.version;
    buildNumber = _packageInfo.buildNumber;
  }
}
