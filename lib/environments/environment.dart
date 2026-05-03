//Dev

import 'dart:io';

import 'package:flutter/foundation.dart';

// const env = Environment.dev;
// const apiUrl = "https://id.kisanlab.com";
// const clientId = "8a8379c4-dcd8-4ede-87ee-62e485a19f04";
// const clientSecret = "02dbd960-a02d-4f74-b3da-ad332642b2fc";
// const razorpayID = "rzp_test_FbmkEFJfTj8RJu";
// const eventId = 1930;

// QA Server
const env = Environment.qa;
const apiUrl = "https://www.id.kisan.co.in";
const clientId = "8a8379c4-dcd8-4ede-87ee-62e485a19f04";
const clientSecret = "02dbd960-a02d-4f74-b3da-ad332642b2fc";
const razorpayID = "rzp_test_FbmkEFJfTj8RJu";
const eventId = 1930;

// Prod Server
// const env = Environment.prod;
// const apiUrl = "https://id.kisan.in";
// const clientId = "1c714eee-0db2-431a-a941-9b27b2c4d64b";
// const clientSecret = "e3548589-d084-43bc-ab52-62fcf87e23da";
// const razorpayID = "rzp_live_NhfhA6qOBsrtBG";
// const eventId = 1019;

String get source {
  if (Platform.isAndroid) {
    return 'android';
  } else if (Platform.isIOS) {
    return 'iOS';
  } else {
    return 'other';
  }
}

String get googleClientId {
  switch (env) {
    case Environment.dev:
      {
        if (defaultTargetPlatform == TargetPlatform.android) {
          return '379951119240-tkmkpj996t81g2kqn9qbvdblbht3c8n9.apps.googleusercontent.com';
        } else if (defaultTargetPlatform == TargetPlatform.iOS) {
          return '379951119240-tfc83n5f9i3umm8qg4p292ggkcab6n34.apps.googleusercontent.com';
        } else {
          throw 'Platform not supported';
        }
      }

    case Environment.qa:
      {
        if (defaultTargetPlatform == TargetPlatform.android) {
          return '799381838308-a3u082djeh350q0fqh3iet78sf3al4nr.apps.googleusercontent.com';
        } else if (defaultTargetPlatform == TargetPlatform.iOS) {
          return '799381838308-tqc4aig973hdu2f2ut45m1kgp0viksqo.apps.googleusercontent.com';
        } else {
          throw 'Platform not supported';
        }
      }

    case Environment.prod:
      if (defaultTargetPlatform == TargetPlatform.android) {
        return '143325684355-sjmtmsj8rpj73q1pon9qnf3gcmcu2dft.apps.googleusercontent.com';
      } else if (defaultTargetPlatform == TargetPlatform.iOS) {
        return '143325684355-mpvgb553nsfta56u5vvpho3ur8bh1td8.apps.googleusercontent.com';
      } else {
        throw 'Platform not supported';
      }
  }
}

String get minimumAppVersion {
  switch (env) {
    case Environment.dev:
      {
        if (Platform.isAndroid) {
          return '1.0.0-dev';
        } else if (Platform.isIOS) {
          return '1.0.0-dev';
        }
        throw UnsupportedError('Platform not supported');
      }
    case Environment.qa:
      {
        if (Platform.isAndroid) {
          return '0.10.10';
        } else if (Platform.isIOS) {
          return '0.10.10';
        }
        throw UnsupportedError('Platform not supported');
      }
    case Environment.prod:
      {
        if (Platform.isAndroid) {
          return '11.5.1';
        } else if (Platform.isIOS) {
          return '5.2.0';
        }
        throw UnsupportedError('Platform not supported');
      }
  }
}

enum Environment {
  dev,
  qa,
  prod,
}
