import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/helpers/prefs_util.dart';
import 'package:kisan_lite/screens/offline_tickets_screen.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';

import '../constants.dart';
import '../routers/router.dart';

class OfflineScreen extends StatefulWidget {
  const OfflineScreen({super.key});

  static Page page({LocalKey? key}) =>
      MaterialPage(child: const OfflineScreen(), key: key);

  @override
  State<OfflineScreen> createState() => _OfflineScreenState();
}

class _OfflineScreenState extends State<OfflineScreen> {
  bool refreshing = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(defaultPadding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              LottieBuilder.asset(
                'assets/lottie/no_internet.json',
                height: 200,
              ),
              const Text(
                'No internet connection detected.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: red,
                  fontSize: 20,
                ),
              ),
              Visibility(
                visible: !refreshing,
                replacement:
                    LoadingAnimationWidget.waveDots(color: green, size: 50,),
                child: FilledButton.icon(
                  onPressed: () {
                    setState(() {
                      refreshing = true;
                    });
                    context.replace('/');
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reload'),
                ),
              ),
              if ((loginInfo.isLoggedIn ?? false) &&
                  PrefsUtil.prefs.getString('my_tickets') != null)
                OutlinedButton(
                  onPressed: () {
                    push(context, const OfflineTicketsScreen());
                  },
                  child: const Text('My Tickets'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
