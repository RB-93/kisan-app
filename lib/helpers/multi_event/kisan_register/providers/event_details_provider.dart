import 'package:flutter/material.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/event_details.dart';

import '../api/registration_api.dart';
import '../helper/constants.dart';

class EventDetailsProvider extends ChangeNotifier {
  static late RegistrationApis _api;

  static late EventDetailsResponse kEventDetailsInfoResponse;

  Future<void> getEventMyTickets([int? id]) async {
    _api = RegistrationApis();

    kEventDetailsInfoResponse =
        await _api.getEventDetails(eventAction: eventAction['event_register']);

    notifyListeners();
  }

  Future<void> getEventMyTicketsByEventCode() async {
    _api = RegistrationApis();

    kEventDetailsInfoResponse = await _api.getEventDetailsByEventCode(
        eventAction: eventAction['event_register']);

    notifyListeners();
  }

  int get noOfTicketsBoughtByMe {
    return kEventDetailsInfoResponse.data?.eventMyTickets?.ticketsBoughtByMe ??
        0;
  }

  int get noOfAssignedTickets {
    return kEventDetailsInfoResponse
            .data?.eventMyTickets?.assignedTicketsBoughtByMe ??
        0;
  }

  int get noOfUnassignedTickets {
    return kEventDetailsInfoResponse
            .data?.eventMyTickets?.unassignedTicketsBoughtByMe ??
        0;
  }

  int get noOfTicketAssignedForMe {
    return kEventDetailsInfoResponse
            .data?.eventMyTickets?.ticketsAssignedForMe ??
        0;
  }

  int get noOfPendingInvitation {
    return kEventDetailsInfoResponse
            .data?.eventMyTickets?.eventPendingInvitationCount ??
        0;
  }

  bool get alreadyAssigned {
    return (kEventDetailsInfoResponse
                .data?.eventMyTickets?.ticketsAssignedForMe ??
            0) >
        0;
  }
}
