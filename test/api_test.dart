import 'package:flutter_test/flutter_test.dart';
import 'package:kisan_lite/apis/apis.dart';
import 'package:kisan_lite/routers/router.dart';

void main() {
  final api = ApiService();

  loginInfo.isLoggedIn = true;
  loginInfo.token =
      'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoyODYxNCwiZW1haWwiOiJtYW50aGFuQGtpc2FuLm5ldCIsInVzZXJuYW1lIjoibWFudGhhbmtoYW5kYWxlMTYzNzIwOTczODI1MCIsImV4cCI6MTY2NzIxODkzMywib3JpZ19pYXQiOjE2NTE2NjY5MzMsInNlc3Npb25faWQiOiJlMjBiNzNkMS0yZTQ4LTRhZTAtOGYxMS03NGU1YjNkZDE3MDIifQ.2Wzj81aEQeSozH1zomWt5kVaonDsBHV3UjDVseJDwH8';

  test('Pavillion List working', () async {
    try {
      await api.getPavilions('en');

      expect(true, true);
    } catch (_) {
      expect(true, false);
    }
  });
}
