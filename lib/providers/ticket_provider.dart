import 'package:flutter/material.dart';

import '../helpers/multi_event/kisan_register/helper/constants.dart';
import '../helpers/multi_event/kisan_register/kisan_register.dart';
import '../helpers/multi_event/kisan_register/model/ticket_response.dart';
import '../localisation/languages.dart';

class TicketProvider extends ChangeNotifier {
  bool freeTicketBought = false;

  Tickets? freeTicket;

  /// Set Ticket list tab Default Focus to [TicketListTab.unassigned].
  TicketListTab ticketListTab = TicketListTab.unassigned;

  String pageMsg = '';

  int _initialPage = 1;

  int get initialPage => _initialPage;

  set setCurrentPage(int val) {
    _initialPage = val;
  }

  PageController pageController = PageController();

  PageController ticketPageController = PageController();

  PageController ticketPageVerticalController = PageController();

  Future<void> checkFreeTicket() async {
    freeTicketBought = false;
    freeTicket = null;

    final ticketData = await KisanEvent.getAllAssignedMyTickets();

    if (ticketData!.isNotEmpty) {
      for (final tic in ticketData) {
        if (tic.eventDetails!.eventcode == kEventCode) {
          freeTicket = tic.tickets!.first;

          freeTicketBought = true;
          notifyListeners();
        } else {
          freeTicketBought = false;
          notifyListeners();
        }
      }
    }
  }

  /// Initiates ticket tabs UI component values when navigation is
  /// with deeplink or without deeplink.
  ///
  /// [TicketListTab] `tab` parameter to set Ticket tab
  ///  viz, `TicketListTab.unassigned` & `TicketListTab.assigned`.
  /// [String] `msg` parameter to set Ticket tab active page text.
  ///
  /// [TicketListTab] `tab` & [String] `msg` can be null if Deeplink is empty.
  void initMyTicketsPaging({TicketListTab? tab, String? msg}) {
    ticketListTab = tab ?? TicketListTab.unassigned;
    pageMsg = msg ?? translate('generate_ticket_qr');

    notifyListeners();
  }

  void changeTicketTab(TicketListTab tab) {
    ticketListTab = tab;
    notifyListeners();

    switch (tab) {
      case TicketListTab.unassigned:
        {
          pageController.animateToPage(
            0,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutCubic,
          );
          return;
        }
      case TicketListTab.assigned:
        {
          pageController.animateToPage(
            1,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutCubic,
          );
          return;
        }
    }
  }

  void changePageFromInt(int pageIndex) {
    switch (pageIndex) {
      case 0:
        {
          ticketListTab = TicketListTab.unassigned;
          pageMsg = translate('generate_ticket_qr');
        }
        break;
      case 1:
        {
          ticketListTab = TicketListTab.assigned;
          pageMsg = translate('view_ticket_qr');
        }
        break;
    }

    notifyListeners();
  }

  Future<void> changeTicketPageFromInt(int value) async {
    await ticketPageController.animateToPage(
      value,
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeInOutCubic,
    );

    notifyListeners();
  }

  Future<void> changeVerticalTicketPageFromInt(int value) async {
    await ticketPageVerticalController.animateToPage(
      value,
      duration: const Duration(milliseconds: 1000),
      curve: Curves.decelerate,
    );

    notifyListeners();
  }
}

enum TicketListTab {
  unassigned,
  assigned,
}
