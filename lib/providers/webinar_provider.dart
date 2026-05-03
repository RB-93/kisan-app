import 'dart:async';

import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:kisan_lite/apis/apis.dart';
import 'package:kisan_lite/model/filter_category_list.dart';
import 'package:kisan_lite/model/filter_language_list.dart';
import 'package:kisan_lite/model/webinar.dart';

import '../constants.dart';
import '../helpers/logger.dart';
import '../model/countdown_model.dart';
import '../model/register_que_webinar.dart';
import '../screens/webinar/questionnaire_widget.dart';
import '../widgets/animated_countdown.dart';
import '../widgets/white_text.dart';

class WebinarProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  List<Webinar> webinarList = [];
  List<Webinar> mywebinarList = [];
  List<Webinar> filteredWebinarList = [];
  List<Webinar> featuredWebinarList = [];
  List<QueResponse> queList = [];
  List<Options> optionsList = [];

  List<FilterCategoryListParse> filterCategoryList = [];
  List<FilterLanguageListParse> filterLanguageList = [];
  List<String> recencyLang = [];

  String? orderIdWebinar;

  List<Webinar> searchWebinarList = [];
  List<Webinar> searchMyWebinarList = [];

  late PagingController<int, Webinar> webinarPagingController;
  late PagingController<int, Webinar> myWebinarPagingController;
  late PagingController<int, Webinar> filteredWebinarPagingController;
  late PagingController<int, Webinar> webinarSearchPagingController;
  late PagingController<int, Webinar> myWebinarSearchPagingController;
  late PagingController<int, Webinar> featuredWebinarPagingController;
  late PageController featPageController;

  Timer? dayTimer;
  Timer? hourTimer;
  Timer? minuteTimer;
  Timer? secondTimer;

  DateTime? st;

  String searchString = '';

  WebinarState state = WebinarState.published;

  bool? onPressedActive = false;

  late List<AnimationController> _secondsAnimations;
  late List<AnimationController> _minutesAnimations;
  late List<AnimationController> _hoursAnimations;
  late List<AnimationController> _daysAnimations;

  CountdownModel? _countdown;

  BuildContext? ctx;

  TickerProvider? tickerProvider;

  Color btnColor = green;

  bool isUpdating = false;

  void startTimer(
    dynamic countdownDisplayState, {
    CountdownModel? ctd,
    required List<AnimationController> sa,
    required List<AnimationController> ma,
    required List<AnimationController> da,
    required List<AnimationController> ha,
  }) {
    _countdown = ctd;
    _secondsAnimations = sa;
    _minutesAnimations = ma;
    _hoursAnimations = ha;
    _daysAnimations = da;
  }

  List<Question> get questions {
    List<Question> listOfQuestion = [];
    for (var q in queList) {
      listOfQuestion.add(q.toQuestion());
    }
    return listOfQuestion;
  }

  Webinar? webinarData;

  String? callBackAddonName;
  String? questionareAddonName;

  late int noOfWebinars;
  late int noOfMyWebinars;
  late int noOfFilteredWebinars;
  late int noOfSearchWebinars;
  late int noOfSearchMyWebinars;
  int noOfFeaturedWebinars = 0;

  Future<void> getWebinar({
    String minScheduledDate = '',
    String maxScheduledDate = '',
    String? language = '',
    String? category = '',
    bool filterapplied = false,
  }) async {
    if (filterapplied) {
      _initFilteredWebinars();
      final response = await _api.getWebinarList(
        minScheduledDate: minScheduledDate,
        maxScheduledDate: maxScheduledDate,
        language: language,
        category: category,
      );

      for (final w in response["data"]) {
        filteredWebinarList.add(Webinar.fromJson(w));
      }
      noOfFilteredWebinars = response['count'];

      if (noOfFilteredWebinars > 10) {
        filteredWebinarPagingController.appendPage(
          filteredWebinarList,
          2,
        );
      } else {
        filteredWebinarPagingController.appendLastPage(filteredWebinarList);
      }
    } else {
      _initWebinars();
      final response = await _api.getWebinarList();
      noOfWebinars = response['count'];

      for (final w in response["data"]) {
        webinarList.add(Webinar.fromJson(w));
      }

      if (noOfWebinars > 10) {
        webinarPagingController.appendPage(
          webinarList,
          2,
        );
      } else {
        webinarPagingController.appendLastPage(webinarList);
      }
    }

    notifyListeners();
  }

  Future<void> myWebinar() async {
    _initMyWebinars();

    final response = await _api.myWebinarList();
    noOfMyWebinars = response['count'];

    for (final w in response["data"]) {
      mywebinarList.add(Webinar.fromJson(w));
    }

    if (noOfMyWebinars > 10) {
      myWebinarPagingController.appendPage(
        mywebinarList,
        2,
      );
    } else {
      myWebinarPagingController.appendLastPage(mywebinarList);
    }
    logger.d(mywebinarList.length);
    notifyListeners();
  }

  Future<void> featuredMyWebinarList() async {
    _initFeaturedWebinars();

    final response = await _api.featuredWebinarList();

    noOfFeaturedWebinars = response['count'];

    var tmp = <Webinar>[];

    for (final w in response["data"]) {
      tmp.add(Webinar.fromJson(w));
    }

    for (var item in tmp) {
      if (!item.isFeaturedTimeUp()) {
        featuredWebinarList.add(item);
      }
    }

    logger.d(featuredWebinarList.length);
    notifyListeners();
  }

  void _initFeaturedWebinars() {
    featuredWebinarList.clear();

    noOfFeaturedWebinars = 0;
  }

  void _initWebinars() {
    webinarList.clear();

    noOfWebinars = 0;

    initWebinarsPagingController();
    initWebinarsSearchPagingController();
  }

  void _initMyWebinars() {
    mywebinarList.clear();

    noOfMyWebinars = 0;
  }

  void _initFilteredWebinars() {
    filteredWebinarList.clear();

    noOfFilteredWebinars = 0;
  }

  Future<void> _initSearchWebinars() async {
    searchWebinarList.clear();

    noOfSearchWebinars = 0;
  }

  Future<void> _initSearchMyWebinars() async {
    searchMyWebinarList.clear();

    noOfSearchMyWebinars = 0;
  }

  int get totalWebinarPages {
    return noOfWebinars > 0 ? (noOfWebinars / 10).ceil() : 1;
  }

  int get totalMyWebinarPages {
    return noOfMyWebinars > 0 ? (noOfMyWebinars / 10).ceil() : 1;
  }

  int get totalFilteredWebinarPages {
    return noOfFilteredWebinars > 0 ? (noOfFilteredWebinars / 10).ceil() : 1;
  }

  int get totalWebinarSearchPages {
    return noOfSearchWebinars > 0 ? (noOfSearchWebinars / 10).ceil() : 1;
  }

  int get totalMyWebinarSearchPages {
    return noOfSearchMyWebinars > 0 ? (noOfSearchMyWebinars / 10).ceil() : 1;
  }

  int get totalFeaturedWebinarPages {
    return noOfFeaturedWebinars > 0 ? (noOfFeaturedWebinars / 10).ceil() : 1;
  }

  void initWebinarsPagingController({
    String minScheduledDate = '',
    String maxScheduledDate = '',
    String? language = '',
    String? category = '',
    bool filterapplied = false,
  }) {
    webinarPagingController = PagingController(firstPageKey: 1);
    featuredWebinarPagingController = PagingController(firstPageKey: 1);
    featPageController = PageController(viewportFraction: 0.9);
    myWebinarPagingController = PagingController(firstPageKey: 1);
    filteredWebinarPagingController = PagingController(firstPageKey: 1);

    webinarPagingController.addPageRequestListener((pageKey) {
      logger.d('reqwebinars: $pageKey');
      if (pageKey > 1) {
        loadMoreWebinars(pageKey);
      }
    });

    featuredWebinarPagingController.addPageRequestListener((pageKey) {
      logger.d('reqfeatwebinars: $pageKey');
      if (pageKey > 1) {
        loadMoreFeaturedWebinars(pageKey);
      }
    });

    myWebinarPagingController.addPageRequestListener((pageKey) {
      logger.d('reqmywebinars: $pageKey');
      if (pageKey > 1) {
        loadMoreMyWebinars(pageKey);
      }
    });

    filteredWebinarPagingController.addPageRequestListener((pageKey) {
      logger.d('reqfilteredwebinars: $pageKey');
      if (pageKey > 1) {
        loadMoreFilteredWebinars(
          pageKey,
          minScheduledDate: minScheduledDate,
          maxScheduledDate: maxScheduledDate,
          language: language,
          category: category,
        );
      }
    });
  }

  void initWebinarsSearchPagingController() {
    webinarSearchPagingController = PagingController(firstPageKey: 1);
    myWebinarSearchPagingController = PagingController(firstPageKey: 1);

    webinarSearchPagingController.addPageRequestListener((pageKey) {
      logger.d('reqsearchwebinars: $pageKey');
      if (pageKey > 1) {
        loadMoreSearchWebinars(
          pageKey,
          searchString: searchString,
        );
      }
    });

    myWebinarSearchPagingController.addPageRequestListener((pageKey) {
      logger.d('reqsearchmywebinars: $pageKey');
      if (pageKey > 1) {
        loadMoreSearchMyWebinars(
          pageKey,
          searchString: searchString,
        );
      }
    });
  }

  Future<void> loadMoreFeaturedWebinars(int pageKey) async {
    final response = await _api.featuredWebinarList(pageKey: pageKey);
    final List<Webinar> tempList = [];
    final List<Webinar> tmp = [];
    for (final w in response["data"]) {
      tmp.add(Webinar.fromJson(w));
    }

    for (var item in tmp) {
      if (!item.isFeaturedTimeUp()) {
        featuredWebinarList.add(item);
        tempList.add(item);
      }
    }

    if (totalFeaturedWebinarPages == pageKey) {
      featuredWebinarPagingController.appendLastPage(tempList);
    } else {
      final newPageKey = pageKey + 1;
      featuredWebinarPagingController.appendPage(
        tempList,
        newPageKey,
      );
    }
    logger.d(featuredWebinarList.length);
    notifyListeners();
  }

  Future<void> loadMoreWebinars(int pageKey) async {
    final response = await _api.getWebinarList(pageKey: pageKey);
    final List<Webinar> tempList = [];
    for (final w in response["data"]) {
      webinarList.add(Webinar.fromJson(w));
      tempList.add(Webinar.fromJson(w));
    }

    if (totalWebinarPages == pageKey) {
      webinarPagingController.appendLastPage(tempList);
    } else {
      final newPageKey = pageKey + 1;
      webinarPagingController.appendPage(
        tempList,
        newPageKey,
      );
    }
    //}
    notifyListeners();
  }

  Future<void> loadMoreMyWebinars(int pageKey) async {
    final response = await _api.myWebinarList(pageKey: pageKey);
    final List<Webinar> tempList = [];
    for (final w in response["data"]) {
      mywebinarList.add(Webinar.fromJson(w));
      tempList.add(Webinar.fromJson(w));
    }

    if (totalMyWebinarPages == pageKey) {
      myWebinarPagingController.appendLastPage(tempList);
    } else {
      final newPageKey = pageKey + 1;
      myWebinarPagingController.appendPage(
        tempList,
        newPageKey,
      );
    }

    notifyListeners();
  }

  Future<void> loadMoreFilteredWebinars(
    int pageKey, {
    String minScheduledDate = '',
    String maxScheduledDate = '',
    String? language = '',
    String? category = '',
  }) async {
    final response = await _api.getWebinarList(
      minScheduledDate: minScheduledDate,
      maxScheduledDate: maxScheduledDate,
      language: language,
      category: category,
      pageKey: pageKey,
    );
    final List<Webinar> tempList = [];
    for (final w in response["data"]) {
      filteredWebinarList.add(Webinar.fromJson(w));
      tempList.add(Webinar.fromJson(w));
    }

    if (totalFilteredWebinarPages == pageKey) {
      filteredWebinarPagingController.appendLastPage(tempList);
    } else {
      final newPageKey = pageKey + 1;
      filteredWebinarPagingController.appendPage(
        tempList,
        newPageKey,
      );
    }

    notifyListeners();
  }

  Future loadMoreSearchWebinars(
    int pageKey, {
    String searchString = '',
  }) async {
    final response = await _api.getWebinarList(
      pageKey: pageKey,
      searchString: searchString,
    );
    final List<Webinar> tempList = [];
    for (final w in response["data"]) {
      searchWebinarList.add(Webinar.fromJson(w));
      tempList.add(Webinar.fromJson(w));
    }

    if (totalWebinarSearchPages == pageKey) {
      webinarSearchPagingController.appendLastPage(tempList);
    } else {
      final newPageKey = pageKey + 1;
      webinarSearchPagingController.appendPage(
        tempList,
        newPageKey,
      );
    }

    notifyListeners();
  }

  Future loadMoreSearchMyWebinars(
    int pageKey, {
    String searchString = '',
  }) async {
    final response = await _api.myWebinarList(
      pageKey: pageKey,
      searchString: searchString,
    );
    final List<Webinar> tempList = [];
    for (final w in response["data"]) {
      searchMyWebinarList.add(Webinar.fromJson(w));
      tempList.add(Webinar.fromJson(w));
    }

    if (totalMyWebinarSearchPages == pageKey) {
      myWebinarSearchPagingController.appendLastPage(tempList);
    } else {
      final newPageKey = pageKey + 1;
      myWebinarSearchPagingController.appendPage(
        tempList,
        newPageKey,
      );
    }

    notifyListeners();
  }

  Future<void> getWebinarDetails({required int webinarId}) async {
    final response = await _api.getWebinarDetails(webinarId: webinarId);

    final List<Webinar> data = [];

    for (final w in response['data']) {
      data.add(Webinar.fromJson(w));
    }

    if (data.isNotEmpty) {
      webinarData = data.first;

      st = DateTime.parse(
          '${webinarData!.scheduledDate!}T${webinarData!.scheduledTime!}');

      setWebinarState(webinarData!.status ?? '');
    }

    notifyListeners();
  }

  bool get isCallBackWebinar {
    return webinarData != null
        ? webinarData!.addons != null
            ? webinarData!.addons!.any((element) => element.name == 'Callback')
            : false
        : false;
  }

  bool get isQuestionnaireWebinar {
    return webinarData != null
        ? webinarData!.addons != null
            ? webinarData!.addons!
                .any((element) => element.name == 'Questionnaire')
            : false
        : false;
  }

  bool get isPaidWebinar {
    return webinarData != null
        ? webinarData!.price != null && webinarData!.price!.isNotEmpty
            ? true
            : false
        : false;
  }

  bool get isRegisteredWebinar {
    if (webinarData != null) {
      if (webinarData!.inEvent != null && webinarData!.inEvent == 1) {
        return true;
      }
    }
    return false;
  }

  bool get isLiveWebinar {
    return webinarData != null
        ? webinarData!.status == 'live'
            ? true
            : false
        : false;
  }

  bool get isEndedWebinar {
    return webinarData != null
        ? webinarData!.status == 'completed'
            ? true
            : false
        : false;
  }

  void setWebinarState(String status) {
    if (webinarData != null) {
      if (webinarData!.inEvent == 1) {
        switch (status) {
          case "published":
            state = WebinarState.published;
            onPressedActive = false;
            btnColor = green;
            break;
          case "live":
            state = WebinarState.live;
            onPressedActive = true;
            btnColor = coralReefRed;
            break;
          case "completed":
            onPressedActive = false;
            state = WebinarState.completed;
            btnColor = Colors.red[900]!;
            break;
          default:
            state = WebinarState.published;
            onPressedActive = false;
            btnColor = green;
        }
      } else {
        switch (status) {
          case "published":
            state = WebinarState.published;
            onPressedActive = true;
            btnColor = green;
            break;

          case "completed":
            state = WebinarState.completed;
            onPressedActive = false;
            btnColor = Colors.red[900]!;
            break;

          case "live":
            state = WebinarState.live;
            onPressedActive = true;
            btnColor = green;
            break;
          default:
            state = WebinarState.published;
            onPressedActive = false;
            btnColor = green;
        }
      }
    }
    notifyListeners();
  }

  Widget get getTextWidget {
    if (webinarData != null) {
      if (webinarData!.inEvent == 1) {
        switch (state) {
          case WebinarState.completed:
            return const WText('Event Ended');

          case WebinarState.live:
            return const WText('Join now');

          case WebinarState.published:
            return AnimatedCountdown(
              countdown: _countdown!,
              hoursAnimation: _hoursAnimations,
              minutesAnimation: _minutesAnimations,
              secondsAnimation: _secondsAnimations,
              daysAnimation: _daysAnimations,
            );

          default:
            break;
        }
      } else {
        switch (state) {
          case WebinarState.completed:
            return const WText('Event Ended');

          case WebinarState.live:
            return const WText('Register');

          case WebinarState.published:
            return const WText('Register');

          default:
            break;
        }
      }
      return const WText('');
    } else {
      return const WText('');
    }
  }

  Future<void> getEventFilters() async {
    final response = await _api.getEventFilters();
    logger.d(response);

    filterCategoryList.clear();
    filterLanguageList.clear();
    recencyLang.clear();

    for (final w in response["lang_list"]) {
      filterLanguageList
          .add(FilterLanguageListParse.fromJson(w as Map<String, dynamic>));
      recencyLang.add(FilterLanguageListParse.fromJson(w).language);
    }

    for (final i in response["category_list"]) {
      filterCategoryList
          .add(FilterCategoryListParse.fromJson(i as Map<String, dynamic>));
    }

    notifyListeners();
  }

  Future<void> getQueList({required int webinarId}) async {
    final response = await _api.getRegisterque(webinarId: webinarId);
    queList.clear();
    for (final w in response["data"]) {
      queList.add(QueResponse.fromJson(w));
    }

    notifyListeners();
  }

  Future<String> freeWebinarRegister({
    required int webinarId,
  }) async {
    final response = await _api.webinarRegister(webinarId: webinarId);
    return response['message'] ?? 'No Data';
  }

  Future<String> webinarCallBack({
    required int webinarId,
  }) async {
    final response = await _api.webinarCallBackRegister(
      webinarId: webinarId,
    );
    return response['message'] ?? 'No Data';
  }

  Future<String> createorderWebinar({
    required int webinarId,
  }) async {
    final response =
        await _api.orderCreateWebinarRegistration(webinarId: webinarId);
    orderIdWebinar = response['data']['id'];
    return response['message'];
  }

  Future<String> verifyPaymentWebinar({
    required String razorpayPaymentId,
    required String razorpayOrderId,
    required String razorpaySignature,
    required int webinarId,
  }) async {
    final response = await _api.verifyorderWebinarRegistration(
      razorpayPaymentId: razorpayPaymentId,
      razorpayOrderId: razorpayOrderId,
      razorpaySignature: razorpaySignature,
      webinarId: webinarId,
    );
    return response['success'] ?? 'false';
  }

  Future<String> failureVerifyPaymentWebinar({
    required String razorpayPaymentId,
    required String razorpayOrderId,
    required String razorpaySignature,
    required String errorCode,
    required String errorDescription,
    required int webinarId,
  }) async {
    final response = await _api.failureOrderWebinarRegistration(
      razorpayPaymentId: razorpayPaymentId,
      razorpayOrderId: razorpayOrderId,
      razorpaySignature: razorpaySignature,
      errorCode: errorCode,
      errorDescription: errorDescription,
      webinarId: webinarId,
    );
    return response['success'] ?? 'false';
  }

  Future<String> submitRegiterQue({
    int? webinarId,
    List<Answer>? answers,
  }) async {
    var answerMapList = [];
    for (var a in answers!) {
      answerMapList.add(a.toJson());
    }
    logger.d(answerMapList);
    final response = await _api.submitRegiterQue(
      webinarId: webinarId,
      answers: answerMapList,
    );
    return response['success'] ?? 'false';
  }

  Future<String> whtasappOptInOut({required String inOut}) async {
    final response = await _api.optInOut(otpInOut: inOut);
    return response['success'] ?? 'false';
  }

  Future<void> searchWebinars({
    String searchString = '',
    bool isMyWebinar = false,
  }) async {
    this.searchString = searchString;
    if (!isMyWebinar) {
      await _initSearchWebinars();
      final response = await _api.getWebinarList(
        searchString: searchString,
      );

      noOfSearchWebinars = response['count'];

      for (final w in response["data"]) {
        searchWebinarList.add(Webinar.fromJson(w));
      }

      if (noOfSearchWebinars > 10) {
        webinarSearchPagingController.appendPage(
          searchWebinarList,
          2,
        );
      } else {
        webinarSearchPagingController.appendLastPage(searchWebinarList);
      }
    } else {
      await _initSearchMyWebinars();
      final response = await _api.myWebinarList(
        searchString: searchString,
      );

      noOfSearchMyWebinars = response['count'];

      for (final w in response["data"]) {
        searchMyWebinarList.add(Webinar.fromJson(w));
      }

      if (noOfSearchMyWebinars > 10) {
        myWebinarSearchPagingController.appendPage(
          searchMyWebinarList,
          2,
        );
      } else {
        myWebinarSearchPagingController.appendLastPage(searchMyWebinarList);
      }
    }

    notifyListeners();
  }

  Future<void> clearSearchList() async {
    if (searchWebinarList.isEmpty && searchMyWebinarList.isEmpty) {
      return;
    }
    searchWebinarList.clear();
    searchMyWebinarList.clear();

    notifyListeners();
  }

  void resetSearchCounters() {
    _initSearchWebinars();
    _initSearchMyWebinars();

    notifyListeners();
  }

  Future<void> changeFeaturedPageFromInt(int pageIndex) async {
    await featPageController.animateToPage(
      pageIndex,
      duration: const Duration(milliseconds: 2000),
      curve: Curves.easeInOut,
    );
  }

  Future<String> webinarJoinTracking({int? webinarId}) async {
    final response = await _api.webinarJoinTracking(webinarId: webinarId);

    return response['success'] ?? false;
  }

  Future<String> webinarLeaveTracking({int? webinarId}) async {
    final response = await _api.webinarLeaveTracking(webinarId: webinarId);

    return response['success'] ?? false;
  }
}

enum WebinarState {
  registered,
  published,
  completed,
  live,
}
