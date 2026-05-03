import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/device_size/size_config.dart';
import 'package:kisan_lite/helpers/logger.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/helpers/pop_ups.dart';
import 'package:kisan_lite/screens/user_profile_screen.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import 'package:provider/provider.dart';
import 'package:sms_autofill/sms_autofill.dart';

import '../localisation/languages.dart';
import '../providers/login_provider.dart';

class OTPScreen extends StatefulWidget {
  const OTPScreen({
    super.key,
    required this.mobileNumber,
    required this.whatsappChecked,
    this.isAccountDeletionFlow = false,
  });
  final String mobileNumber;

  final bool whatsappChecked;

  final bool isAccountDeletionFlow;

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> with CodeAutoFill {
  late TextEditingController optController;

  bool isLoading = false;

  late bool whatsappChecked;

  late Timer timer;

  Duration myDuration = const Duration(seconds: 10);

  bool showResend = false;

  @override
  void initState() {
    super.initState();
    whatsappChecked = widget.whatsappChecked;
    startTimer();
    optController = TextEditingController();
    context.read<MyProvider>().registrationToken = null;

    listenForCode();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) => setCountDown());
  }

  void setCountDown() {
    const reduceSecondsBy = 1;
    if (mounted) {
      setState(() {
        final seconds = myDuration.inSeconds - reduceSecondsBy;

        if (seconds < 0) {
          timer.cancel();
          if (mounted) {
            setState(() {
              showResend = true;
            });
          }
        } else {
          myDuration = Duration(seconds: seconds);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    String strDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = strDigits(myDuration.inMinutes.remainder(60));
    final seconds = strDigits(myDuration.inSeconds.remainder(60));
    return Scaffold(
      appBar: AppBar(
        title: Text(translate('verify')),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Text(translate('enter_mo_no')),
              Text(
                '+91 ${widget.mobileNumber}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                  fontSize: 20,
                ),
              ),
              const Gap(defaultPadding * 2),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
                child: Container(
                  constraints: BoxConstraints(maxWidth: Tablet.maxWidth),
                  child: PinCodeTextField(
                    enablePinAutofill: false,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    appContext: context,
                    controller: optController,
                    length: 6,
                    onChanged: (_) {},
                    keyboardType: TextInputType.number,
                    cursorColor: Colors.transparent,
                    onSubmitted: (val) {
                      _verify();
                    },
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(10),
                      activeColor: green,
                      selectedColor: green,
                      inactiveColor: Colors.grey,
                      inactiveFillColor: Colors.grey,
                    ),
                  ),
                ),
              ),
              const Gap(defaultPadding * 2),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: translate('i_didn_t_get_the_code')),
                    const TextSpan(text: ' '),
                    if (showResend)
                      TextSpan(
                        text: translate('reseednOtp'),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: green,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () async {
                            if (!widget.isAccountDeletionFlow) {
                              if (await context
                                  .read<MyProvider>()
                                  .loginWithMobile(
                                    mobile: widget.mobileNumber,
                                    sendOnWhatsapp: whatsappChecked,
                                  )) {
                                setState(() {
                                  showResend = false;
                                  myDuration = const Duration(seconds: 10);
                                });
                                startTimer();

                                if (!context.mounted) return;
                                snak(context, 'Resent OTP');
                              }
                            } else {
                              if (await context
                                  .read<MyProvider>()
                                  .sendOtpForAccountDeletion(
                                    mobile: widget.mobileNumber,
                                    sendOnWhatsapp: whatsappChecked,
                                  )) {
                                setState(() {
                                  showResend = false;
                                  myDuration = const Duration(seconds: 10);
                                });
                                startTimer();

                                if (!context.mounted) return;
                                snak(context, 'Resent OTP');
                              }
                            }
                          },
                      ),
                    if (!showResend)
                      TextSpan(
                          text: '$minutes:$seconds',
                          style: const TextStyle(color: green))
                  ],
                ),
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: isLoading ? null : _verify,
                style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(50)),
                child: isLoading
                    ? LoadingAnimationWidget.staggeredDotsWave(
                        color: Theme.of(context).colorScheme.onSurface,
                        size: 20,
                      )
                    : Text(translate('continue')),
              )
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _verify() async {
    FocusScope.of(context).unfocus();

    setState(() {
      isLoading = true;
    });
    if (!widget.isAccountDeletionFlow) {
      try {
        if (await context.read<MyProvider>().verifyOtp(optController.text)) {
          if (!mounted) return;
          if (context.read<MyProvider>().registrationToken == null) {
            popAll(context);
            context.go('/');
          } else {
            replace(
                context,
                const UserProfileScreen(
                    userProfileType: UserProfileType.create));
          }
        } else {
          if (!mounted) return;
          snak(context, 'Couldn\'t verify OTP');
          setState(() {
            isLoading = false;
          });
        }
      } catch (e) {
        snak(context, 'Something went wrong');
        setState(() {
          isLoading = false;
        });
      } finally {}
    } else {
      try {
        if (await context
            .read<MyProvider>()
            .verifyOtpForAccountDeletion(optController.text)) {
          if (!mounted) return;
          if (context.read<MyProvider>().codeExpired) {
            snak(context, 'Verification code expired');
          } else if (context.read<MyProvider>().invalidOtp) {
            snak(context, 'Invalid OTP');
          } else {
            pop(context, true);
          }
          setState(() {
            isLoading = false;
          });
        } else {
          if (!mounted) return;
          snak(context, 'Couldn\'t verify OTP');
          setState(() {
            isLoading = false;
          });
        }
      } catch (e) {
        logger.e('Verify OTP error: $e');
        snak(context, 'Something went wrong');
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void codeUpdated() {
    if (code != null) {
      setState(() {
        optController.text = code!;
      });
      _verify();
    }
  }

  @override
  void dispose() {
    cancel();

    timer.cancel();

    super.dispose();
  }
}
