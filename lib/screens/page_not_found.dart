import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
// import 'package:kisan_lite/environments/deeplink_env.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';

class PageNotFound extends StatelessWidget {
  const PageNotFound({
    super.key,
    this.isFromDeeplink = false,
  });

  final bool isFromDeeplink;

  void get toggleDeeplinkEnv {
    // if (isFromDeeplink == true) {
    //   DeeplinkEnv.deeplink = false;
    // }
  }

  @override
  Widget build(BuildContext context) {
    toggleDeeplinkEnv;
    return WillPopScope(
      onWillPop: () async {
        if (isFromDeeplink) {
          popAll(context);
          context.replace('/home');
          return false;
        }
        return true;
      },
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Page Not Found'),
              ElevatedButton(
                onPressed: () {
                  popAll(context);
                  context.replace('/home');
                },
                child: const Text('Home'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
