import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:kisan_lite/model/activity.dart';

import '../apis/apis.dart';

class CallHistoryProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  late PagingController<int, ActivityViewModel> callHistorypagingController;

  int? totalCallHistoryCount;

  String searchString = '';

  TextEditingController searchEditingController = TextEditingController();

  int get totalCallHistoryPages {
    return totalCallHistoryCount! > 0
        ? (totalCallHistoryCount! / 10).ceil()
        : 1;
  }

  void _initPagingController() {
    callHistorypagingController =
        PagingController<int, ActivityViewModel>(firstPageKey: 1);

    callHistorypagingController.addPageRequestListener((pageKey) {
      if (pageKey > 1) {
        loadMoreCallHistory(pageKey);
      }
    });
  }

  Future<void> getCallHistory() async {
    _initPagingController();
    final callHistoryList = <ActivityViewModel>[];

    final response = await _api.getActivities(
      1,
      searchString,
    );

    for (final Map<String, dynamic> i in response['data'] as List) {
      final userActivity = UserActivity.fromJson(i);

      final viewModel = _convertToViewModel(userActivity);
      if (viewModel == null) {
        continue;
      }
      callHistoryList.add(viewModel);
    }

    totalCallHistoryCount = response['count']['total_activity'] ?? 0;

    if (totalCallHistoryCount == 0) {
      callHistorypagingController.appendLastPage([]);
      notifyListeners();
      return;
    }

    if (totalCallHistoryCount! > 10) {
      callHistorypagingController.appendPage(
        callHistoryList,
        2,
      );
    } else {
      callHistorypagingController.appendLastPage(callHistoryList);
    }

    notifyListeners();
  }

  Future loadMoreCallHistory(int pageNo) async {
    final callHistoryList = <ActivityViewModel>[];

    final response = await _api.getActivities(
      pageNo,
      searchString,
    );

    for (final Map<String, dynamic> i in response['data'] as List) {
      final userActivity = UserActivity.fromJson(i);

      final viewModel = _convertToViewModel(userActivity);
      if (viewModel == null) {
        continue;
      }
      callHistoryList.add(viewModel);
    }

    if (totalCallHistoryPages == pageNo) {
      callHistorypagingController.appendLastPage(callHistoryList);
    } else {
      final newPageKey = pageNo + 1;
      callHistorypagingController.appendPage(
        callHistoryList,
        newPageKey,
      );
    }

    notifyListeners();
  }

  ActivityViewModel? _convertToViewModel(UserActivity userActivity) {
    ActivityType? activityType;

    switch (userActivity.field1) {
      case 'call':
        {
          activityType = ActivityType.call;
        }
        break;
      case 'whatsapp':
        {
          activityType = ActivityType.whatsapp;
        }
        break;
      case 'request call':
        {
          activityType = ActivityType.callbackRequest;
        }
        break;

      default:
        {
          return null;
        }
    }

    ActivityLocation? activityLocation;
    switch (userActivity.activityCode) {
      case 'connect_product':
        {
          activityLocation = ActivityLocation.product;
        }
        break;
      case 'connect_profile':
        {
          activityLocation = ActivityLocation.company;
        }
        break;
      default:
        {
          return null;
        }
    }

    String? activityTimeRaw = userActivity.activityDatetime;

    if (activityTimeRaw == null) {
      return null;
    }

    String activityTime = _timeConverted(activityTimeRaw);

    String contactPersonName =
        '${userActivity.userData?.firstName ?? ''} ${userActivity.userData?.lastName ?? ''}';

    String? mainImage = userActivity.userData?.imageBigthumbUrl;

    String mobile = userActivity.userData!.mobile!;

    String? miniimage;
    int companyId;
    String companyName;

    bool enableCall = false;
    bool enableWhatsapp = false;

    int? productId;
    String? productName;

    switch (activityType) {
      case ActivityType.callbackRequest:
        {
          enableCall = true;
        }
        break;
      case ActivityType.whatsapp:
        {
          enableCall = true;
          enableWhatsapp = true;
        }
        break;
      case ActivityType.call:
        {
          enableCall = true;
        }
        break;
    }

    switch (activityLocation) {
      case ActivityLocation.product:
        {
          miniimage = userActivity.products?.bigthumbUrl;
          companyId = userActivity.products!.userId!;
          companyName = userActivity.products?.organisationName ?? '';

          productId = userActivity.products!.id;
          productName = userActivity.products!.titleEnglish!;
        }
        break;
      case ActivityLocation.company:
        {
          miniimage = userActivity.company?.imageBigthumbUrl;
          companyId = userActivity.company!.userId!;
          companyName = userActivity.company?.organisationName ?? '';
        }
        break;
    }

    String title = '$contactPersonName, $companyName';

    return ActivityViewModel(
      imageUrl: mainImage,
      userName: title,
      companyName: companyName,
      timeText: activityTime,
      companyId: companyId,
      enableCall: enableCall,
      enableWhatsApp: enableWhatsapp,
      productId: productId,
      productName: productName,
      activityType: activityType,
      miniImage: miniimage,
      activityLocation: activityLocation,
      mobile: mobile,
    );
  }

  String _timeConverted(String rawString) {
    return DateFormat('EEEE, MMMM d,')
        .add_jm()
        .format(DateTime.parse(rawString));
  }

  void searchClicked() {
    if (searchEditingController.text.isEmpty) {
      return;
    }
    searchString = searchEditingController.text;

    getCallHistory();
    notifyListeners();
  }

  Future<void> searchReset() async {
    if (searchEditingController.text.isEmpty) {
      return;
    }
    searchString = '';
    searchEditingController.clear();
    await getCallHistory();
    notifyListeners();
  }
}
