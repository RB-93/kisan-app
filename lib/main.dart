import 'dart:async';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kisan_lite/environments/environment.dart';
import 'package:kisan_lite/helpers/logger.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/providers/event_details_provider.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/providers/offer_list_provider.dart';
import 'package:kisan_lite/helpers/package_info.dart';
import 'package:kisan_lite/providers/ads_provider.dart';
import 'package:kisan_lite/providers/bottom_tabs_controller.dart';
import 'package:kisan_lite/providers/call_history_provider.dart';
import 'package:kisan_lite/providers/categories_provider.dart';
import 'package:kisan_lite/providers/form_provider.dart';
import 'package:kisan_lite/providers/homescreen_provider.dart';
import 'package:kisan_lite/providers/notifications_provider.dart';
import 'package:kisan_lite/providers/pavillion_provider.dart';
import 'package:kisan_lite/providers/shortlisted_provider.dart';
import 'package:kisan_lite/providers/ticket_provider.dart';
import 'package:kisan_lite/routers/router.dart';
import 'package:kisan_lite/services/push_notifications/push_notifications_service.dart';
import 'package:provider/provider.dart';
import 'package:upgrader/upgrader.dart';

import 'constants.dart';
import 'firebase/master_control_model.dart';
import 'firebase_options.dart';
import 'helpers/prefs_util.dart';
import 'localisation/languages.dart';
import 'providers/companies_provider.dart';
import 'providers/login_provider.dart';
import 'providers/products_provider.dart';
import 'providers/webinar_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    name: 'kisan',
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Set the background messaging handler early on, as a named top-level function
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );

  runApp(const MyApp());
}

/// Define a top-level named handler which background/terminated messages will
/// call. Be sure to annotate the handler with `@pragma('vm:entry-point')` above the function declaration.
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  logger.d('Handling a background message: ${message.messageId}');
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    // initFlutterBranchSDK();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      final notificationData = message.data;
      logger.i('Notification : $notificationData');
    });

    _getPrefs();
    _getUserAgentString();
  }

  Future<void> initFlutterBranchSDK() async {
    // await FlutterBranchSdk.init(
    //   enableLogging: true,
    // );
  }

  Future<void> _getPrefs() async {
    await PrefsUtil.getInstance();
  }

  Future<void> _getUserAgentString() async {
    await AppInfo.getInfo();

    userAgent =
        '${AppInfo.appName}/${AppInfo.version} (${Platform.operatingSystem} ${Platform.operatingSystemVersion})';
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<MasterControlModel>(
          create: (context) {
            MasterControlModel masterControlModel = MasterControlModel();
            masterControlModel.initialize();
            return masterControlModel;
          },
        ),
        ChangeNotifierProvider.value(value: loginInfo),
        ChangeNotifierProvider(create: (_) => MyProvider()),
        ChangeNotifierProvider(
          create: (_) => HomeScreenProvider(),
        ),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => CompaniesProvider()),
        ChangeNotifierProvider(create: (_) => WebinarProvider()),
        ChangeNotifierProvider(create: (_) => CategoriesProvider()),
        ChangeNotifierProvider(create: (_) => CallHistoryProvider()),
        ChangeNotifierProvider(create: (_) => NotificatonsProvider()),
        ChangeNotifierProvider(create: (_) => PavillionProvider()),
        ChangeNotifierProvider(create: (_) => AdsProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
        ChangeNotifierProvider(create: (_) => TicketProvider()),
        ChangeNotifierProvider(create: (_) => FormProvider()),
        ChangeNotifierProvider(create: (_) => PushNotificationService()),
        ChangeNotifierProvider(create: (_) => BottomTabsController()),
        ChangeNotifierProvider(create: (_) => ShortlistedProvider()),
        ChangeNotifierProvider(create: (_) => EventDetailsProvider()),
        ChangeNotifierProvider(create: (_) => OfferListProvider()),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        debugShowCheckedModeBanner: false,
        builder: (context, child) {
          return UpgradeAlert(
            upgrader: Upgrader(
              minAppVersion: minimumAppVersion,
              countryCode: 'IN',
            ),
            navigatorKey: router.routerDelegate.navigatorKey,
            child: child ?? const Text('child'),
          );
        },
        theme: ThemeData(
          useMaterial3: true,
          textTheme: GoogleFonts.poppinsTextTheme(),
          colorSchemeSeed: green,
        ),
      ),
    );
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    super.dispose();
  }
}
