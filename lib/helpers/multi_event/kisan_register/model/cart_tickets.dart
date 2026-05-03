import 'event_details.dart';

class CartTicket {
  CartTicket(this.ticket) {
    noOfTickets = 0;
  }

  final EventRegisterTypes ticket;

  late int noOfTickets;

  void increase() {
    if (noOfTickets < totalTicketToOrder) {
      noOfTickets++;
    }
  }

  void decrease() {
    if (noOfTickets > 0) {
      noOfTickets--;
    }
  }

  String? get ticketIcon {
    return ticket.ticketIconUrl;
  }

  String? get ticketMediaIcon {
    return ticket.mediaUrl;
  }

  int get totalTicketToOrder {
    return ticket.maxTicketForTicket;
  }

  double get itemTotal {
    return ticket.displayPrice * noOfTickets;
  }

  double get displayTotal {
    return ticket.displayPrice * noOfTickets;
  }

  double get totalOnlineDiscount {
    return ticket.onlineDiscount * noOfTickets;
  }

  bool get isDiscountAvailable {
    return ticket.onlineDiscount > 0;
  }
}
