import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kisan_lite/helpers/prefs_util.dart';
import 'package:kisan_lite/providers/login_info.dart';
import 'package:kisan_lite/routers/routes.dart';
import 'package:kisan_lite/screens/page_not_found.dart';

final loginInfo = LoginState();

final _parentKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: _parentKey,
  initialLocation: '/',
  debugLogDiagnostics: true,
  errorBuilder: kReleaseMode ? (context, state) => const PageNotFound() : null,
  routes: [
    Routes.bootstrap,
    Routes.login,
    Routes.offline,
  ],
  redirect: (BuildContext context, GoRouterState state) async {
    // if the user is not logged in, they need to login
    await PrefsUtil.getInstance();
    final bool loggedIn = loginInfo.checkLoginStatus();
    final bool loggingIn = state.matchedLocation == '/login';
    if (!loggedIn) {
      return '/login';
    }

    // if the user is logged in but still on the login page, send them to
    // the home page
    if (loggingIn) {
      return '/home';
    }

    // no need to redirect at all
    return null;
  },

  // changes on the listenable will cause the router to refresh it's route
  refreshListenable: loginInfo,
);
