// import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:kisan_lite/environments/environment.dart';

String? userFname;
String? userLastName;
String? zoomMeetingId;

const zoomAppSecret = "vfd3qx0co8INi3SAszb2euhZ7VUKyAYSV65f";
const zoomAppKey = "boVBG8nUDpNFyqHY6pJ0YenMRsXJSXKEX8oQ";

// // String generateJWT(int tokenIssueTimestamp, int tokenExpireTimestamp) {
// //   final jwt = JWT({
// //     "appKey": zoomAppKey,
// //     "iat": tokenIssueTimestamp,
// //     "exp": tokenExpireTimestamp,
// //     "tokenExp": tokenExpireTimestamp,
// //   });

// //   final token = jwt.sign(SecretKey(zoomAppSecret));

// //   return token;
// }

String get deeplinkDomain {
  return env == Environment.qa
      ? 'https://kisan.io/webinardetail?wid='
      : 'https://kisan.one/webinardetail?wid=';
}
