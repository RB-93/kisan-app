import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/providers/login_provider.dart';
import 'package:provider/provider.dart';

import '../routers/router.dart';

class UserExistsScreen extends StatelessWidget {
  const UserExistsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final email = context.read<MyProvider>().verifyUserData?.email ?? '';
    final mobile =
        context.read<MyProvider>().verifyUserData?.userProfile?.mobile1 ?? '';
    final token = context.read<MyProvider>().verifyUserToken!;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Email Exists'),
        leading: IconButton(
          onPressed: () {
            pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios_rounded),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(defaultPadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SelectableText.rich(
              TextSpan(
                style: const TextStyle(
                  fontSize: 20,
                ),
                children: [
                  TextSpan(
                    text: email,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: green,
                    ),
                  ),
                  const TextSpan(text: ' '),
                  const TextSpan(
                      text: 'is already associated with mobile number'),
                  const TextSpan(text: ' '),
                  TextSpan(
                    text: mobile,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: green,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            const Gap(defaultPadding),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: yellow,
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(defaultBorderRadius)),
              ),
              onPressed: () {
                pop(context);
              },
              child: const Text(
                'Change Email',
                style: TextStyle(color: black),
              ),
            ),
            const Gap(defaultPadding),
            FilledButton(
              onPressed: () async {
                context.read<MyProvider>().loginUserData =
                    context.read<MyProvider>().verifyUserData!;

                if (context
                            .read<MyProvider>()
                            .loginUserData
                            .userProfile!
                            .state ==
                        null ||
                    context
                        .read<MyProvider>()
                        .loginUserData
                        .userProfile!
                        .state!
                        .isEmpty) {
                  context.read<MyProvider>().profileIncomplete = true;
                }

                await loginInfo.login(token);

                if (!context.mounted) return;
                popAll(context);
                context.go('/');
              },
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(defaultBorderRadius)),
              ),
              child: const Text('Login with this email'),
            ),
          ],
        ),
      ),
    );
  }
}
