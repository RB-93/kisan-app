import 'package:flutter/material.dart';
import 'package:kisan_lite/model/top_adds.dart';

import '../apis/apis.dart';

class AdsProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  List<Records> ads = [];

  List<Records> middleAdds = [];

  Future<List<Records>> getTopAdds() async {
    final response = await _api.getTopAds();

    ads.clear();

    for (final ad in response) {
      final record = Records.fromJson(ad);

      ads.add(record);
    }
    return ads;
  }

  Future<List<Records>> getMiddleAds() async {
    final response = await _api.getHomeAds();

    middleAdds.clear();

    for (final ad in response) {
      final record = Records.fromJson(ad);

      middleAdds.add(record);
    }
    return middleAdds;
  }

  AddSequence get addSequence {
    if (middleAdds.isEmpty) {
      return AddSequence(
        top: null,
        middle: null,
        bottom: null,
      );
    }

    if (middleAdds.length == 1) {
      return AddSequence(
        top: middleAdds[0],
        middle: null,
        bottom: null,
      );
    }

    if (middleAdds.length == 2) {
      return AddSequence(
        top: middleAdds[1],
        middle: middleAdds[0],
        bottom: null,
      );
    }

    return AddSequence(
      top: middleAdds[2],
      middle: middleAdds[1],
      bottom: middleAdds[0],
    );
  }
}

class AddSequence {
  AddSequence({
    required this.top,
    required this.middle,
    required this.bottom,
  });

  Records? top;
  Records? middle;
  Records? bottom;
}
