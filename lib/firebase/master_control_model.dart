import 'dart:async';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import '../helpers/logger.dart';
import 'firebase_utils.dart';

class MasterControlModel extends ChangeNotifier {
  static String refName = "master-control";

  String? eventCode;
  bool? showTicketTileOnHomeScreen;
  bool? showPendingInvites;
  bool? appDrawerTicketPage;
  bool? stateIndex;
  bool? cityIndex;
  bool? showExhibitionCatlogOnHomeScreen;
  bool? showMeetingRequestButton;
  bool? showCatelogOnEventDetailsScreen;
  bool? showWebinarTile;
  bool? showHowToBuyBtnOnBuyTicketPage;
  String? howToBuyVideoLink;
  bool? showMeetingRequestForm;
  String? meetingRequestInterestList;
  int? adSliderAutoPlayInterval;
  String? userAgentOriginLink;
  String? autoLoginMyTicketLink;

  String getUserDatabaseRefName() {
    return "master-control";
  }

  MasterControlModel();

  late StreamTransformer userModelTransformer;

  void handlePlayerDataStreamTranform(dynamic event, EventSink<MasterControlModel?> sink) {
    logger.i("Adding handler for stream transform");
    MasterControlModel? changedUserModel;

    changedUserModel = MasterControlModel.fromSnapshotValue(
        event.snapshot.value, event.snapshot.key);

    sink.add(changedUserModel);
  }

  void initialize() async {
    logger.i("Creating the stream transformer for user model");

    userModelTransformer =
        StreamTransformer<DatabaseEvent, MasterControlModel>.fromHandlers(
            handleData: handlePlayerDataStreamTranform);
    logger.i("Adding listener");

    FirebaseDatabaseUtil()
        .getModelStream(getUserDatabaseRefName(), userModelTransformer)
        .listen((changedUserData) {
      logger.i("User data found to be changed!!");
      if (changedUserData != null) {
        setUserData(changedUserData);
        notifyListeners();
        logger.i("User Listeners notified!!");
      }
    });
  }

  void setUserData(MasterControlModel changedUserData) {
    eventCode = changedUserData.eventCode;
    showTicketTileOnHomeScreen = changedUserData.showTicketTileOnHomeScreen;
    showPendingInvites = changedUserData.showPendingInvites;
    appDrawerTicketPage = changedUserData.appDrawerTicketPage;
    stateIndex = changedUserData.stateIndex;
    cityIndex = changedUserData.cityIndex;
    showExhibitionCatlogOnHomeScreen =
        changedUserData.showExhibitionCatlogOnHomeScreen;
    showMeetingRequestButton = changedUserData.showMeetingRequestButton;
    showCatelogOnEventDetailsScreen =
        changedUserData.showCatelogOnEventDetailsScreen;
    showWebinarTile = changedUserData.showWebinarTile;
    showHowToBuyBtnOnBuyTicketPage =
        changedUserData.showHowToBuyBtnOnBuyTicketPage;
    howToBuyVideoLink = changedUserData.howToBuyVideoLink;
    showMeetingRequestForm = changedUserData.showMeetingRequestForm;
    meetingRequestInterestList = changedUserData.meetingRequestInterestList;
    adSliderAutoPlayInterval = changedUserData.adSliderAutoPlayInterval;
    userAgentOriginLink = changedUserData.userAgentOriginLink;
    autoLoginMyTicketLink = changedUserData.autoLoginMyTicketLink;
  }

  MasterControlModel.fromSnapshotValue(dynamic value, dynamic key) {
    eventCode = value['event-code'] ?? "HYD";
    showTicketTileOnHomeScreen =
        value['show-ticket-tile-on-home-screen'] == 1 ? true : false;
    showPendingInvites = value['show-pending-invites'] == 1 ? true : false;
    appDrawerTicketPage = value['app-drawer-ticket-page'] == 1 ? true : false;
    stateIndex = value['state-index'] == 1 ? true : false;
    cityIndex = value['city-index'] == 1 ? true : false;
    showExhibitionCatlogOnHomeScreen =
        value['show-exhibition-catlog-on-home-screen'] == 1 ? true : false;
    showMeetingRequestButton =
        value['show-meeting-request-button'] == 1 ? true : false;
    showCatelogOnEventDetailsScreen =
        value['show-catelog-on-event-details-screen'] == 1 ? true : false;
    showWebinarTile = value['show-webinar-tile'] == 1 ? true : false;
    showHowToBuyBtnOnBuyTicketPage =
        value['show-how-to-buy-btn-on-buy-tkt-page'] == 1 ? true : false;
    howToBuyVideoLink = value['how-to-buy-video-link'] ?? '';
    showMeetingRequestForm =
        value['show-meeting-request-form'] == 1 ? true : false;
    meetingRequestInterestList = value['meeting-request-interest-list'] ?? '';
    adSliderAutoPlayInterval = value['ad-slider-autoplay-interval'] ?? 4;
    userAgentOriginLink = value['user-agent-origin-link'] ?? '';
    autoLoginMyTicketLink = value['auto-login-mytickets-link'] ?? '';
  }
}
