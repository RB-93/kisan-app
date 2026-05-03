import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:kisan_lite/helpers/logger.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/event_details.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/init_order_body.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/init_order_response.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/offer_list_response/offer_list_data.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/pending_invites_response.dart';
import 'package:kisan_lite/helpers/prefs_util.dart';

import '../../../../constants.dart';
import '../../../../environments/environment.dart';
import '../../../../routers/router.dart';
import '../../../kisan_register/helper/platform_detect/platform_detect.dart';
import '../../../kisan_register/model/profile_data.dart';
import '../helper/constants.dart';
import '../model/ticket_response.dart';

class RegistrationApis {
  RegistrationApis();

  /// Base url for DEV, QA & PROD server to send and receive API responses.
  String baseUrl = env == Environment.prod
      ? 'id.kisan.in'
      : env == Environment.qa
          ? 'www.id.kisan.co.in'
          : 'id.kisanlab.com';

  /// Method to pass [baseUrl] and [path] to server APIs
  Uri getUrl(String path, [Map<String, dynamic>? queryParamters]) {
    return Uri.https(
      baseUrl,
      path,
      queryParamters,
    );
  }

  /// Future method to get EventDetails response for multi-event ticketing APIs
  Future<EventDetailsResponse> getEventDetails({String? eventAction}) async {
    final body = {
      "event_id": kEventId,
      "app_name": "visitor",
      "action": eventAction,
      'source': PlatformDect.getSource(),
    };

    final header = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${loginInfo.token}',
      'User-Agent': userAgent,
    };

    final response = await http.post(
      getUrl('/visitor/geteventinfo_v1/'),
      body: json.encode(body),
      headers: header,
    );

    final decoded = json.decode(utf8.decode(response.bodyBytes));

    return EventDetailsResponse.fromJson(decoded);
  }

  /// Future method to get EventDetails response by ```kEventCode``` for multi-event ticketing APIs
  Future<EventDetailsResponse> getEventDetailsByEventCode(
      {String? eventAction}) async {
    final body = {
      "event_code": kEventCode,
      "app_name": "visitor",
      "action": eventAction,
      'source': PlatformDect.getSource(),
    };

    final header = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${loginInfo.token}',
      'User-Agent': userAgent,
    };

    final response = await http.post(
      getUrl('/visitor/geteventinfo_v1/'),
      body: json.encode(body),
      headers: header,
    );

    final decoded = json.decode(utf8.decode(response.bodyBytes));

    return EventDetailsResponse.fromJson(decoded);
  }

  Future getPavilions() async {
    final url = (Uri.https(
      baseUrl,
      'visitor/get_event_pavilions',
      {'event_code': kEventCode},
    ));

    try {
      final response = await http.get(url);

      return response;
    } catch (exception) {
      logger.e('Error in getting pavilions response\n$exception');
    }
  }

  Future getEventPavilionProducts(
    int? shuffledIndex1,
    int? shuffledIndex2,
    int? maxId,
    String? pavilionCode,
    int pageNo,
    String? searchString,
  ) async {
    try {
      Map data = {
        "page": pageNo,
        "shuffled_index1": shuffledIndex1,
        "shuffled_index2": shuffledIndex2,
        "max_id": maxId,
        "language_short_code": kProfile.lang,
        "event_code": kEventCode,
        "pavilion_code": pavilionCode,
        "search_string": searchString,
      };

      var body = json.encode(data);
      final header = {
        'Content-Type': 'application/json',
        'Authorization': kProfile.token,
        'User-Agent': userAgent,
      };

      final response = await http.post(
        getUrl('visitor/shuffled_products/'),
        body: body,
        headers: header,
      );

      if (response.statusCode == 200) {
        return response;
      } else {
        return "error";
      }
    } catch (exception) {
      logger.e('Exception in getting event pavilion products\n$exception');
    }
  }

  Future getEventPavilionCompanies(
    int shuffledIndex1,
    int shuffledIndex2,
    int maxId,
    String? pavilionCode,
    int pageNo,
    String? searchString,
  ) async {
    try {
      Map data = {
        "page": pageNo,
        "shuffled_index1": shuffledIndex1,
        "shuffled_index2": shuffledIndex2,
        "max_id": maxId,
        "language_short_code": kProfile.lang,
        "event_code": kEventCode,
        "pavilion_code": pavilionCode,
        "search_string": searchString,
      };

      var body = json.encode(data);
      final header = {
        'Content-Type': 'application/json',
        'Authorization': kProfile.token,
        'User-Agent': userAgent,
      };

      final response = await http.post(
        getUrl('visitor/shuffled_companies/'),
        body: body,
        headers: header,
      );

      if (response.statusCode == 200) {
        return response;
      } else {
        return "error";
      }
    } catch (exception) {
      logger.e('Exception in getting event oavilion companies\n$exception');
    }
  }

  Future<InitOrderResponse> initOrder(InitOrderBody data) async {
    final header = {
      'Content-Type': 'application/json',
      'Authorization': kProfile.token,
      'User-Agent': userAgent,
    };

    final body = json.encode(data.toJson());

    final response = await http.post(
      getUrl('/visitor/initiate_ticket_order_v2/'),
      headers: header,
      body: body,
    );

    final decoded = json.decode(utf8.decode(response.bodyBytes));

    return InitOrderResponse.fromJson(decoded);
  }

  Future<bool> verifyOrder(
    String? paymentId,
    String? orderId,
    String? signature,
  ) async {
    final header = {
      'Content-Type': 'application/json',
      'Authorization': kProfile.token,
      'User-Agent': userAgent,
    };
    final body = json.encode({
      "razorpay_payment_id": paymentId,
      "razorpay_order_id": orderId,
      "razorpay_signature": signature,
      "event_code": kEventCode,
    });
    final response = await http.post(
      getUrl('/visitor/verify_ticket_order_v1/'),
      body: body,
      headers: header,
    );

    final decoded = json.decode(utf8.decode(response.bodyBytes));

    if (response.statusCode == 200) {
      if (decoded['success'] == "true") {
        return true;
      }
      return false;
    } else {
      return false;
    }
  }

  Future getUnassignedTickets(String eventCode) async {
    final header = {
      'Content-Type': 'application/json',
      'Authorization': kProfile.token,
    };
    final body = json.encode({
      "event_code": eventCode,
      "client_id": kProfile.clientId,
      "client_secret": kProfile.clientSecrete,
      "assigned": 0,
    });

    final response = await http.post(
      getUrl('/visitor/my_tickets_v1/'),
      body: body,
      headers: header,
    );

    final decoded = json.decode(utf8.decode(response.bodyBytes));

    final obj = MyTicketsResponse.fromJson(decoded);

    return obj.data;
  }

  Future<ProfileData> getProfileData(String bearer) async {
    final header = {
      'Content-Type': 'application/json',
      'Authorization': bearer,
      'User-Agent': userAgent,
    };

    final response = await http.get(
      getUrl('/profiles/'),
      headers: header,
    );

    final decoded = json.decode(utf8.decode(response.bodyBytes));

    return ProfileData.fromJson(decoded);
  }

  Future<List<MultiEventData>?> getAllUnassignedMyTickets() async {
    final header = {
      'Content-Type': 'application/json',
      'Authorization': kProfile.token,
      'User-Agent': userAgent,
    };

    final body = json.encode({'assigned': 0});

    final response = await http.post(
      getUrl('/visitor/my_tickets_v1/'),
      headers: header,
      body: body,
    );

    try {
      final decoded = json.decode(utf8.decode(response.bodyBytes));

      PrefsUtil.prefs.setString('unassigned_tickets', json.encode(decoded));

      final obj = MyTicketsResponse.fromJson(decoded);

      return obj.data;
    } catch (e) {
      if (e is http.ClientException) {
        logger.e('Client Exception');
      }
      rethrow;
    }
  }

  Future<List<MultiEventData>?> getAllAssignedMyTickets() async {
    final header = {
      'Content-Type': 'application/json',
      'Authorization': kProfile.token,
      'User-Agent': userAgent,
    };

    final body = json.encode({
      'assigned': 1,
    });

    try {
      final response = await http.post(
        getUrl('/visitor/my_tickets_v1/'),
        headers: header,
        body: body,
      );

      final decoded = json.decode(utf8.decode(response.bodyBytes));

      PrefsUtil.prefs.setString('my_tickets', json.encode(decoded));

      final obj = MyTicketsResponse.fromJson(decoded);

      return obj.data;
    } catch (e) {
      logger.e('Other Exception\n$e');
      if (e is http.ClientException) {
        logger.e('Client Exception');
      }
      rethrow;
    }
  }

  Future assignTicket({
    required String firstName,
    required String lastName,
    required String mobile,
    required assignedEventDayCode,
    required int ticketCode,
    required String state,
    required String city,
    required String email,
    required String company,
    required String designation,
    required String interest,
    String? imageUrl,
    required int isAssign,
    required int isPhoneContact,
    String? registerPeopleColumnName,
  }) async {
    final header = {
      'Content-Type': 'application/json',
      'Authorization': kProfile.token,
      'User-Agent': userAgent,
    };

    Map<dynamic, dynamic> objectToAssign = {
      "event_code": kEventCode,
      "client_id": kProfile.clientId,
      "ticket_code": ticketCode,
      "is_assign": isAssign,
      "first_name": firstName,
      "last_name": lastName,
      "image_url": imageUrl,
      "mobile": mobile,
      "email": email,
      "company_name": company,
      "designation": designation,
      "interest": interest,
      "is_phone_contact": isPhoneContact,
      "country_code": "+91",
      "assigned_event_day_code": assignedEventDayCode,
      "state": state,
      "city": city,
      "source": kProfile.source,
      (registerPeopleColumnName != null &&
              registerPeopleColumnName != "email" &&
              registerPeopleColumnName != "company_name" &&
              registerPeopleColumnName != "designation" &&
              registerPeopleColumnName != "interest")
          ? registerPeopleColumnName
          : "": (registerPeopleColumnName != null &&
              registerPeopleColumnName != "email" &&
              registerPeopleColumnName != "company_name" &&
              registerPeopleColumnName != "designation" &&
              registerPeopleColumnName != "interest")
          ? interest
          : null,
    };

    final body = json.encode(objectToAssign);

    final response = await http.post(
      getUrl('/visitor/update_ticket_v1/'),
      body: body,
      headers: header,
    );

    final decoded = json.decode(utf8.decode(response.bodyBytes));

    if (decoded['success'] == 'true') {
      return true;
    } else {
      return false;
    }
  }

  Future<String> uploadFile(
    Uint8List fileBytes,
    int userID,
  ) async {
    var url = Uri.parse(
        "$apiUrl/upload_file/+?client_secret={{${kProfile.clientSecrete}}&type=image&get_color=0&create_bigthumb=0&create_smallthumb=0&user_id=$userID&dist=event_tickets");

    var header = {'User-Agent': userAgent};

    final request = http.MultipartRequest(
      "POST",
      url,
    );
    request.headers.addAll(header);

    request.files.add(http.MultipartFile.fromBytes(
      'file',
      fileBytes,
      filename: 'profile.png',
    ));

    final streamResponse = await request.send();

    final dataString = await streamResponse.stream.bytesToString();

    final data = json.decode(dataString);

    if (data['success'] == "true") {
      return data['data']['fileUrl'];
    } else {
      throw 'File Upload Error';
    }
  }

  Future getAllMultiEventPendingInvitations(String eventCode) async {
    final header = {
      'Content-Type': 'application/json',
      'Authorization': kProfile.token,
      'User-Agent': userAgent,
    };

    final response = await http.post(
      getUrl('/visitor/my_active_event_pending_invitations//'),
      headers: header,
    );

    final decoded = json.decode(response.body);

    final obj = PendingInvitesResponse.fromJson(decoded);

    return obj.pendingInviteData;
  }

  Future<Map<String, dynamic>> freeRegisterVisitor({
    required String eventCode,
    required String eventRegType,
    required String firstName,
    required String lastname,
    required String state,
    required String city,
    required String? email,
    String? company,
    String? designation,
    String? interest,
    required String? imageUrl,
    String? registerPeopleColumnName,
  }) async {
    final header = {
      'Content-Type': 'application/json',
      'Authorization': kProfile.token,
      'User-Agent': userAgent,
    };

    final body = json.encode({
      "event_code": eventCode,
      'source': source,
      "event_register_type_code": eventRegType,
      "first_name": firstName,
      "last_name": lastname,
      "state": state,
      "city": city,
      "email": email,
      "company_name": company,
      "designation": designation,
      "interest": interest,
      "image_url": imageUrl,
      (registerPeopleColumnName != null &&
              registerPeopleColumnName != "email" &&
              registerPeopleColumnName != "company_name" &&
              registerPeopleColumnName != "designation" &&
              registerPeopleColumnName != "interest")
          ? registerPeopleColumnName
          : "": (registerPeopleColumnName != null &&
              registerPeopleColumnName != "email" &&
              registerPeopleColumnName != "company_name" &&
              registerPeopleColumnName != "designation" &&
              registerPeopleColumnName != "interest")
          ? interest
          : null,
    });

    final response = await http.post(
      getUrl('/visitor/free_register_visitor/'),
      headers: header,
      body: body,
    );

    if (response.statusCode == 200) {
      final decoded = json.decode(utf8.decode(response.bodyBytes));
      return decoded;
    } else {
      throw 'Free Register error';
    }
  }

  Future<Map<String, dynamic>> acceptInvite(
      {required String eventCode, required int inviteCode}) async {
    final header = {
      'Content-Type': 'application/json',
      'Authorization': kProfile.token,
      'User-Agent': userAgent,
    };

    final body = json.encode({
      "event_code": eventCode,
      "client_id": kProfile.clientId,
      "invitation_code": inviteCode,
      'source': source,
      "lang": kProfile.lang,
    });

    final response = await http.post(
      getUrl('/visitor/accept_ticket_invitation_v1/'),
      headers: header,
      body: body,
    );

    if (response.statusCode == 200) {
      final decoded = json.decode(utf8.decode(response.bodyBytes));
      return decoded;
    } else {
      throw 'Accept Invite error';
    }
  }

  Future getEventPendingInvitations() async {
    final header = {
      'Content-Type': 'application/json',
      'Authorization': kProfile.token,
      'User-Agent': userAgent,
    };
    final body = json.encode({"event_code": kEventCode});

    final response = await http.post(
      getUrl('/visitor/get_event_pending_invitations/'),
      body: body,
      headers: header,
    );

    final decoded = json.decode(response.body);

    final obj = PendingInvitesResponse.fromJson(decoded);

    return obj.pendingInviteData;
  }

  Future<List> getAdsForExhCatalogue(int? pavilionId) async {
    final header = {
      'Content-Type': 'application/json',
      'User-Agent': userAgent,
    };

    final body = json.encode({
      "event_id": "$kEventId",
      "ad_position": "topslider",
      "ad_screen": "digital_catalogue",
      "pavilionid": pavilionId
    });

    final response = await http.post(
      getUrl('administrator/getadlist/'),
      headers: header,
      body: body,
    );

    if (response.statusCode == 200) {
      final decoded = json.decode(utf8.decode(response.bodyBytes));
      return decoded['data']['records'];
    } else {
      throw 'Could not get Catalogue Ads with event_id $kEventId';
    }
  }

  Future<OfferListData?> getOfferList() async {
    final header = {
      'Content-Type': 'application/json',
      'Authorization': kProfile.token,
      'User-Agent': userAgent,
    };

    final queryParameters = {"eventcode": kEventCode};

    final response = await http.get(
      getUrl(
        'vreg/api/offers/',
        queryParameters,
      ),
      headers: header,
    );

    if (response.statusCode == 200) {
      final decoded = json.decode(utf8.decode(response.bodyBytes));

      final obj = OfferListData.fromJson(decoded);

      return obj;
    } else {
      logger.e('Could not get OfferList for event_id $kEventId');
      return null;
    }
  }

  Future<Map<String, dynamic>> optInOffer(String? offerId) async {
    final header = {
      'Content-Type': 'application/json',
      'Authorization': kProfile.token,
      'User-Agent': userAgent,
    };

    final body = {
      "offer_id": offerId,
      "offer_source": source,
    };

    final response = await http.post(
      getUrl('vreg/api/offer/optin/'),
      headers: header,
      body: json.encode(body),
    );

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);

      return decoded;
    } else {
      throw 'Could not process optin-offer API';
    }
  }
}
