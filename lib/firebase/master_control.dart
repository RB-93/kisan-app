class MasterControlFromFirebase {
  static String refName = "";

  String? _eventCode;
  bool? _showTicketTileOnHomeScreen;
  bool? _showPendingInvites;
  bool? _appDrawerTicketPage;
  bool? _stateIndex;
  bool? _cityIndex;
  bool? _showExhibitionCatlogOnHomeScreen;
  bool? _showMeetingRequestButton;
  bool? _showCatelogOnEventDetailsScreen;
  bool? _showWebinarTile;
  bool? _showHowToBuyBtnOnBuyTicketPage;
  String? _howToBuyVideoLink;
  bool? _showMeetingRequestForm;
  String? _meetingRequestInterestList;

  String? get eventCode => _eventCode;
  bool? get showTicketTileOnHomeScreen => _showTicketTileOnHomeScreen;
  bool? get showPendingInvites => _showPendingInvites;
  bool? get appDrawerTicketPage => _appDrawerTicketPage;
  bool? get stateIndex => _stateIndex;
  bool? get cityIndex => _cityIndex;
  bool? get showExhibitionCatlogOnHomeScreen =>
      _showExhibitionCatlogOnHomeScreen;
  bool? get showMeetingRequestButton => _showMeetingRequestButton;
  bool? get showCatelogOnEventDetailsScreen => _showCatelogOnEventDetailsScreen;
  bool? get showWebinarTile => _showWebinarTile;
  bool? get showHowToBuyBtnOnBuyTicketPage => _showHowToBuyBtnOnBuyTicketPage;
  String? get howToBuyVideoLink => _howToBuyVideoLink;
  bool? get showMeetingRequestForm => _showMeetingRequestForm;
  String? get meetingRequestInterestList => _meetingRequestInterestList!;

  MasterControlFromFirebase(
    this._eventCode,
    this._showTicketTileOnHomeScreen,
    this._showPendingInvites,
    this._appDrawerTicketPage,
    this._stateIndex,
    this._cityIndex,
    this._showExhibitionCatlogOnHomeScreen,
    this._showMeetingRequestButton,
    this._showCatelogOnEventDetailsScreen,
    this._showWebinarTile,
    this._showHowToBuyBtnOnBuyTicketPage,
    this._howToBuyVideoLink,
    this._showMeetingRequestForm,
    this._meetingRequestInterestList,
  );

  MasterControlFromFirebase.fromSnapshot(dynamic snapshot, String eventCode) {
    _eventCode = eventCode;
    _showTicketTileOnHomeScreen =
        snapshot['show-ticket-tile-on-home-screen'] == 1 ? true : false;
    _showPendingInvites = snapshot['show-pending-invites'] == 1 ? true : false;
    _appDrawerTicketPage =
        snapshot['app-drawer-ticket-page'] == 1 ? true : false;
    _stateIndex = snapshot['state-index'] == 1 ? true : false;
    _cityIndex = snapshot['city-index'] == 1 ? true : false;
    _showExhibitionCatlogOnHomeScreen =
        snapshot['show-exhibition-catlog-on-home-screen'] == 1 ? true : false;
    _showMeetingRequestButton =
        snapshot['show-meeting-request-button'] == 1 ? true : false;
    _showCatelogOnEventDetailsScreen =
        snapshot['show-catelog-on-event-details-screen'] == 1 ? true : false;
    _showWebinarTile = snapshot['show-webinar-tile'] == 1 ? true : false;
    _showHowToBuyBtnOnBuyTicketPage =
        snapshot['show-how-to-buy-btn-on-buy-tkt-page'] == 1 ? true : false;
    _howToBuyVideoLink = snapshot['how-to-buy-video-link'] ?? '';
    _showMeetingRequestForm =
        snapshot['show-meeting-request-form'] == 1 ? true : false;
    _meetingRequestInterestList =
        snapshot['meeting-request-interest-list'] ?? '';
  }
}
