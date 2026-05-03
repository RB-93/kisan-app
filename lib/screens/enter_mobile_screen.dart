import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/device_size/size_config.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/helpers/pop_ups.dart';
import 'package:kisan_lite/screens/otp_screen.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:sms_autofill/sms_autofill.dart';
import 'package:url_launcher/url_launcher.dart';

import '../environments/environment.dart';
import '../localisation/languages.dart';
import '../providers/login_provider.dart';

class EnterMobileScreen extends StatefulWidget {
  const EnterMobileScreen({super.key});

  static Page page({LocalKey? key}) =>
      MaterialPage(child: const EnterMobileScreen(), key: key);

  @override
  State<EnterMobileScreen> createState() => _EnterMobileScreenState();
}

class _EnterMobileScreenState extends State<EnterMobileScreen> {
  TextEditingController mobileController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool sendOnWhatsapp = true;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    // getPhoneHint();
    context.read<MyProvider>().getAppHash();
  }

  Future<void> getPhoneHint() async {
    try {
      final number = await SmsAutoFill().hint;

      if (number != null) {
        final formatedNumber = number.substring(number.length - 10);
        mobileController.text = formatedNumber;
        mobileController.selection = TextSelection.fromPosition(
            TextPosition(offset: mobileController.text.length));
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(translate('mobile_login')),
        leading: IconButton(
          onPressed: () {
            pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Center(
            child: Column(
              children: [
                const SizedBox(height: 20),
                Text(
                  translate(
                      'please_enter_your_mobile_number_n_we_will_send_a_6_digit_code_non_this_number_for_verification'),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Form(
                  key: _formKey,
                  child: Container(
                    constraints: BoxConstraints(maxWidth: Tablet.maxWidth),
                    child: Row(
                      children: [
                        const Text(
                          '🇮🇳 +91 ',
                          style: TextStyle(
                            color: green,
                            fontSize: 20,
                          ),
                        ),
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(
                              hintText: 'Enter mobile number',
                            ),
                            autofocus: true,
                            controller: mobileController,
                            textAlign: TextAlign.center,
                            onFieldSubmitted: (_) {
                              _continue();
                            },
                            keyboardType: TextInputType.number,
                            style: const TextStyle(
                              color: green,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10)
                            ],
                            validator: (val) {
                              if (val != null && val.length != 10) {
                                return translate('enter_valid_mobile');
                              }

                              int firstDigit = int.parse(val!.substring(0, 1));

                              if (firstDigit < 6) {
                                if (env == Environment.qa) {
                                  return null;
                                }

                                /// For test numbers to be valid on production
                                if (firstDigit == 1) {
                                  return null;
                                }
                                return translate('invalid_number_start');
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Gap(defaultPadding),
                CheckboxListTile(
                  value: sendOnWhatsapp,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Row(
                    children: [
                      Expanded(
                          child: Text(translate('receive_otp_on_whatsapp'))),
                      SvgPicture.asset(
                        "assets/icons/whatsapp_green.svg",
                        height: 30,
                      ),
                    ],
                  ),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() {
                        sendOnWhatsapp = val;
                      });
                    }
                  },
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: isLoading ? null : _continue,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(defaultBorderRadius),
                    ),
                  ),
                  child: isLoading
                      ? LoadingAnimationWidget.staggeredDotsWave(
                          color: Theme.of(context).colorScheme.onSurface,
                          size: 20,
                        )
                      : Text(translate('continue')),
                ),
                const SizedBox(height: 20),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                          text:
                              '${translate('by_clicking_on_this_button_you_agree_with_the')} '),
                      TextSpan(
                        text: translate('terms_conditions'),
                        style: const TextStyle(
                            decoration: TextDecoration.underline),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () async {
                            if (!await launchUrl(
                                Uri.parse(
                                    'https://kisan.net/t&c/index.html#one'),
                                mode: LaunchMode.externalApplication)) {
                              throw Exception('Could not launch ');
                            }
                            // launchUrl(Uri.parse('https://kisan.net/t&c/'));
                          },
                      ),
                      TextSpan(text: ' ${translate('and')} '),
                      TextSpan(
                          text: translate('privacy_policy'),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () async {
                              //  launchUrl('');
                              if (!await launchUrl(
                                  Uri.parse(
                                      'https://kisan.net/t&c/index.html#second'),
                                  mode: LaunchMode.externalApplication)) {
                                throw Exception('Could not launch ');
                              }
                            },
                          style: const TextStyle(
                              decoration: TextDecoration.underline)),
                      TextSpan(text: ' ${translate('of_kisan')}'),
                    ],
                    style: const TextStyle(fontSize: 10),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _continue() async {
    FocusScope.of(context).unfocus();

    if (_formKey.currentState!.validate()) {
      try {
        setState(() {
          isLoading = true;
        });
        if (await context.read<MyProvider>().loginWithMobile(
              mobile: mobileController.text,
              sendOnWhatsapp: sendOnWhatsapp,
            )) {
          if (!mounted) return;
          push(
              context,
              OTPScreen(
                mobileNumber: mobileController.text,
                whatsappChecked: sendOnWhatsapp,
              ));
          setState(() {
            isLoading = false;
          });
        } else {
          if (!mounted) return;
          snak(context, 'Couldn\'t send OTP');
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
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    if (!kIsWeb) {
      SmsAutoFill().unregisterListener();
    }

    super.dispose();
  }
}
