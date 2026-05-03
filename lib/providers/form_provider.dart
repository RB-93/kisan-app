import 'package:flutter/material.dart';

import '../helpers/multi_event/kisan_register/helper/constants.dart';
import '../helpers/multi_event/kisan_register/kisan_register.dart';

class FormProvider extends ChangeNotifier {
  FormProvider();

  PageController formPageController = PageController();

  int formPage = 0;

  int get initialPage => formPage;

  set initialPage(int index) {
    formPage = index + 1;
  }

  bool isAlreadyAssignedToMe = false;

  void changePageFromInt(int value) {
    formPageController.animateToPage(
      value,
      duration: const Duration(milliseconds: 1500),
      curve: Curves.easeOutCubic,
    );
    
    notifyListeners();
  }

  /// Helper method to check if the ticket is already assigned to same mobile number and notifies the listeners.
  ///
  /// It utilises [KisanEvent.isAssignedToMeAgain] to check the above mentioned condition which return a [boolean] value.
  Future<void> setAlreadyAssigned() async {
    isAlreadyAssignedToMe = await KisanEvent.isAssignedToMeAgain(
      kProfile.phone,
      kEventId,
    );
    notifyListeners();
  }
}
