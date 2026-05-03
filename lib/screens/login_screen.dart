// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_svg/svg.dart';
// // import 'package:gap/gap.dart';
// import 'package:go_router/go_router.dart';
// // import 'package:google_sign_in/google_sign_in.dart';
// import 'package:kisan_lite/constants.dart';

// import 'package:kisan_lite/helpers/navigation_helpers.dart';
// import 'package:kisan_lite/localisation/languages.dart';
// import 'package:kisan_lite/providers/login_provider.dart';
// import 'package:kisan_lite/screens/login_with_whatsapp_screen.dart';
// import 'package:provider/provider.dart';
// import 'package:sign_in_with_apple/sign_in_with_apple.dart';
// import 'package:url_launcher/url_launcher.dart';

// import '../helpers/package_info.dart';
// import '../widgets/white_text.dart';
// import 'enter_mobile_screen.dart';
// import 'google_sign_in_screen.dart';

// import 'package:flutter/material.dart';

// import '../constants.dart';

import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/package_info.dart';
import 'package:provider/provider.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

// import '../environments/deeplink_env.dart';
import '../helpers/logger.dart';
import '../helpers/navigation_helpers.dart';
import '../localisation/languages.dart';
import '../providers/login_provider.dart';
import '../widgets/white_text.dart';
import 'enter_mobile_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    this.isFromDeeplink = false,
  });

  final bool isFromDeeplink;

  static Page page({LocalKey? key}) =>
      MaterialPage(child: const LoginScreen(), key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool exiting = false;
  void tapAgain(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Align(
          alignment: Alignment.center,
          child: Text(
            'Tap again to exit',
            style: TextStyle(color: black),
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: white,
        elevation: 5,
        behavior: SnackBarBehavior.floating,
      ),
    );
    exiting = true;
  }

  @override
  void initState() {
    // if (widget.isFromDeeplink == true) {
    //   DeeplinkEnv.deeplink = false;
    // }
    initFCM();
    super.initState();
  }

  Future<void> initFCM() async {
    try {
      if (!kIsWeb) {
        fcmToken = Platform.isAndroid
            ? await FirebaseMessaging.instance.getToken() ?? ''
            : await FirebaseMessaging.instance.getAPNSToken() ?? '';
        logger.d('FCM : $fcmToken');
      } else {
        fcmToken = '';
      }
    } catch (e) {
      logger.e('[bootstrap_screen.dart > init()] fcm token fecth failed $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (exiting) {
          /// Close app
          SystemNavigator.pop();
        } else {
          /// Show snackbar to tap again
          tapAgain(context);
        }

        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            translate('sign_up_login'),
            style: const TextStyle(color: green),
          ),
          leading: const Icon(
            Icons.login,
            color: green,
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Text(
                  '${translate('welcome_user')}\n${translate('lets_get_you_started')}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Gap(defaultPadding),
                LoginTile(
                  title: 'enter_using_mobile'.tr(),
                  backgroundColor: green,
                  icon: SvgPicture.asset(
                    'assets/icons/phone.svg',
                    colorFilter: const ColorFilter.mode(
                      green,
                      BlendMode.srcATop,
                    ),
                  ),
                  onTap: () {
                    context.read<MyProvider>().clearInitialGoogleAccount();
                    push(context, const EnterMobileScreen());
                  },
                ),
                const Gap(defaultPadding * 2),
                if (Platform.isAndroid || Platform.isIOS && kDebugMode)
                  Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Text('or'.tr()),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),
                const Gap(defaultPadding * 2),
                Platform.isAndroid
                    ? LoginTile(
                        title: 'google_signIn'.tr(),
                        backgroundColor: Colors.blue,
                        icon: SvgPicture.asset(
                          'assets/icons/google-icon.svg',
                        ),
                        onTap: () async {
                          final account = await context
                              .read<MyProvider>()
                              .loginWithGoogle(context);

                          if (account == GoogleLoginType.userExists) {
                            if (!context.mounted) return;
                            popAll(context);
                            context.go('/');
                          }

                          if (account == GoogleLoginType.newEmail) {
                            newEmailPopup();
                          }
                        },
                      )
                    : const SizedBox(),
                const Gap(defaultPadding),
                if (kDebugMode && defaultTargetPlatform == TargetPlatform.iOS)
                  SignInWithAppleButton(
                    onPressed: () async {
                      final cred =
                          await SignInWithApple.getAppleIDCredential(scopes: [
                        AppleIDAuthorizationScopes.email,
                        AppleIDAuthorizationScopes.fullName,
                      ]);

                      logger.d(cred);
                    },
                  ),
                const Spacer(),
                Text(AppInfo.version),
                const Gap(5)
              ],
            ),
          ),
        ),
      ),
    );
  }

  void newEmailPopup() async {
    final result = await showDialog<String?>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: white,
        title: Text('email_not_registered_title'.tr()),
        content: Text('email_not_registered_body'.tr()),
        actions: [
          InkWell(
            onTap: () {
              pop(context, 'sms');
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: defaultPadding / 2),
              alignment: Alignment.center,
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: green,
                borderRadius: BorderRadius.circular(defaultBorderRadius),
              ),
              child: Text(
                'using_mobile'.tr(),
                style: const TextStyle(color: white),
              ),
            ),
          ),
        ],
      ),
    );

    if (result == 'sms') {
      if (!mounted) return;
      push(context, const EnterMobileScreen());
    }
  }
}

class LoginTile extends StatelessWidget {
  const LoginTile({
    super.key,
    required this.title,
    required this.backgroundColor,
    required this.icon,
    required this.onTap,
  });

  final VoidCallback onTap;

  final Color backgroundColor;

  final String title;

  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(2),
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              height: 50,
              width: 50,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  bottomLeft: Radius.circular(15),
                ),
                color: white,
              ),
              padding: const EdgeInsets.all(10),
              child: icon,
            ),
            const Spacer(),
            WText(
              title,
              fontWeight: FontWeight.normal,
              fontSize: 20,
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
