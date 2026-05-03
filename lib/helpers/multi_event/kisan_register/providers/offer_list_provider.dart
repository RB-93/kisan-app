import 'package:flutter/material.dart';

import '../api/registration_api.dart';
import '../model/offer_list_response/offer.dart';
import '../model/offer_list_response/offer_list_data.dart';

class OfferListProvider extends ChangeNotifier {
  static late RegistrationApis _api;

  static OfferListData? offerListData;

  List<Offer> offersList = [];

  Map<String, dynamic>? optInResponse;

  Offer? currentOfferData;

  int offerListCount = 0;

  bool proceedToGetOffer = false;

  Future getOfferList() async {
    _api = RegistrationApis();

    offerListData = await _api.getOfferList();

    if (offerListData != null) {
      offersList = offerList;
    }

    notifyListeners();
  }

  List<Offer> get offerList {
    if (offerListData != null) {
      offerListCount = offerListData!.data!.offers!.length;
      return offerListData!.data!.offers!;
    }
    return [];
  }

  Future<Map<String, dynamic>> optInOffer(String? offerId) async {
    _api = RegistrationApis();

    optInResponse = await _api.optInOffer(offerId!);
    return optInResponse!;
  }

  Future checkOfferOptedIn({String? currentOfferId}) async {
    OfferListData? offerListData;

    offerListData = await _api.getOfferList();

    if (offerListData!.data != null) {
      for (var offer in offerListData.data!.offers!) {
        if (offer.id == currentOfferId) {
          currentOfferData = offer;
          break;
        }
      }
    }
  }

  void update(bool shouldProceed) {
    proceedToGetOffer = shouldProceed;
    notifyListeners();
  }
}
