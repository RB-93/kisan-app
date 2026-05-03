import 'dart:async';

import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../apis/apis.dart';
import '../helpers/logger.dart';
import '../model/notifications.dart';

class NotificatonsProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  List<Records> allNotifications = [];

  late int noOfNotifications;

  late PagingController<int, Records> notificationPagingController;

  bool isTappedSuccess = false;

  List<bool> notificationTapped = [];

  void initNotificationPagingController() {
    notificationPagingController = PagingController(firstPageKey: 1);

    notificationPagingController.addPageRequestListener((pageKey) {
      logger.d('reqnotification: $pageKey');
      if (pageKey > 1) {
        loadMoreNotifications(pageKey);
      }
    });
  }

  void _initNotifications() {
    allNotifications.clear();
    notificationTapped.clear();

    noOfNotifications = 0;

    initNotificationPagingController();
  }

  /// From admin - 'custom' & 'custom_event_promotion'
  ///
  /// From org/exhibitor = 'org_product_promotion', 'org_custom_promotion', 'org_event_promotion'
  ///
  /// From System automatically - 'event_starts_soon'
  ///
  /// **Notification action/type depiction:**
  ///
  /// `'custom'`: Notification created on Admin panel.
  ///
  /// `'org_product_promotion'`: Product Notification created on Exhibitor panel.
  ///
  /// `'org_custom_promotion'`: Custom Notification created on Exhibitor panel.
  ///
  /// `'org_event_promotion'`: Webinar Notification craeted on Exhibitor panel.
  ///
  /// `'custom_event_promotion'`: Webinar Notification created on Admin panel.
  ///
  /// `'event_starts_soon'`: Webinar Notification generated automatically by system when a Webinar is about to start.
  /// This is sent before 10 - 15 mins of webinar start time.
  Future<void> getNotifications(int currentPage) async {
    _initNotifications();

    final response = await _api.getNotification(currentPage: currentPage);

    noOfNotifications = response['totalcount'];

    for (final i in response['records']) {
      if (i['action'] == 'org_product_promotion' ||
          i['action'] == 'custom' ||
          i['action'] == 'org_custom_promotion' ||
          i['action'] == 'org_event_promotion' ||
          i['action'] == 'custom_event_promotion' ||
          i['action'] == 'event_starts_soon') {
        allNotifications.add(Records.fromJson(i));
        notificationTapped.add(false);
      }
    }

    if (noOfNotifications > 10) {
      notificationPagingController.appendPage(
        allNotifications,
        2,
      );
    } else {
      notificationPagingController.appendLastPage(allNotifications);
    }
    notifyListeners();
  }

  Future<void> loadMoreNotifications(int nextPageKey) async {
    final response = await _api.getNotification(currentPage: nextPageKey);
    final List<Records> tempList = [];

    for (final i in response['records']) {
      tempList.add(Records.fromJson(i));
      allNotifications.add(Records.fromJson(i));
      notificationTapped.add(false);
    }

    if (totalNotificationPages == nextPageKey) {
      notificationPagingController.appendLastPage(tempList);
    } else {
      final newPageKey = nextPageKey + 1;
      notificationPagingController.appendPage(
        tempList,
        newPageKey,
      );
    }
    logger.d(allNotifications.length);

    notifyListeners();
  }

  int get totalNotificationPages {
    return noOfNotifications > 0 ? (noOfNotifications / 10).ceil() : 1;
  }

  void setNotificationTapped(int index) {
    notificationTapped[index] = true;

    notifyListeners();
  }

  Future<void> tapped(String id, int index) async {
    try {
      await _api.notificationTapped(id);
      if (!notificationTapped[index]) {
        setNotificationTapped(index);
      }
    } catch (e, s) {
      logger.e('[notification_provider.dart > tapped()] $e\n$s');
    }
  }
}
