import 'package:kisan_lite/helpers/multi_event/kisan_register/model/event_details.dart';

/// Contract class [BuyButtonMasterController] to handle [event_screen.dart]
/// action button interaction and text inventory.
///
/// [showRegisterFreeButton] boolean to show `Register Now` button.
///
/// [showBuyButton] boolean to show `Buy tickets` button with icon [Bulk-Ticket-2.svg].
///
/// [showMessage] boolean to show message on [GreyButton] widget i.e., `Registration is yet to start`.

class BuyButtonMasterController {
  BuyButtonMasterController();

  static bool showRegisterFreeButton = false;
  static bool showBuyButton = false;
  static bool showMessage = false;

  /// [toggler] static method takes [eventDetails] object values and changes
  /// [BuyButtonMasterController] static boolean variables everytime when
  /// called from [EventDetails] API response.
  static void toggler(EventDetails eventDetails) {
    if (eventDetails.allowPreRegister == true &&
        eventDetails.isPaidPreRegister == true &&
        eventDetails.allowToRegister == 1) {
      showBuyButton = true;
      showMessage = false;
      showRegisterFreeButton = false;
    }

    if (eventDetails.allowPreRegister == true &&
        eventDetails.isFreePreRegister == true &&
        eventDetails.allowToRegister == 1) {
      showRegisterFreeButton = true;
      showBuyButton = false;
      showMessage = false;
    }

    if (eventDetails.allowPreRegister == true &&
        eventDetails.allowToRegister == -1) {
      if (eventDetails.isPaidPreRegister == true) {
        showBuyButton = true;
        showRegisterFreeButton = false;
      } else if (eventDetails.isFreePreRegister == true) {
        showRegisterFreeButton = true;
        showBuyButton = false;
      } else {
        showBuyButton = false;
        showRegisterFreeButton = false;
      }
    }
  }
}
