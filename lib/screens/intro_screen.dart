import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:kisan_lite/constants.dart';

import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:lottie/lottie.dart';

import 'login_screen.dart';

const _introData = [
  IntroData(
    title: 'intro_pg1_text',
    body: 'intro_pg1_subtext',
    imagePath: 'assets/lottie/explore.json',
  ),
  IntroData(
    title: 'intro_pg2_text',
    body: 'intro_pg2_subtext',
    imagePath: 'assets/lottie/look.json',
  ),
  IntroData(
    title: 'intro_pg3_text',
    body: 'intro_pg3_subtext',
    imagePath: 'assets/lottie/handshake.json',
  ),
  IntroData(
    title: 'intro_pg4_text',
    body: 'intro_pg4_subtext',
    imagePath: 'assets/lottie/discount.json',
  ),
];

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: IntroductionScreen(
        pages: _introData
            .map(
              (e) => PageViewModel(
                title: translate(e.title),
                image: LottieBuilder.asset(e.imagePath),
                bodyWidget: Text(
                  translate(e.body),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: grey),
                ),
              ),
            )
            .toList(),
        showSkipButton: true,
        showNextButton: true,
        showDoneButton: true,
        skip: Text(translate('skip')),
        next: Text(translate('next')),
        done: Text(translate('done')),
        onSkip: () {
          push(context, const LoginScreen());
        },
        onDone: () {
          push(context, const LoginScreen());
        },
      ),
    );
  }
}

class IntroData {
  final String title;
  final String body;
  final String imagePath;
  const IntroData({
    required this.title,
    required this.body,
    required this.imagePath,
  });
}
