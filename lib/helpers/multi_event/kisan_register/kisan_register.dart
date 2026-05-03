import 'dart:convert';
import 'dart:typed_data';

import 'package:kisan_lite/helpers/multi_event/kisan_register/api/registration_api.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/helper/constants.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/event_details.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/get_pavilions_response.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/profile.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/ticket_form_fields.dart';
import 'package:kisan_lite/model/top_adds.dart';

import '../../kisan_register/model/pav_companies_response.dart';
import '../../kisan_register/model/pav_products_response.dart';

import '../../logger.dart';
import '../../prefs_util.dart';
import 'model/cart_tickets.dart';
import 'model/init_order_body.dart';
import 'model/pending_invites_response.dart';
import 'model/ticket_response.dart';

int? pavilionCompanyCount, pavilionProductCount;

class KisanEvent {
  KisanEvent();

  static late RegistrationApis _api;

  static List<CartTicket> cartTicketList = [];

  static List<TicketFormField> registrationFieldList = [];

  static List<Records> catalogueAdsList = [];

  static List<Records> cataloguePavDetailsAdsList = [];

  static InitOrderBody get _orderObject {
    List<TicketPerson> people = [];

    for (final c in cartTicketList) {
      for (int i = 0; i < c.noOfTickets; i++) {
        people.add(
          TicketPerson(
            countryCode: kProfile.countryCode,
            mobile: kProfile.mobile,
            firstName: kProfile.firstName,
            lastName: kProfile.lastName,
            type: c.ticket.code!,
            isPhoneContact: kEventDetailsInfoResponse!
                        .data!.eventDetails![0].assignTicketAfterPayment ==
                    1
                ? '0'
                : '1',
            state: kProfile.state,
            city: kProfile.city,
          ),
        );
      }
    }

    return InitOrderBody(
      eventCode: kEventCode,
      source: kProfile.source,
      lang: kProfile.lang,
      paymentFor: 'event_register',
      clientId: kProfile.clientId,
      people: people,
    );
  }

  static Future<void> setEventId(int id) async {
    _api = RegistrationApis();

    kEventId = id;

    kEventDetailsResponse =
        await _api.getEventDetails(eventAction: eventAction['event_details']);

    logger.d(
        'event details response ${kEventDetailsResponse!.data!.eventDetails![0].mediaUrl}');

    kEventCode = kEventDetailsResponse!.data!.eventDetails![0].eventcode!;
    layoutlink = kEventDetailsResponse!.data!.eventDetails![0].layoutLink!;

    kEventTitle =
        kEventDetailsResponse!.data!.eventDetails![0].emailName ?? '-';

    kEventDetailsInfoResponse =
        await _api.getEventDetails(eventAction: eventAction['event_register']);
    _updateCartTicketList();
    _getRegistrationFields();
  }

  static List<dynamic>? _updateCartTicketList() {
    if (kEventDetailsInfoResponse?.data!.eventRegisterTypes != null) {
      cartTicketList.clear();

      for (final i in kEventDetailsInfoResponse!.data!.eventRegisterTypes!) {
        cartTicketList.add(CartTicket(i));
      }
      return kEventDetailsInfoResponse!.data!.eventRegisterTypes;
    } else {
      return [];
    }
  }

  static Future<List<PavilionsList>> getPavilions() async {
    final response = await _api.getPavilions();

    final pavilionsResponse =
        GetPavilionsResponse.fromJson(jsonDecode(response.body));

    if (pavilionsResponse.data!.list != null &&
        pavilionsResponse.data!.list!.isNotEmpty) {
      final pavilionsList = pavilionsResponse.data!.list!;
      pavilionCompanyCount = pavilionsResponse.data!.companies;
      pavilionProductCount = pavilionsResponse.data!.products;
      logger.d(pavilionCompanyCount);
      logger.d(pavilionProductCount);
      return pavilionsList;
    } else {
      return [];
    }
  }

  static Future<PavProductsResponse> getPavProducts(
    String pavilionCode,
    int pageNo,
    int index1,
    int index2,
    int maxId,
    searchString,
  ) async {
    final response = await _api.getEventPavilionProducts(
      index1,
      index2,
      maxId,
      pavilionCode,
      pageNo,
      searchString,
    );

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));

    return PavProductsResponse.fromJson(decoded);
  }

  static Future<PavCompaniesResponse> getPavCompanies(
    String pavilionCode,
    int pageNo,
    int index1,
    int index2,
    int maxId,
    searchString,
  ) async {
    final response = await _api.getEventPavilionCompanies(
      index1,
      index2,
      maxId,
      pavilionCode,
      pageNo,
      searchString,
    );

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));

    return PavCompaniesResponse.fromJson(decoded);
  }

  static double get cartTicketTotal {
    double price = 0;

    for (final i in cartTicketList) {
      price = (price + i.itemTotal);
    }

    price = price - onlineDiscount;

    return price;
  }

  static bool get hasDiscountOnAnyTicket {
    if (cartTicketList.any((element) => element.isDiscountAvailable == true)) {
      return true;
    } else {
      return false;
    }
  }

  static double get totalDiscount {
    double price = 0;

    for (final i in cartTicketList) {
      price = price * i.noOfTickets;
    }

    return price;
  }

  static double get onlineDiscount {
    double price = 0;

    for (final i in cartTicketList) {
      price = price + i.totalOnlineDiscount;
    }

    return price;
  }

  static double get originalPrice {
    double price = 0;

    for (final i in cartTicketList) {
      price = price + i.displayTotal;
    }

    return price;
  }

  static bool get haveTicketsInCart {
    if (cartTicketList.any((element) => element.noOfTickets > 0)) {
      return true;
    } else {
      return false;
    }
  }

  static EventDetails get eventDetails {
    if (kEventDetailsResponse?.data!.eventDetails != null) {
      return kEventDetailsResponse!.data!.eventDetails![0];
    } else {
      throw 'Event details null';
    }
  }

  static bool get showExhCatalog {
    final catStartDate = DateTime.parse(
            KisanEvent.eventDetails.catalogueStartDate!.replaceAll('Z', ''))
        .millisecondsSinceEpoch;

    final catEndDate = DateTime.parse(
            KisanEvent.eventDetails.catalogueEndDate!.replaceAll('Z', ''))
        .millisecondsSinceEpoch;

    final currentTime = DateTime.now().millisecondsSinceEpoch;

    if (currentTime >= catStartDate && currentTime <= catEndDate) {
      return true;
    }

    return false;
  }

  static List<EventDays> get eventDays {
    if (kEventDetailsResponse?.data!.eventDays != null) {
      return kEventDetailsResponse!.data!.eventDays!;
    } else {
      throw 'Event days null';
    }
  }

  static Future<Map<String, dynamic>> buyNow() async {
    final response = await _api.initOrder(_orderObject);

    if (response.success == 'true') {
      final options = {
        'key': response.data.razorpayKey,
        'amount': '${response.data.paidAmount}00',
        'currency': 'INR',
        'name': 'KISAN',
        'order_id': response.data.orderId,
        'prefill': {
          'contact': kProfile.phone,
          'email': kProfile.email,
          'name': '${kProfile.firstName} ${kProfile.lastName}'
        },
        'theme': {'color': KisanEvent.eventDetails.eventPrimaryColor},
        'description': 'Selected Ticket Payment'
      };
      return options;
    } else {
      throw 'Error Creating Order';
    }
  }

  static Future<bool> paymentSuccess({
    String? paymentId,
    String? orderId,
    String? signature,
  }) async {
    return await _api.verifyOrder(
      paymentId,
      orderId,
      signature,
    );
  }

  static void paymentFailure({
    int? code,
    String? message,
  }) {
    logger.d('Payment Failure: $code - $message');
  }

  static Future<void> configure({
    required String bearer,
    required String clientId,
    required String clientSecrete,
    required String lang,
    required String source,
    required String razorPayKey,
  }) async {
    _api = RegistrationApis();
    final profileData = await _api.getProfileData(bearer);

    kProfile = KisanProfile(
      firstName: profileData.firstName,
      lastName: profileData.lastName,
      countryCode: profileData.userProfile.countryCode ?? '+91',
      phone: profileData.userProfile.mobile1!,
      state: profileData.userProfile.state!,
      city: profileData.userProfile.city!,
      clientId: clientId,
      clientSecrete: clientSecrete,
      lang: lang,
      source: source,
      token: bearer,
      razorpayKey: razorPayKey,
      email: profileData.email,
      userId: profileData.userProfile.user!,
      image: profileData.userProfile.imageUrl,
      orgName: profileData.userProfile.organisationName,
      whatsAppOpted: profileData.userProfile.whatsappOptInStatus,
      emailSource: profileData.userProfile.emailSource,
      language: profileData.userProfile.language,
    );
  }

  static Future<List<MultiEventData>?> getAllUnassignedMyTickets() async {
    return await _api.getAllUnassignedMyTickets();
  }

  static Future<List<MultiEventData>?> getAllAssignedMyTickets() async {
    return await _api.getAllAssignedMyTickets();
  }

  static Future<List<MultiEventData>?>
      getAllUnassignedMyTicketsOffline() async {
    final ticketString = PrefsUtil.prefs.getString('unassigned_tickets');

    if (ticketString == null) {
      return null;
    }

    final decoded = json.decode(ticketString);
    final obj = MyTicketsResponse.fromJson(decoded);
    return obj.data;
  }

  static Future<List<MultiEventData>?> getAllAssignedMyTicketsOffline() async {
    final ticketString = PrefsUtil.prefs.getString('my_tickets');

    if (ticketString == null) {
      return null;
    }

    final decoded = json.decode(ticketString);
    final obj = MyTicketsResponse.fromJson(decoded);
    return obj.data;
  }

  static List<dynamic>? _getRegistrationFields() {
    if (kEventDetailsInfoResponse!.data!.eventRegistrationFields != null) {
      registrationFieldList.clear();

      for (final i
          in kEventDetailsInfoResponse!.data!.eventRegistrationFields!) {
        registrationFieldList.add(TicketFormField(i));
      }
      return kEventDetailsInfoResponse!.data!.eventRegistrationFields;
    } else {
      return [];
    }
  }

  static Future<bool> isAssignedToMeAgain(
    String formMobileNo,
    int? eventId,
  ) async {
    final t = await KisanEvent.getAllAssignedMyTickets();

    if (t != null) {
      for (final i in t) {
        if (i.eventDetails!.eventId == eventId) {
          if (i.tickets!.any((element) =>
              element.mobile!.contains(formMobileNo) &&
              element.eventId == eventId)) {
            i.tickets!.any((element) => element.ticketType == TicketType.multi
                ? isMultiEntryAssignedForCurrentEvent = true
                : isMultiEntryAssignedForCurrentEvent = false);
            return true;
          }
        }

        return false;
      }
    }
    return false;
  }

  static Future<bool> assignTicket({
    required int ticketCode,
    required String firstName,
    required String lastName,
    required String mobile,
    required String state,
    required String city,
    required String email,
    required String company,
    required String designation,
    required String interest,
    required String? imageUrl,
    required int isAssign,
    required int isPhoneContact,
    required String registerPeopleColumnName,
  }) async {
    return await _api.assignTicket(
      firstName: firstName,
      lastName: lastName,
      mobile: mobile,
      assignedEventDayCode:
          kEventDetailsInfoResponse!.data!.eventDays!.isNotEmpty
              ? kEventDetailsInfoResponse!.data!.eventDays!.first.shortcode
              : '',
      ticketCode: ticketCode,
      state: state,
      city: city,
      email: email,
      company: company,
      designation: designation,
      interest: interest,
      imageUrl: imageUrl,
      isAssign: isAssign,
      isPhoneContact: isPhoneContact,
      registerPeopleColumnName: registerPeopleColumnName,
    );
  }

  static Future<String> uploadFile(
    Uint8List fileBytes,
    int userID,
  ) {
    return _api.uploadFile(
      fileBytes,
      userID,
    );
  }

  static Future<List<MultiEventInviteData>> getAllMultiEventPendingInvitations(
      String eventCode) async {
    return await _api.getAllMultiEventPendingInvitations(eventCode);
  }

  static Future<Tickets> getFreeTicket({
    String? email,
    String? company,
    String? designation,
    String? interest,
    String? registerPeopleColumnName,
  }) async {
    final freeTicketData = await _api.freeRegisterVisitor(
      eventCode: kEventCode,
      eventRegType:
          kEventDetailsInfoResponse!.data!.eventRegisterTypes!.first.code!,
      firstName: kProfile.firstName,
      lastname: kProfile.lastName,
      state: kProfile.state,
      city: kProfile.city,
      email: kProfile.email ?? email,
      company: kProfile.orgName ?? company,
      designation: kProfile.designation ?? designation,
      interest: interest,
      imageUrl: kProfile.image,
      registerPeopleColumnName: registerPeopleColumnName,
    );

    return Tickets.fromJson(freeTicketData['data']['tickets'][0]);
  }

  static Future<Tickets> acceptInvite(
    int inviteCode,
    String eventCode,
  ) async {
    final pendintInvite = await _api.acceptInvite(
      eventCode: eventCode,
      inviteCode: inviteCode,
    );

    return Tickets.fromJson(pendintInvite['data'][0]);
  }

  static Future<List<MultiEventInviteData>> getEventPendingInvitations() async {
    return await _api.getEventPendingInvitations();
  }

  static Future<bool> hasAcceptedInvite() async {
    final t = await KisanEvent.getAllAssignedMyTickets();

    if (t != null) {
      for (final i in t) {
        if (i.eventDetails!.eventId == kEventId) {
          if (i.tickets!.any((element) =>
              element.ticketTypeName == 'Invite' &&
              element.eventId == kEventId)) {
            return true;
          }
        }

        return false;
      }
    }
    return false;
  }

  static Future<List<Records>> getAdsForExhCatalogue([int? pavilionId]) async {
    final response = await _api.getAdsForExhCatalogue(pavilionId);

    if (pavilionId != null) {
      cataloguePavDetailsAdsList.clear();
    } else {
      catalogueAdsList.clear();
    }

    for (final ad in response) {
      final record = Records.fromJson(ad);

      if (pavilionId != null) {
        cataloguePavDetailsAdsList.add(record);
      } else {
        catalogueAdsList.add(record);
      }
    }

    return pavilionId != null ? cataloguePavDetailsAdsList : catalogueAdsList;
  }
}
