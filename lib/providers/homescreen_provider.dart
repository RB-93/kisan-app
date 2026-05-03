import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:kisan_lite/apis/apis.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/logger.dart';

import 'package:kisan_lite/model/app_start_response.dart';
import 'package:kisan_lite/model/company.dart';

import 'package:kisan_lite/model/product.dart';

import 'package:kisan_lite/model/user_profile.dart';
import 'package:kisan_lite/model/webinar.dart';

import '../model/category.dart' as cat;

class HomeScreenProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  Profile? profile;

  bool profileIncomplete() {
    return profile!.userProfile!.state == null ||
        profile!.userProfile!.state!.isEmpty;
  }

  /// HomeScreen Data
  List<Product> newlyAddedProducts = [];
  List<Company> newlyAddedCompanies = [];
  List<Product> featuredProducts = [];
  List<Company> featuredBrands = [];
  List<Webinar> featuredWebinars = [];
  List<Webinar> upcomingWebinars = [];
  List<cat.Category> categories = [];
  late AppStartResponse appStart;

  int upcomingWebinarCount = 0;
  int featuredWebinarCount = 0;

  Future<void> getProfile() async {
    final response = await _api.getProfile();

    profile = Profile.fromJson(response);

    clevertapInit();
    notifyListeners();
  }

  bool get isWhatsAppReminderOpted {
    return profile!.userProfile!.whatsappOptInStatus == null ||
            !profile!.userProfile!.whatsappOptInStatus!
        ? false
        : true;
  }

  bool isMember() {
    return appStart.data?.membershipInfo?.id != null;
  }

  String get _razorpayPlanId {
    return appStart.data?.membershipPlansInfo?.first.razorpayPlanId ?? "";
  }

  late String razorpaySubscriptionId;

  void setSubscriptionId(String id) {
    razorpaySubscriptionId = id;
    logger.d('Set $id');
  }

  MembershipPlansInfo? get membershipInfo {
    if (appStart.data!.membershipPlansInfo != null &&
        appStart.data!.membershipPlansInfo!.isNotEmpty) {
      return appStart.data!.membershipPlansInfo!.first;
    } else {
      return null;
    }
  }

  Future clevertapInit() async {
    Map<String, dynamic> clevetapProfile = {
      'Name': '${profile!.firstName ?? ''} ${profile!.lastName ?? ''}',
      'Phone': profile!.userProfile!.mobile1!,
      'Identity': profile!.userProfile!.mobile1!,
    };

    if (profile!.email != null && profile!.email!.isNotEmpty) {
      clevetapProfile['Email'] = profile!.email;
    }

    if (profile!.userProfile!.imageUrl != null &&
        profile!.userProfile!.imageUrl!.isNotEmpty) {
      clevetapProfile['Photo'] = profile!.userProfile!.imageUrl!;
    }
  }

  /// New App Start Api
  Future<void> getAppStart() async {
    String newfcmToken = Platform.isAndroid
        ? await FirebaseMessaging.instance.getToken() ?? ''
        : await FirebaseMessaging.instance.getAPNSToken() ?? '';
    try {
      final response = await _api.getAppStart(newfcmToken);
      logger.i(response);

      appStart = AppStartResponse.fromJson(response);
    } catch (e) {
      logger.e(
          "[homescreen_provider.dart > getAppStart()] ====== app start issue : $e");
    }

    notifyListeners();
  }

  int get noOfPendingInvitation {
    return appStart.data?.eventMyTickets?.eventPendingInvitationCount ?? 0;
  }

  int get noOfUnassignedTickets {
    return appStart.data?.eventMyTickets?.unassignedTicketsBoughtByMe ?? 0;
  }

  int get noOfEventsWithUnassignedTickets {
    return appStart.data?.eventMyTickets?.unassignedTicketsEventCount ?? 0;
  }

  int get noOfEventsWithPendingInvitations {
    return appStart.data?.eventMyTickets?.pendingInvitationsEventCount ?? 0;
  }

  int get noOfAssignedTickets {
    return appStart.data?.eventMyTickets?.assignedTicketsBoughtByMe ?? 0;
  }

  int get noOfTicketAssignedForMe {
    return appStart.data?.eventMyTickets?.ticketsAssignedForMe ?? 0;
  }

  bool get alreadyAssigned {
    return (appStart.data?.eventMyTickets?.ticketsAssignedForMe ?? 0) > 0;
  }

  Future<void> getNewlyAddedProducts() async {
    final response = await _api.newlyAddedProducts();
    newlyAddedProducts.clear();
    for (final p in response['data']['list']) {
      newlyAddedProducts.add(Product.fromJson(p));
    }
  }

  Future<void> getNewlyAddedCompanies() async {
    final response = await _api.newlyAddedBrands();
    newlyAddedCompanies.clear();
    for (final p in response['data']['list']) {
      newlyAddedCompanies.add(Company.fromJson(p));
    }
  }

  Future<void> getFeaturedProducts() async {
    final response = await _api.featuredProducts();
    featuredProducts.clear();
    for (final p in response['data']['list']) {
      featuredProducts.add(Product.fromJson(p));
    }
  }

  Future<void> getFeaturedBrands() async {
    final response = await _api.featuredBrands();
    featuredBrands.clear();
    for (final c in response['data']['list']) {
      featuredBrands.add(Company.fromJson(c));
    }
  }

  Future<void> getFeaturedWebinars() async {
    final response = await _api.featuredWebinars(profile!.userProfile!.user!);
    featuredWebinars.clear();
    featuredWebinarCount = response['count'];

    var tmp = <Webinar>[];

    for (final w in response["data"]) {
      tmp.add(Webinar.fromJson(w));
    }

    for (var item in tmp) {
      if (!item.isFeaturedTimeUp()) {
        featuredWebinars.add(item);
      }
    }
  }

  Future<void> getUpcomingWebinars() async {
    final response = await _api.upcomingWebinars(profile!.userProfile!.user!);
    upcomingWebinars.clear();
    upcomingWebinarCount = response['count'];
    for (final w in response['data']) {
      upcomingWebinars.add(Webinar.fromJson(w));
    }
  }

  Future<void> getAllCategories(String shortCode) async {
    final response = await _api.getPavilions(shortCode);

    categories.clear();

    for (final c in response['data']) {
      categories.add(cat.Category.fromJson(c));
    }
  }

  Future<void> loadAllHomeScreen(String shortcode) async {
    try {
      fcmToken = Platform.isAndroid
          ? await FirebaseMessaging.instance.getToken()
          : await FirebaseMessaging.instance.getAPNSToken() ?? '';
      Stopwatch stopwatch = Stopwatch();
      stopwatch.start();
      await getAppStart();
      await getNewlyAddedProducts();
      // await getNewlyAddedCompanies();
      // await getFeaturedProducts();
      await getFeaturedBrands();
      await getFeaturedWebinars();
      await getUpcomingWebinars();
      //await getAllCategories(shortcode);
      // getNotifications();

      logger.d('HomeScreen APi time ${stopwatch.elapsed}');
      stopwatch.stop();
    } catch (e) {
      if (kDebugMode) {
        logger.e("[homescreen_provider.dart > loadAllHomeScreen()] ====== home screen api issue : $e");
      }

      Stopwatch stopwatch = Stopwatch();
      stopwatch.start();
      await getAppStart();
      await getNewlyAddedProducts();
      // await getNewlyAddedCompanies();
      // await getFeaturedProducts();
      await getFeaturedBrands();
      await getFeaturedWebinars();
      await getUpcomingWebinars();
    }
  }

  Future<void> loadPavilionslist(String shortCode) async {
    await getAllCategories(shortCode);
  }

  Future<bool> profileCreated() async {
    await getProfile();

    if (profile!.userProfile!.mobile1 != null) {
      return true;
    }

    return false;
  }

  Future<bool> updateProfile({
    required String firstName,
    required String lastName,
    required String city,
    required String state,
    required bool optInWhatsapp,
    required String? email,
    required String? emailSource,
    required String? imageUrl,
  }) async {
    return await _api.updateProfile(
      fName: firstName,
      lName: lastName,
      city: city,
      state: state,
      optInWhatsapp: optInWhatsapp,
      email: email,
      emailSource: emailSource,
      imageUrl: imageUrl,
    );
  }

  Future<bool> getMebership() async {
    final response = await _api.getMembership(_razorpayPlanId);

    if (response != null) {
      setSubscriptionId(response);
      return true;
    }

    return false;
  }

  Future<bool> verifySubscription(
    String paymentId,
    String signature,
  ) async {
    final success = await _api.verifySubscripition(
      paymentId: paymentId,
      subscribtionId: razorpaySubscriptionId,
      signature: signature,
    );

    if (success) {
      return true;
    }

    return false;
  }
}
