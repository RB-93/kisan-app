import 'dart:convert';
import 'dart:developer';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:kisan_lite/constants.dart';

import 'package:kisan_lite/environments/environment.dart';

import 'package:kisan_lite/helpers/logger.dart';
import 'package:kisan_lite/routers/router.dart';

import '../helpers/multi_event/kisan_register/helper/constants.dart';
import '../model/local.dart';

class ApiService {
  Map<String, dynamic> _decode(String data) {
    return json.decode(data);
  }

  dynamic _utfdecode(List<int> data) {
    return jsonDecode(utf8.decode(data));
  }

  Future<http.Response> _getResponse(
    String endpoint, {
    bool bearer = true,
    required Map<String, dynamic> body,
  }) async {
    final url = '$apiUrl/$endpoint';

    Map<String, String> header = {
      'Content-Type': 'application/json',
      'User-Agent': userAgent,
    };

    if (bearer) {
      header['Authorization'] = 'Bearer ${loginInfo.token!}';
    }

    return await http.post(
      Uri.parse(url),
      headers: header,
      body: json.encode(body),
    );
  }

  Future<http.Response> _gResponse(
    String endpoint, {
    bool bearer = true,
  }) async {
    final url = '$apiUrl/$endpoint';

    Map<String, String> header = {
      'Content-Type': 'application/json',
      'User-Agent': userAgent,
    };

    if (bearer) {
      header['Authorization'] = 'Bearer ${loginInfo.token!}';
    }

    return await http.get(
      Uri.parse(url),
      headers: header,
    );
  }

  Future<List<Local>> getLanguageKeys() async {
    const url = '$apiUrl/visitor/getlanguagekeys';

    final List<Local> localsList = [];

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final decoded = json.decode(utf8.decode(response.bodyBytes));

      for (final l in decoded['data']) {
        localsList.add(Local.fromJson(l));
      }
      return localsList;
    } else {
      throw 'Error getting locals';
    }
  }

  Future<Map<String, dynamic>> loginWithPhone({
    required String mobile,
    required String hash,
    required bool sendOnWhatsapp,
  }) async {
    final response = await _getResponse(
      'profiles/send_custom_otp_mobile/',
      body: {
        "client_id": clientId,
        "mobile": '+91$mobile',
        "source": source,
        "account_type": 1,
        "mode": sendOnWhatsapp ? 'whatsapp' : "sms",
        "method": sendOnWhatsapp ? "OPT_IN" : 'OPT_OUT',
        "country_code": "+91",
        "country": "India",
        "app_hash": hash,
      },
      bearer: false,
    );

    if (response.statusCode == 200) {
      return _decode(response.body);
    } else {
      throw 'Could not login : ${response.statusCode}';
    }
  }

  Future<Map<String, dynamic>> verifyToken(
    String vtoken,
    String otp,
  ) async {
    final response = await _getResponse(
      'api-token-custom-otp-auth/',
      body: {
        "client_id": clientId,
        "verification_token": vtoken,
        "verification_code": otp,
        "source": source,
        "account_type": 1,
      },
      bearer: false,
    );

    if (response.statusCode == 200) {
      return _decode(response.body);
    } else {
      throw 'Could not verify: ${response.statusCode} ${response.body}';
    }
  }

  Future<Map<String, dynamic>> sendMobileOTP({
    required String mobile,
    required String hash,
    required bool sendOnWhatsapp,
  }) async {
    final response = await _getResponse(
      'profiles/user_verify_sent_otp/',
      body: {
        "client_id": clientId,
        "mobile": '+91$mobile',
        "source": source,
        "mode": sendOnWhatsapp ? 'whatsapp' : "sms",
        "method": sendOnWhatsapp ? "OPT_IN" : 'OPT_OUT',
        "app_hash": hash,
      },
    );

    if (response.statusCode == 200) {
      return _decode(response.body);
    } else {
      throw 'Could not login : ${response.statusCode}';
    }
  }

  Future<Map<String, dynamic>> validateMobileOtp(
    String vtoken,
    String otp,
  ) async {
    final response = await _getResponse(
      'profiles/user_verify_validate_otp/',
      body: {
        "client_id": clientId,
        "verification_token": vtoken,
        "verification_code": otp,
        "source": source,
      },
    );

    if (response.statusCode == 200) {
      return _decode(response.body);
    } else {
      throw 'Could not verify: ${response.statusCode} ${response.body}';
    }
  }

  Future<Map<String, dynamic>> deleteUserAccount(String deleteReason) async {
    final response = await _getResponse(
      'profiles/delete_user_log/',
      body: {"delete_reason": deleteReason},
    );

    if (response.statusCode == 200) {
      return _decode(response.body);
    } else {
      throw 'Could not delete user account: ${response.statusCode} ${response.body}';
    }
  }

  Future<Map<String, dynamic>> register({
    required String firstName,
    required String lastName,
    required String city,
    required String state,
    required String registrationId,
    String? latitute,
    String? longitude,
    required String? email,
    required String? emailSource,
    required String? imageUrl,
  }) async {
    final Map<String, dynamic> body = {
      "client_id": clientId,
      "first_name": firstName,
      "last_name": lastName,
      "city": city,
      "state": state,
      "longitude": longitude,
      "latitude": latitute,
      "login_type": 'otp',
      "registration_id": registrationId,
      "reg_type": "mobile",
      "language": languageSelected,
    };

    if (email != null && email.isNotEmpty) {
      body['email'] = email;
      body['email_source'] = emailSource;

      if (emailSource == 'google') {
        body['reg_type'] = 'google';
        body['mark_email_verified'] = true;
      }
    }

    if (imageUrl != null && imageUrl.isNotEmpty) {
      body['image_url'] = imageUrl;
      body['image_smallthumb_url'] = imageUrl;
      body['image_bigthumb_url'] = imageUrl;
    }

    final response = await _getResponse(
      'register/',
      body: body,
      bearer: false,
    );

    if (response.statusCode == 200) {
      final decoded = _utfdecode(response.bodyBytes);

      return decoded;
    } else {
      throw 'Could not register user';
    }
  }

  Future<Map<String, dynamic>> loginWithGoogle(
      {required String googleId}) async {
    final response = await _getResponse(
      'api-token-google-auth/',
      body: {
        "client_id": clientId,
        "source": source,
        "account_type": 1,
        "google_id_token": googleId,
        "fcm_id": fcmToken,
      },
      bearer: false,
    );

    if (response.statusCode == 200) {
      return _decode(response.body);
    } else {
      throw 'Could not login with google : ${response.statusCode}';
    }
  }

  /// New App Start
  Future<Map<String, dynamic>> getAppStart(String fcmId) async {
    final response = await _getResponse(
      'api_app_start/v1.1/',
      body: {"fcm_id": fcmId},
    );
    if (response.statusCode == 200) {
      final decoded = _utfdecode(response.bodyBytes);

      return decoded;
    } else {
      logger.i("==== app start with fcm : ${response.body}");
      throw 'Could not get appStart';
    }
  }

  Future<Map<String, dynamic>> getProfile() async {
    final url = Uri.parse('$apiUrl/profiles');

    final header = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${loginInfo.token!}',
      'User-Agent': userAgent,
    };

    final response = await http.get(url, headers: header);

    if (response.statusCode == 200) {
      final decoded = _utfdecode(response.bodyBytes);

      return decoded;
    } else {
      logger.i("===== get profile issue : ${response.body}");
      throw 'Could not get profile';
    }
  }

  /// Home Screen
  Future<Map<String, dynamic>> newlyAddedProducts() async {
    final response = await _getResponse(
      'visitor/newly_added_products',
      body: {
        "page": 1,
        "order_column": "created_datetime",
        "order_by": "DESC",
        "featured": 0,
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get newly added products';
    }
  }

  Future<Map<String, dynamic>> featuredProducts() async {
    final response = await _getResponse(
      '/visitor/shuffled_products/',
      body: {
        "page": 1,
        "featured": 1,
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get featured products';
    }
  }

  Future<Map<String, dynamic>> searchProducts(
    int pageNo,
    String searchString,
  ) async {
    final response = await _getResponse(
      'visitor/products',
      body: {
        "page": pageNo,
        "search_string": searchString,
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get products';
    }
  }

  Future<Map<String, dynamic>> searchCompanies(
    int pageNo,
    String searchString,
  ) async {
    final response = await _getResponse(
      'visitor/companies',
      body: {
        "page": pageNo,
        "search_string": searchString,
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get companies';
    }
  }

  Future<Map<String, dynamic>> newlyAddedBrands() async {
    final response = await _getResponse(
      'visitor/companies',
      body: {
        "search_string ": "",
        "page": 1,
        "order_column": "created_on",
        "order_by": "DESC",
        "featured": 0,
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get newly added companies';
    }
  }

  Future<Map<String, dynamic>> productDetails(int productId) async {
    final response = await _getResponse(
      'visitor/get_product_details/',
      body: {"product_id": productId},
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get product details';
    }
  }

  Future<Map<String, dynamic>> featuredBrands() async {
    final response = await _getResponse(
      'visitor/shuffled_companies',
      body: {
        "search_string": "",
        "page": 1,
        "featured": 1,
        "shuffled_index1": 0,
        "shuffled_index2": 0,
        "max_id": 0,
        "language_short_code": "en",
      },
    );
    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get featured brands';
    }
  }

  Future<Map<String, dynamic>> getProductsBySubCategory(
    int categoryId,
    int pageNo,
    int index1,
    int index2,
    int maxId,
  ) async {
    final response = await _getResponse(
      'visitor/shuffled_products',
      body: {
        "category": [categoryId],
        "page": pageNo,
        "shuffled_index1": index1,
        "shuffled_index2": index2,
        "max_id": maxId,
        "language_short_code": 'en',
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get products by Sub Category';
    }
  }

  Future<Map<String, dynamic>> moreProductsFromSameCompany(
    int companyId,
    int productIdToSkip,
  ) async {
    final data = {
      "page": 1,
      "search_string": "",
      "user_id": companyId,
      "skip_product_id": productIdToSkip,
      "order_column": "created_datetime",
      "order_by": "DESC",
      "language_short_code": "en",
    };

    final response = await _getResponse(
      'visitor/shuffled_products',
      body: data,
    );

    final decoded = _utfdecode(response.bodyBytes);

    return decoded;
  }

  Future<Map<String, dynamic>> getSimilarProducts(
    List<int> categoryIds,
    int productIdToSkip,
  ) async {
    final body = {
      "category": categoryIds,
      "search_string": "",
      "page": 1,
      "order_column": "created_datetime",
      "skip_product_id": productIdToSkip,
      "order_by": "DESC",
      "language_short_code": "en",
    };

    final response = await _getResponse(
      'visitor/shuffled_products',
      body: body,
    );

    final decoded = _utfdecode(response.bodyBytes);

    return decoded;
  }

  Future<Map<String, dynamic>> getCompaniesBySubCategory(
    int categoryId,
    int pageNo,
    int index1,
    int index2,
    int maxId,
  ) async {
    final response = await _getResponse(
      'visitor/shuffled_companies/',
      body: {
        "category": [categoryId],
        "page": pageNo,
        "shuffled_index1": index1,
        "shuffled_index2": index2,
        "max_id": maxId,
        "language_short_code": 'en',
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get companies by Sub Category';
    }
  }

  Future<Map<String, dynamic>> allCompanies() async {
    final response = await _getResponse(
      'visitor/shuffled_companies',
      body: {
        "search_string": "",
        "page": 1,
        "shuffled_index1": 0,
        "shuffled_index2": 0,
        "max_id": 0,
        "language_short_code": "en",
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get all companies';
    }
  }

  Future<Map<String, dynamic>> companyDetails(int compnayId) async {
    final response = await _getResponse(
      'visitor/get_company',
      body: {
        "company_id": compnayId.toString(),
        "language_short_code": 'en',
        "eventcode": eventCode,
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get company details';
    }
  }

  Future<Map<String, dynamic>> getRepresentatives(int compnayId) async {
    final response = await _getResponse(
      'visitor/representative/',
      body: {"company_id": compnayId.toString()},
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get representatives';
    }
  }

  Future<Map<String, dynamic>> sendCallbackRequest({
    required int companyId,
    required int? productId,
    required int userId,
  }) async {
    final response = await _getResponse(
      'exhibitor/activity/',
      body: {
        "activity_by_user_type": "visitor",
        "activity_by_userid": userId,
        "activity_code":
            productId == null ? "connect_profile" : 'connect_product',
        "activity_for_item_id": productId ?? companyId,
        "activity_for_user_type": "organization",
        "activity_for_userid": companyId,
        // todo : remove this field
        "eventcode": eventCode,
        "field1": "request call",
        "for": productId == null ? 'company' : 'product',
        "source": source,
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not send callback request';
    }
  }

  Future<Map<String, dynamic>> sendIndividualRequest({
    required int? productId,
    required int companyId,
    required int exhId,
    required int userId,
    required String action,
  }) async {
    final response = await _getResponse(
      'exhibitor/activity/',
      body: {
        "activity_by_user_type": "visitor",
        "activity_by_userid": userId,
        "activity_code":
            productId == null ? 'connect_profile' : "connect_product",
        "activity_for_item_id": productId ?? companyId,
        "activity_for_user_type": "visitor",
        "activity_for_userid": exhId,
        "eventcode": eventCode,
        "field1": action,
        "for": productId == null ? "company" : 'product',
        "source": source,
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not send callback request';
    }
  }

  Future<Map<String, dynamic>> sendMeetingRequest({
    required int companyId,
    required int productId,
    required int userId,
    String orgName = '',
    String interest = '',
    String message = '',
  }) async {
    final response = await _getResponse(
      'exhibitor/activity/',
      body: {
        "eventcode": kEventCode,
        "activity_for_item_id": companyId,
        "for": "company",
        "activity_by_userid": userId,
        "activity_for_userid": companyId,
        "activity_for_user_type": "exhibitor",
        "activity_code": "event_meeting_request",
        "source": source,
        "activity_by_user_type": "visitor",
        "message": message,
        "interest": interest,
        "org_name": orgName,
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Error send meeting request';
    }
  }

  Future<Map<String, dynamic>> featuredWebinars(int userId) async {
    final response = await _getResponse(
      'samvaad/eventlist/',
      body: {
        "source": source,
        "account_type": 1,
        "user_id": userId,
        "my_account": 0,
        "type": "published,live",
        "search_string": '',
        "page": 1,
        "featured": 1,
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get featured webinars';
    }
  }

  Future<Map<String, dynamic>> upcomingWebinars(int userId) async {
    final response = await _getResponse(
      'samvaad/eventlist/',
      body: {
        "source": source,
        "account_type": 1,
        "user_id": userId,
        "my_account": 0,
        "type": "published,live",
        "search_string": '',
        "page": 1,
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get upcoming webinars';
    }
  }

  Future<Map<String, dynamic>> getPavilions(String languageShortCode) async {
    final response = await _gResponse(
        'visitor/pavilions?language_short_code=$languageShortCode');

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get pavilions list';
    }
  }

  Future<Map<String, dynamic>> getSubcategory(int id) async {
    final response = await _getResponse(
      'visitor/pavilion_category/',
      body: {"pavilion_id": id},
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes)['data'];
    } else {
      throw 'Could not get sub category with id $id';
    }
  }

  Future<List> getAdsForSubcategory(int id) async {
    final response = await _getResponse(
      'administrator/getadlist/',
      body: {
        "ad_position": "topslider",
        "ad_screen": "pavilion_details",
        "pavilionid": id,
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes)['data']['records'];
    } else {
      throw 'Could not get sub category with id $id';
    }
  }

  Future<dynamic> getActivities(int pageNo, String searchString) async {
    final response = await _getResponse(
      'exhibitor/get_activity/',
      body: {
        "page": pageNo,
        "search_string": searchString,
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get activity list';
    }
  }

  Future<Map<String, dynamic>> getNotification(
      {required int currentPage}) async {
    final response = await _getResponse(
      'samvaad/getnotifications/',
      body: {
        "currentpage": currentPage,
        "pagesize": 10,
        "source": source,
      },
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes)['data'];
    } else {
      throw 'Could not get notification list';
    }
  }

  Future<bool> notificationTapped(String notificationId) async {
    final response = await _getResponse(
      'samvaad/notificationtapped/',
      body: {
        "notification_id": notificationId,
        "source": source,
      },
    );

    if (response.statusCode == 200) {
      if (_utfdecode(response.bodyBytes)['success'] == "true") {
        return true;
      } else {
        return false;
      }
    } else {
      throw 'Could not get notification list';
    }
  }

  Future<bool> updateProfile({
    required String fName,
    required String lName,
    required String city,
    required String state,
    required bool optInWhatsapp,
    required String? email,
    required String? emailSource,
    required String? imageUrl,
  }) async {
    Map<String, String> header = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${loginInfo.token!}',
      'User-Agent': userAgent,
    };
    Map<String, Map<String, dynamic>> body = {
      "user_details": {
        "first_name": fName,
        "last_name": lName,
        "email": email,
      },
      "user_profile": {
        "email": email,
        "city": city,
        "state": state,
        "language": languageSelected,
      },
      "notification_consent": {
        "method": optInWhatsapp ? "OPT_IN" : 'OPT_OUT',
        "source": source,
        "mode": "whatsapp",
      }
    };

    if (emailSource != null) {
      body['user_profile']!['email_source'] = emailSource;
      body['user_profile']!['is_email_verified'] =
          emailSource == 'google' ? true : false;
    }

    if (imageUrl != null && imageUrl.isNotEmpty) {
      body['user_profile']!['image_url'] = imageUrl;
      body['user_profile']!['image_smallthumb_url'] = imageUrl;
      body['user_profile']!['image_bigthumb_url'] = imageUrl;
    }
    final respone = await http.put(
      Uri.parse(
        '$apiUrl/profiles/',
      ),
      body: json.encode(body),
      headers: header,
    );

    logger.i(body);

    if (respone.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }

  Future<String> uploadFile(Uint8List fileBytes, int userID) async {
    var url = Uri.parse(
        "$apiUrl/upload_file/+?client_id={{$clientId}}&client_secret={{$clientSecret}}&type=image&get_color=0&create_bigthumb=0&create_smallthumb=0&user_id=$userID&dist=event_tickets");
    final request = http.MultipartRequest(
      "POST",
      url,
    );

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
      logger.e('Error in uploading file\n$data');
      throw 'File Upload Error';
    }
  }

  Future<String?> updateProfilePic({required String filepath}) async {
    try {
      final formData =
          FormData.fromMap({'myfile': await MultipartFile.fromFile(filepath)});

      const path = '$apiUrl/image_upload/';
      final dio = Dio();
      final response = await dio.post(
        path,
        data: formData,
        options: Options(headers: {
          'Authorization': 'Bearer ${loginInfo.token!}',
          'User-Agent': userAgent,
        }),
      );

      if (response.statusCode == 200 && response.data['response_code'] == 0) {
        final url = response.data['data']['image_url'];

        return url;
      } else {
        return null;
      }
    } catch (e, s) {
      log('Image Error $e');
      log('Image Stack $s');
      return null;
    }
  }

  Future<Map<String, dynamic>> likeDislikeProduct(
    int userId,
    int companyId,
    int productId,
  ) async {
    final body = {
      "activity_by_user_type": "visitor",
      "activity_by_userid": userId,
      "activity_code": "like_product",
      "activity_for_item_id": productId,
      "activity_for_user_type": "visitor",
      "activity_for_userid": companyId,
      "eventcode": genericEventCode,
      "field1": "",
      "for": "product",
      "source": source,
    };

    final response = await _getResponse(
      'exhibitor/activity/',
      body: body,
    );

    if (response.statusCode == 200) {
      return _decode(response.body);
    } else {
      throw 'Could not like/dislike product';
    }
  }

  Future<Map<String, dynamic>> likeDislikeCompany(
    int userId,
    int companyId,
  ) async {
    final body = {
      "activity_by_user_type": "visitor",
      "activity_by_userid": userId,
      "activity_code": "like_profile",
      "activity_for_item_id": companyId,
      "activity_for_user_type": "visitor",
      "activity_for_userid": companyId,
      "eventcode": genericEventCode,
      "field1": "",
      "for": "company",
      "source": source,
    };

    final response = await _getResponse(
      'exhibitor/activity/',
      body: body,
    );

    if (response.statusCode == 200) {
      return _decode(response.body);
    } else {
      throw 'Could not like/dislike company';
    }
  }

  Future<Map<String, dynamic>> getFavProducts({required int pageNo}) async {
    final body = {
      "page": pageNo,
      "order_column": "created_datetime",
      "order_by": "DESC",
      "is_favourite": 1,
    };

    final response = await _getResponse(
      'visitor/products',
      body: body,
    );

    if (response.statusCode == 200) {
      return _decode(response.body);
    } else {
      throw 'Getting fav product error';
    }
  }

  Future<Map<String, dynamic>> getFavCompanies({required int pageNo}) async {
    final body = {
      "page": pageNo,
      "is_favourite": 1,
    };

    final response = await _getResponse(
      'visitor/companies',
      body: body,
    );

    if (response.statusCode == 200) {
      return _decode(response.body);
    } else {
      throw 'Getting fav companies error';
    }
  }

  Future<List> getTopAds() async {
    final url = Uri.parse('$apiUrl/administrator/getadlist/');

    final pesponse = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${loginInfo.token!}',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "ad_position": "topslider",
        "ad_screen": "logged_home",
      }),
    );

    if (pesponse.statusCode == 200) {
      return _utfdecode(pesponse.bodyBytes)['data']['records'];
    } else {
      throw 'Could not get notification list';
    }
  }

  Future<List> getHomeAds() async {
    final url = Uri.parse('$apiUrl/administrator/getadlist/');

    final pesponse = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${loginInfo.token!}'
      },
      body: jsonEncode({
        "ad_position": "top,middle,bottom",
        "ad_screen": "logged_home",
        "User-Agent": userAgent,
      }),
    );

    if (pesponse.statusCode == 200) {
      return _utfdecode(pesponse.bodyBytes)['data']['records'];
    } else {
      throw 'Could not get notification list';
    }
  }

  Future<bool> download({
    required String downloadUrl,
    required String downloadPath,
  }) async {
    try {
      await Dio().download(
        downloadUrl,
        downloadPath,
      );
      return true;
    } catch (e, s) {
      logger.e(
        'Download failed',
        error: e,
        stackTrace: s,
      );

      return false;
    }
  }

  Future<String?> getMembership(String razorpayPlanId) async {
    final response = await _getResponse(
      'accounts/user/subscribe/',
      body: {"plan_id": razorpayPlanId},
    );
    logger.i('Razorpay Plan Id : $razorpayID');

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);

      logger.d('Subscribe Decoded $decoded');
      final subid =
          decoded['data']['subscription_details']['razorpay_subscription_id'];

      logger.i('Razorpay Sub Id : $subid');

      return subid;
    }
    return null;
  }

  Future<bool> verifySubscripition({
    required String paymentId,
    required String subscribtionId,
    required String signature,
  }) async {
    final response = await _getResponse(
      'accounts/user/verify_subscription_payment/',
      body: {
        "razorpay_payment_id": paymentId,
        "razorpay_subscription_id": subscribtionId,
        "razorpay_signature": signature,
        "org_logo": "",
        "org_name": "Razorpay Software Private Ltd",
        "checkout_logo": "",
        "custom_branding": false,
      },
    );

    logger.i('Request  body : ${{
      "razorpay_payment_id": paymentId,
      "razorpay_subscription_id": subscribtionId,
      "razorpay_signature": signature,
      "org_logo": "",
      "org_name": "Razorpay Software Private Ltd",
      "checkout_logo": "",
      "custom_branding": false,
    }}');

    logger.i('Response body : ${response.body}');

    if (response.statusCode == 200) {
      return true;
    }

    return false;
  }

  Future productVisited({
    required int userId,
    required int productId,
    required int companyId,
  }) async {
    final response = await _getResponse(
      'exhibitor/activity/',
      body: {
        "activity_by_user_type": "visitor",
        "activity_by_userid": userId,
        "activity_code": "visit_product",
        "activity_for_item_id": productId,
        "activity_for_user_type": "visitor",
        "activity_for_userid": companyId,
        "eventcode": eventCode,
        "for": "product",
        "source": source,
      },
    );

    return response;
  }

  Future companyVisited({
    required int userId,
    required int companyId,
  }) async {
    final response = await _getResponse(
      'exhibitor/activity/',
      body: {
        "activity_by_user_type": "visitor",
        "activity_by_userid": userId,
        "activity_code": "visit_profile",
        "activity_for_item_id": companyId,
        "activity_for_user_type": "visitor",
        "activity_for_userid": companyId,
        "eventcode": eventCode,
        "for": "company",
        "source": source,
      },
    );

    return response;
  }

  Future<Map<String, dynamic>> getTokenFromWhatsappId(
      {required String waId}) async {
    final response = await _getResponse(
      'api-token-otpless-auth-v1/',
      bearer: false,
      body: {
        "client_id": clientId,
        "waid": waId,
        "source": source,
        "account_type": 1,
        "fcm_id": fcmToken,
      },
    );

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      return decoded;
    } else {
      throw 'Could not login with whatsapp';
    }
  }

  Future<Map<String, dynamic>> getWebinarList({
    String minScheduledDate = '',
    String maxScheduledDate = '',
    String? language = '',
    String? category = '',
    String searchString = '',
    int pageKey = 1,
  }) async {
    final url = Uri.parse('$apiUrl/samvaad/eventlist/');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${loginInfo.token!}',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "source": source,
        "account_type": 1,
        "my_account": 0,
        "user_id": kProfile.userId,
        "type": "published,live",
        "search_string": searchString,
        "page": pageKey,
        "language": language,
        "category": category,
        "min_scheduled_date": minScheduledDate,
        "max_scheduled_date": maxScheduledDate,
      }),
    );
    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get webinar list';
    }
  }

  Future<Map<String, dynamic>> myWebinarList({
    String searchString = '',
    int pageKey = 1,
  }) async {
    final url = Uri.parse('$apiUrl/samvaad/eventlist/');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${loginInfo.token!}',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "source": source,
        "account_type": 1,
        "my_account": 1,
        "user_id": kProfile.userId,
        "type": "published,live,completed",
        "search_string": searchString,
        "page": pageKey,
      }),
    );
    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get my webinar list';
    }
  }

  Future<Map<String, dynamic>> featuredWebinarList({int pageKey = 1}) async {
    final url = Uri.parse('$apiUrl/samvaad/eventlist/');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${loginInfo.token!}',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "source": source,
        "account_type": 1,
        "my_account": 0,
        "user_id": kProfile.userId,
        "type": "published,live",
        "search_string": "",
        "page": pageKey,
        "featured": 1,
      }),
    );
    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get featured webinar list';
    }
  }

  Future<Map<String, dynamic>> getWebinarDetails(
      {required int webinarId}) async {
    final url = Uri.parse('$apiUrl/samvaad/eventlist/');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${loginInfo.token!}',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "source": source,
        "account_type": 1,
        "event_id": webinarId,
        "user_id": kProfile.userId,
        "type": "published,live,completed",
        "search_string": '',
      }),
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get webinar details';
    }
  }

  Future<Map<String, dynamic>> webinarCallBackRegister(
      {required int webinarId}) async {
    final url = Uri.parse('$apiUrl/callbacks/addrequest_v1/');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${loginInfo.token!}',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "country_code": '+91',
        "mobile": kProfile.mobile,
        "email": kProfile.email,
        "item_source": "KisanSamvaad",
        "item_source_id": webinarId.toString(),
        "item_type": "event",
        "request_source": source,
      }),
    );

    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not register for  webinar callback';
    }
  }

  Future<Map<String, dynamic>> webinarRegister({required int webinarId}) async {
    final url = Uri.parse('$apiUrl/samvaad/eventregister/');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${loginInfo.token!}',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "client_id": clientId,
        "account_type": 1,
        "event_id": webinarId,
        "user_id": kProfile.userId,
        "source": source,
      }),
    );
    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not register for webinar';
    }
  }

  Future<Map<String, dynamic>> orderCreateWebinarRegistration(
      {required int webinarId}) async {
    final url = Uri.parse('$apiUrl/samvaad/ordercreate/');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${loginInfo.token!}',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "user_id": kProfile.userId.toString(),
        "event_id": webinarId.toString(),
        "payment_for": "event_register",
        "nature": 1,
        "client_id": clientId,
      }),
    );
    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get response';
    }
  }

  Future<Map<String, dynamic>> verifyorderWebinarRegistration({
    required String razorpayPaymentId,
    required String razorpayOrderId,
    required String razorpaySignature,
    required int webinarId,
  }) async {
    final url = Uri.parse('$apiUrl/samvaad/verifytransaction/');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${loginInfo.token!}',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "razorpay_payment_id": razorpayPaymentId,
        "razorpay_order_id": razorpayOrderId,
        "razorpay_signature": razorpaySignature,
        "user_id": kProfile.userId.toString(),
        "event_id": webinarId.toString(),
        "source": source,
      }),
    );
    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get response';
    }
  }

  Future<Map<String, dynamic>> failureOrderWebinarRegistration({
    required String razorpayPaymentId,
    required String razorpayOrderId,
    required String razorpaySignature,
    required String errorCode,
    required String errorDescription,
    required int webinarId,
  }) async {
    final url = Uri.parse('$apiUrl/samvaad/verifytransaction/');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${loginInfo.token!}',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "razorpay_payment_id": "",
        "razorpay_order_id": razorpayOrderId,
        "razorpay_signature": "",
        "user_id": kProfile.userId.toString(),
        "event_id": webinarId.toString(),
        "error_code": errorCode,
        "error_description": errorDescription,
        "client_id": clientId,
        "client_secret": clientSecret,
      }),
    );
    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get response';
    }
  }

  Future<Map<String, dynamic>> optInOut({required String otpInOut}) async {
    final url = Uri.parse('$apiUrl/profiles/set_unset_notification_consent/');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${loginInfo.token!}',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "method": otpInOut,
        "source": source,
        "mode": "whatsapp",
      }),
    );
    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get response';
    }
  }

  Future<Map<String, dynamic>> getRegisterque({required int webinarId}) async {
    final url = Uri.parse('$apiUrl/samvaad/getquestions/');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${loginInfo.token!}',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "event_id": webinarId.toString(),
        "for": "event_register_questionare",
      }),
    );
    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get response';
    }
  }

  Future<Map<String, dynamic>> submitRegiterQue({
    int? webinarId,
    List<Object?>? answers,
  }) async {
    final url = Uri.parse('$apiUrl/samvaad/submitanswer/');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${loginInfo.token!}',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "user_id": kProfile.userId.toString(),
        "event_id": webinarId,
        "answers": answers,
      }),
    );
    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get response';
    }
  }

  Future<Map<String, dynamic>> getEventFilters() async {
    final url = Uri.parse('$apiUrl/samvaad/geteventfilters/');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'User-Agent': userAgent,
      },
      body: jsonEncode({}),
    );
    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get response';
    }
  }

  Future<Map<String, dynamic>> webinarJoinTracking({int? webinarId}) async {
    final url = Uri.parse('$apiUrl/samvaad/meetinglog/');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "source": source,
        "user_id": kProfile.userId.toString(),
        "event_id": webinarId,
        "joining": 1,
      }),
    );
    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get response for meeting join log api';
    }
  }

  Future<Map<String, dynamic>> webinarLeaveTracking({int? webinarId}) async {
    final url = Uri.parse('$apiUrl/samvaad/meetinglog/');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'User-Agent': userAgent,
      },
      body: jsonEncode({
        "source": source,
        "user_id": kProfile.userId.toString(),
        "event_id": webinarId,
        "ending": 1,
      }),
    );
    if (response.statusCode == 200) {
      return _utfdecode(response.bodyBytes);
    } else {
      throw 'Could not get response for meeting leave log api';
    }
  }
}
