import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_app_badger/flutter_app_badger.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kisan_lite/apis/apis.dart';
import 'package:kisan_lite/environments/environment.dart';
import 'package:kisan_lite/helpers/pop_ups.dart';
import 'package:kisan_lite/model/user_data.dart';
import 'package:kisan_lite/routers/router.dart';
import 'package:sms_autofill/sms_autofill.dart';
import '../helpers/logger.dart';
import 'dart:math';

class MyProvider extends ChangeNotifier {
  MyProvider() {
    // FlutterAppBadger.removeBadge();
  }
  final GoogleSignIn googleSignIn = GoogleSignIn.instance;

  final ApiService _api = ApiService();

  late String verificationToken;

  late LoginUserData loginUserData;

  LoginUserData? verifyUserData;
  String? verifyUserToken;

  String? registrationToken;

  late String mobileNumber;

  late String userToken;

  String appHash = '';

  bool profileIncomplete = false;

  GoogleSignInAccount? initialGoogleAccount;

  bool codeExpired = false;

  bool invalidOtp = false;

  void clearInitialGoogleAccount() {
    initialGoogleAccount = null;
  }

  String generateRandomString(int length) {
    const characters =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    Random random = Random();
    return List.generate(
      length,
      (index) => characters[random.nextInt(characters.length)],
    ).join();
  }

  Future getAppHash() async {
    if (!kIsWeb) {
      if (defaultTargetPlatform == TargetPlatform.android) {
        appHash = await SmsAutoFill().getAppSignature;
      } else {
        appHash = generateRandomString(8);
        await SmsAutoFill().listenForCode();
      }
    }
  }

  Future<bool> loginWithMobile({
    required String mobile,
    required bool sendOnWhatsapp,
  }) async {
    try {
      final response = await _api.loginWithPhone(
        mobile: mobile,
        hash: appHash,
        sendOnWhatsapp: sendOnWhatsapp,
      );

      mobileNumber = '+91$mobile';

      verificationToken = response['data']['token'];
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> verifyOtp(String otp) async {
    try {
      final decoded = await _api.verifyToken(verificationToken, otp);

      if (decoded['response_code'] == 1001) {
        loginUserData = LoginUserData.fromJson(decoded['user']);

        if (loginUserData.userProfile!.state == null ||
            loginUserData.userProfile!.state!.isEmpty) {
          profileIncomplete = true;
        }

        await loginInfo.login(decoded['token']);
        return true;
      }

      if (decoded['response_code'] == 1002) {
        registrationToken = decoded['registration_id'];

        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> sendOtpForAccountDeletion({
    required String mobile,
    required bool sendOnWhatsapp,
  }) async {
    try {
      final response = await _api.sendMobileOTP(
        mobile: mobile,
        hash: appHash,
        sendOnWhatsapp: sendOnWhatsapp,
      );

      mobileNumber = '+91$mobile';

      verificationToken = response['data']['verification_token'];
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> verifyOtpForAccountDeletion(String otp) async {
    try {
      final decoded = await _api.validateMobileOtp(verificationToken, otp);

      if (decoded['response_code'] == 2020) {
        invalidOtp = true;
        return true;
      }

      if (decoded['response_code'] == 2018) {
        codeExpired = true;
        return true;
      }

      if (decoded['response_code'] == 2016) {
        codeExpired = false;
        return true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteUserAccount(String deleteReason) async {
    try {
      final decoded = await _api.deleteUserAccount(deleteReason);

      if (decoded['response_code'] == 0) {
        return true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> register({
    required String firstName,
    required String lastName,
    required String state,
    required String district,
    required String? email,
    required String? emailSource,
    required String mobile,
    required String? imageUrl,
  }) async {
    try {
      final response = await _api.register(
        firstName: firstName,
        lastName: lastName,
        state: state,
        city: district,
        email: email,
        registrationId: registrationToken!,
        emailSource: emailSource,
        imageUrl: imageUrl,
      );

      if (response['response_code'] == 1001) {
        userToken = response['token'];
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  Future<WALoginType?> loginWithWhatsapp({required String waID}) async {
    try {
      final apiResponse = await _api.getTokenFromWhatsappId(waId: waID);

      final int responseCode = apiResponse['response_code'];

      if (responseCode == 1001) {
        //user exists

        loginUserData = LoginUserData.fromJson(apiResponse['user']);
        userToken = apiResponse['token'];

        loginInfo.login(userToken);

        return WALoginType.loggedIn;
      }
      if (responseCode == 1002) {
        // new user
        registrationToken = apiResponse["registration_token"];
        mobileNumber = apiResponse['mobile'];
        return WALoginType.newUser;
      }

      return WALoginType.error;
    } catch (e) {
      return WALoginType.error;
    }
  }

  Future<GoogleLoginType?> loginWithGoogle(BuildContext context) async {
    googleSignIn.initialize(serverClientId: googleClientId);

    googleSignIn.authenticate(scopeHint: ['email']);

    try {
      await googleSignIn.disconnect();
    } catch (e) {
      logger.e(
        '[login_provider.dart > MyProvider > loginWithGoogle()] disconnect failed $e',
      );
    }

    try {
      final account = await googleSignIn.attemptLightweightAuthentication();

      if (account == null) {
        return null;
      }

      final auth = account.authentication;

      if (auth.idToken == null) {
        return null;
      }
      final data = await _api.loginWithGoogle(googleId: auth.idToken!);

      if (data['response_code'] == 1008) {
        initialGoogleAccount = account;
        return GoogleLoginType.newEmail;
      }

      if (data['response_code'] == 1001) {
        loginUserData = LoginUserData.fromJson(data['user']);

        if (loginUserData.userProfile!.state == null ||
            loginUserData.userProfile!.state!.isEmpty) {
          profileIncomplete = true;
        }

        await loginInfo.login(data['token']);

        return GoogleLoginType.userExists;
      }
    } catch (e, s) {
      logger.e(
        '[login_provider.dart > MyProvider > loginWithGoogle()] signin failed $e\n$s',
      );

      if (!context.mounted) return null;
      snak(context, 'Google sign in failed');
    }
    return null;
  }

  Future<GoogleLoginType?> verifyGoogleAccount(
    GoogleSignInAccount googleAccount,
  ) async {
    final auth = googleAccount.authentication;

    final token = auth.idToken;

    if (token == null) {
      return null;
    }

    try {
      final data = await _api.loginWithGoogle(googleId: token);

      if (data['response_code'] == 1008) {
        return GoogleLoginType.newEmail;
      }

      if (data['response_code'] == 1001) {
        verifyUserData = LoginUserData.fromJson(data['user']);

        verifyUserToken = data['token'];

        return GoogleLoginType.userExists;
      }
      return null;
    } catch (e) {
      return GoogleLoginType.error;
    }
  }
}

enum WALoginType { loggedIn, newUser, error }

enum GoogleLoginType { userExists, newEmail, error }
