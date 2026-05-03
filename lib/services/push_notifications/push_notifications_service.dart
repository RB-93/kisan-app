import 'package:flutter/material.dart';
import 'package:kisan_lite/helpers/logger.dart';

import '../../helpers/navigation_helpers.dart';
import '../../screens/product_details_screen.dart';

class PushNotificationService extends ChangeNotifier {
  bool _enabled = false;

  Map<String, dynamic>? notificationData;

  /// Called in start when notification taped
  void setNotificationData(Map<String, dynamic> data) {
    logger.i('seting data');
    notificationData = data;
    _enabled;
  }

  /// Call on HomeScreen
  void performNotificationActions(BuildContext context) {
    logger.i('performing actions');
    if (!_enabled) return;
    if (notificationData == null) return;

    if (notificationData!['pushNotificationAction'] ==
        "org_product_promotion") {
      if (notificationData!['for_item_id'] != null) {
        final pid = int.tryParse(notificationData!['for_item_id']);
        if (pid != null) {
          push(context, ProductDetailsScreen(productId: pid));

          notificationData = null;

          _enabled = false;
          notifyListeners();
        }
      }
    }
  }
}
