import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kisan_lite/screens/bootstrap_screen.dart';
import 'package:kisan_lite/screens/home_screen.dart';
import 'package:kisan_lite/screens/offline_screen.dart';
import 'package:kisan_lite/screens/select_language_screen.dart';
import 'package:kisan_lite/screens/shortlisted_screen.dart';
import 'package:kisan_lite/screens/webinar/webinar_list_screen.dart';

import '../screens/main_screen.dart';

class Routes {
  static final bootstrap = GoRoute(
    path: '/',
    builder: (context, state) => const BootStrapScreen(),
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return const MainScreen();
        },
        branches: [
          // The route branch for the 1st Tab
          StatefulShellBranch(
            navigatorKey: _shellKey,
            routes: [
              GoRoute(
                path: "home",
                builder: (context, state) => HomeScreen(
                  useRouter: true,
                  onNavigateToTab: (p0) {},
                  onDrawerStateChanged: (p0) {},
                ),
              ),
            ],
          ),

          // The route branch for 2nd Tab
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: "webinars",
                builder: (context, state) => const WebinarListScreen(
                  useRouter: true,
                ),
              ),
            ],
          ),

          // The route branch for 3rd Tab
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: "shortlisted",
                builder: (context, state) => const ShortlistedScreen(
                  useRouter: true,
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );

  static final login = GoRoute(
    path: '/login',
    builder: (context, state) => const SelectLanguageScreen(),
  );

  static final offline = GoRoute(
    path: '/offline',
    pageBuilder: (context, state) {
      return OfflineScreen.page();
    },
  );

  static final _shellKey = GlobalKey<NavigatorState>();
}
