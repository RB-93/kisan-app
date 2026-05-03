import 'dart:async';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kisan_lite/firebase/master_control_model.dart';
import 'package:kisan_lite/helpers/logger.dart';
import 'package:kisan_lite/helpers/prefs_util.dart';
import 'package:kisan_lite/services/remote_config_service/remote_config_service.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:kisan_lite/constants.dart';

import '../helpers/device_size/size_config.dart';
import '../localisation/languages.dart';
import '../providers/login_info.dart';

bool initialURILinkHandled = false;

class BootStrapScreen extends StatefulWidget {
  const BootStrapScreen({
    super.key,
    Uri? deeplinkUri,
  });

  static const route = '/';

  @override
  State<BootStrapScreen> createState() => _BootStrapScreenState();
}

class _BootStrapScreenState extends State<BootStrapScreen> {
  @override
  void initState() {
    super.initState();

    init(context);
  }

  Future<void> _getlanguage() async {
    if (!context.read<LanguageProvider>().initialized) {
      final lang = PrefsUtil.prefs.getString('lang') ?? 'en';

      await context.read<LanguageProvider>().fetchLanguageKeys();
      if (!mounted) {
        return;
      }
      await context
          .read<LanguageProvider>()
          .setLanguage(getLanguageFromKey(lang));
    }
  }

  Future<void> init(BuildContext cont) async {
    await PrefsUtil.getInstance();

    await RemoteCofigService.getInstance();

    await _getlanguage();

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

    redirect();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void showLogoutDialog() async {
    final result = await showDialog<bool>(
      useRootNavigator: false,
      context: context,
      builder: (c) {
        return AlertDialog(
          backgroundColor: white,
          title: Column(
            children: [
              LottieBuilder.asset('assets/lottie/logout.json', height: 200),
            ],
          ),
          content: Text(
            translate('are_you_sure_logout'),
            textAlign: TextAlign.center,
          ),
          actions: [
            FilledButton(
                onPressed: () {
                  context.pop();
                },
                child: Text(translate('cancel'))),
            TextButton(
                onPressed: () {
                  Navigator.pop(context, true);
                },
                child: Text(translate('logout')))
          ],
        );
      },
    );

    if (result == true) {
      if (!mounted) return;

      context.read<LoginState>().logout();
      context.go('/');
    }
  }

  void redirect() {
    context.replace('/home');
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.initialise(context);

    return Scaffold(
      backgroundColor: green,
      body: Consumer<MasterControlModel>(
        builder: (context, masterControlModel, child) {
          eventCode = masterControlModel.eventCode;

          return Center(
            child: SvgPicture.asset(
              'assets/icons/logo_green.svg',
              width: 100,
              colorFilter: const ColorFilter.mode(
                white,
                BlendMode.srcATop,
              ),
            ),
          );
        },
      ),
    );
  }
}
