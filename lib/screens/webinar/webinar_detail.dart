import 'dart:async';
import 'dart:io';
import 'package:add_2_calendar/add_2_calendar.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
// import 'package:gr_zoom/gr_zoom.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/device_size/size_config.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/helpers/pop_ups.dart';
import 'package:kisan_lite/helpers/prefs_util.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:kisan_lite/model/webinar.dart';
import 'package:kisan_lite/providers/homescreen_provider.dart';
import 'package:kisan_lite/providers/webinar_provider.dart';
import 'package:kisan_lite/screens/company_details_screen.dart';
import 'package:kisan_lite/screens/webinar/congrats_screen.dart';
import 'package:kisan_lite/screens/webinar/constants.dart';
import 'package:kisan_lite/screens/webinar/questionnaire_widget.dart';
import 'package:kisan_lite/widgets/app_shimmers.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sn_progress_dialog/sn_progress_dialog.dart';
import 'package:http/http.dart' as http;

import '../../environments/environment.dart';
import '../../helpers/logger.dart';
import '../../helpers/multi_event/kisan_register/helper/constants.dart';
import '../../helpers/multi_event/kisan_register/kisan_register.dart';
import '../../model/countdown_model.dart';
import '../../routers/router.dart';
import '../../widgets/white_text.dart';

SharePlus sharePlus = SharePlus.instance;

class WebinarDetail extends StatelessWidget {
  const WebinarDetail({
    super.key,
    required this.webinarId,
    required this.webinarData,
  });

  final int webinarId;

  final Webinar webinarData;

  static Page page({LocalKey? key, required int wId, required webinarData}) =>
      MaterialPage(
        child: WebinarDetail(webinarId: wId, webinarData: webinarData),
        key: key,
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Column(
                children: [
                  Image.network(
                    webinarData.imagePathMedium!,
                    width: SizeConfig.width,
                    fit: BoxFit.fill,
                    frameBuilder:
                        (
                          BuildContext context,
                          Widget child,
                          int? frame,
                          bool wasSynchronouslyLoaded,
                        ) {
                          if (wasSynchronouslyLoaded) {
                            return child;
                          }
                          return AnimatedOpacity(
                            opacity: frame == null ? 0 : 1,
                            duration: const Duration(seconds: 1),
                            curve: Curves.easeOut,
                            child: child,
                          );
                        },
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        'assets/images/cover_placeholder.png',
                        width: SizeConfig.width,
                        fit: BoxFit.fill,
                      );
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.all(defaultPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                webinarData.title,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const Gap(defaultPadding / 2),
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  defaultBorderRadius / 3,
                                ),
                                image: DecorationImage(
                                  image: AssetImage(
                                    'assets/images/filter/${webinarData.language}.png',
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Gap(defaultPadding),
                        Row(
                          children: [
                            Container(
                              width: 43,
                              height: 43,
                              alignment: Alignment.center,
                              padding: const EdgeInsets.all(defaultPadding / 2),
                              decoration: BoxDecoration(
                                color: grey.shade300,
                                borderRadius: BorderRadius.circular(
                                  defaultBorderRadius / 3,
                                ),
                              ),
                              child: FaIcon(
                                FontAwesomeIcons.solidCalendar,
                                color: grey.shade500,
                                size: 20,
                              ),
                            ),
                            const Gap(defaultPadding),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  webinarData.getDayAndDate,
                                  style: TextStyle(
                                    color: grey.shade400,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  webinarData.getDayAndTime.split(', ').last,
                                  style: TextStyle(
                                    color: grey.shade400,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const Gap(defaultPadding * 2),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              translate('about_the_event'),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Gap(defaultPadding / 2),
                            HtmlWidget(
                              webinarData.about ?? '',
                              textStyle: const TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                        const Gap(defaultPadding * 2),
                        ListTile(
                          onTap: () => push(
                            context,
                            CompanyDetailsScreen(
                              companyId: webinarData.userId!,
                            ),
                          ),
                          contentPadding: EdgeInsets.zero,
                          minVerticalPadding: defaultPadding,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              defaultBorderRadius - 5,
                            ),
                          ),
                          leading: Container(
                            width: 55,
                            height: 55,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                defaultBorderRadius - 5,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: grey,
                                  offset: Offset(0, 1),
                                  blurRadius: 2,
                                ),
                              ],
                              image: DecorationImage(
                                image:
                                    webinarData.imageBigthumbUrl != null &&
                                        webinarData.imageBigthumbUrl != ''
                                    ? NetworkImage(
                                        webinarData.imageBigthumbUrl!,
                                      )
                                    : const AssetImage(
                                            'assets/images/defaultprofileorganization.jpg',
                                          )
                                          as ImageProvider,
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          title: Row(
                            children: [
                              Text(
                                webinarData.organisationName ?? 'null',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          trailing: const Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              ActionButtons(webinar: webinarData),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Consumer<WebinarProvider>(
        builder: (BuildContext context, WebinarProvider wP, _) {
          return SizedBox(
            height:
                wP.isPaidWebinar &&
                    !wP.isRegisteredWebinar &&
                    !wP.isEndedWebinar
                ? 65 + defaultPadding * 3.2
                : 65 + defaultPadding * 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: defaultPadding,
                vertical: defaultPadding,
              ),
              child: ButtonControllerWidget(webinarData: webinarData, wP: wP),
            ),
          );
        },
      ),
    );
  }
}

// class ZoomMeetingScreen extends StatefulWidget {
//   const ZoomMeetingScreen(this.webinarData, {super.key});

//   final Webinar webinarData;

//   @override
//   State<ZoomMeetingScreen> createState() => _ZoomMeetingScreenState();
// }

// class _ZoomMeetingScreenState extends State<ZoomMeetingScreen> {
//   List<String> _meetingStatus = ["Idle"];

//   List<int> initZoomResult = [];

//   List meetStatus = [];
//   @override
//   void initState() {
//     super.initState();
//     //_meetingStatus.clear();
//     initZoomResult.clear();
//     // initializeZoom();
//     // _setupMeetingStatusStream();
//   }

//   Future<void> initializeZoom() async {
//     _meetingStatus.clear();
//     final tokenIssueTimestamp =
//         widget.webinarData.parsedStartDate.millisecondsSinceEpoch ~/
//             Duration.millisecondsPerSecond;
//     final tokenExpireTimestamp =
//         ((widget.webinarData.parsedEndDate.add(const Duration(minutes: 30)))
//                 .millisecondsSinceEpoch) ~/
//             Duration.millisecondsPerSecond;
//     String jwtToken = generateJWT(
//       tokenIssueTimestamp,
//       tokenExpireTimestamp,
//     );
//     await ZoomPlatformChannel.initializeZoomWithJWT(jwtToken)
//         .then((result) async {
//       if (result[0] == 0) {
//         ZoomPlatformChannel.getMeetingStatusStream().listen((status) {
//           setState(() {
//             // _meetingStatus = status as List<String>;
//             _meetingStatus.add(status);
//           });
//           logger.i('[Meeting Status Stream] : \n${status} \n${status}');
//           // _meetingStatus.add(status);
//           if (_meetingStatus
//               .any((element) => element == 'MEETING_STATUS_INMEETING')) {
//             for (var i in _meetingStatus) {
//               if (i == 'MEETING_STATUS_WAITINGFORHOST') {
//                 _meetingStatus.remove(i);
//                 break;
//               }
//             }
//           }

//           if (status == 'MEETING_STATUS_FAILED') {
//             if (!mounted) return;
//             snak(context,
//                 'Webinar join failed,\nplease contact to KISAN Admin.');
//             return;
//           } else if (status == 'MEETING_STATUS_INMEETING') {
//             logJoinEntry();
//             logger.i('-------JOIN tracking api called');
//             if (!mounted) return;
//             snak(context, 'webinar tracking join success');
//           } else {
//             if (status == "MEETING_STATUS_DISCONNECTING" &&
//                 status != "MEETING_STATUS_ENDED") {
//               if (_meetingStatus.any(
//                   (element) => element == 'MEETING_STATUS_WAITINGFORHOST')) {
//                 if (!mounted) return;
//                 snak(context, 'Webinar host has not joined yet');
//                 return;
//               } else {
//                 if (_meetingStatus
//                     .any((element) => element == 'MEETING_STATUS_INMEETING')) {
//                   logLeaveEntry();
//                   logger.i('-------LEAVE tracking api called');
//                   if (!mounted) return;
//                   snak(context, 'webinar tracking leave success');

//                   if (!mounted) return;
//                   // push(
//                   //   context,
//                   //   WebinarThanksScreen(webinarData: widget.webinarData),
//                   // );
//                 }
//               }
//               ZoomPlatformChannel.getMeetingStatusStream().drain();
//             }
//           }
//         });
//         await ZoomPlatformChannel.joinMeeting(
//           widget.webinarData.meetingId!,
//           widget.webinarData.meetingPassword!,
//           '${kProfile.firstName} ${kProfile.lastName}',
//         );
//       }
//     }).catchError((error, stackTrace) {
//       logger.e('Error in Join webinar', error: error, stackTrace: stackTrace);
//     });
//   }

//   // void _setupMeetingStatusStream() {
//   //   ZoomPlatformChannel.getMeetingStatusStream().listen((status) {
//   //     setState(() {
//   //       _meetingStatus = status;
//   //     });
//   //     logger.d('Meeting status:$_meetingStatus');
//   //   });
//   // }

//   /// Call to native Zoom SDK `joinMeeting` method
//   ///
//   /// This method was renamed as `joinWebinar` for sake of WebinarDetail context.
//   Future<void> joinWebinar() async {
//     final result = await ZoomPlatformChannel.joinMeeting(
//       widget.webinarData.meetingId!,
//       widget.webinarData.meetingPassword!,
//       '${kProfile.firstName} ${kProfile.lastName}',
//     );

//     ZoomPlatformChannel.getMeetingStatusStream().listen((status) {
//       setState(() {
//         _meetingStatus = status as List<String>;
//       });
//       if (result) {
//         if (_meetingStatus == 'MEETING_STATUS_FAILED') {
//           if (!mounted) return;
//           snak(context, 'Webinar join failed,\nplease contact to KISAN Admin.');
//           return;
//         } else if (_meetingStatus == 'MEETING_STATUS_INMEETING') {
//           // logJoinEntry();
//           if (!mounted) return;
//           snak(context, 'webinar tracking join success');
//         } else {
//           if (_meetingStatus == "MEETING_STATUS_DISCONNECTING" &&
//               _meetingStatus != "MEETING_STATUS_ENDED") {
//             if (_meetingStatus == 'MEETING_STATUS_WAITINGFORHOST') {
//               if (!mounted) return;
//               snak(context, 'Webinar host has not joined yet');
//               return;
//             } else {
//               if (_meetingStatus == 'MEETING_STATUS_INMEETING') {
//                 // logLeaveEntry();
//                 if (!mounted) return;
//                 snak(context, 'webinar tracking leave success');

//                 push(
//                   context,
//                   WebinarThanksScreen(webinarData: widget.webinarData),
//                 );
//               }
//             }
//             // grZoomPlugin.onMeetingStateChanged.drain();
//           }
//         }
//       }
//       logger.d('Meeting status:$_meetingStatus');
//     });
//   }

//   logJoinEntry() async {
//     try {
//       final result = await context
//           .read<WebinarProvider>()
//           .webinarJoinTracking(webinarId: widget.webinarData.id);

//       if (result == 'true') {
//         logger.i('Webinar join entry logged for the user');
//       } else {
//         logger.f('Webinar join entry not logged for the user');
//       }
//     } catch (e, s) {
//       logger.e('Webinar join log entry API failed: $e\n$s');
//     }
//   }

//   logLeaveEntry() async {
//     try {
//       final result = await context
//           .read<WebinarProvider>()
//           .webinarLeaveTracking(webinarId: widget.webinarData.id);

//       if (result == 'true') {
//         logger.i('Webinar leave entry logged for the user');
//       } else {
//         logger.f('Webinar leave entry not logged for the user');
//       }
//     } catch (e, s) {
//       logger.e('Webinar leave log entry API failed: $e\n$s');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: initializeZoom,
//       child: Column(
//         children: [
//           Text('Meeting Status: $_meetingStatus'),
//           const Text('Join Meeting'),
//         ],
//       ),
//     );
//   }
// }

class CallBackButton extends StatelessWidget {
  const CallBackButton({super.key, required this.webinarData});

  final Webinar webinarData;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () async {
        bool? emailSheetPopResult = true;
        if (context.read<HomeScreenProvider>().profile!.email == null ||
            context.read<HomeScreenProvider>().profile!.email == '') {
          emailSheetPopResult = false;

          emailSheetPopResult = await showModalBottomSheet<bool?>(
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            builder: (context) {
              return const GetEmailBottomSheet();
            },
          );
        }

        if (emailSheetPopResult ?? false) {
          if (PrefsUtil.prefs.getBool('showCallBackDialog') == null ||
              PrefsUtil.prefs.getBool('showCallBackDialog') == true) {
            if (!context.mounted) return;
            final Map<String, dynamic>? popResult =
                await showModalBottomSheet<Map<String, dynamic>>(
                  context: context,
                  isScrollControlled: false,
                  useSafeArea: true,
                  builder: (context) {
                    return CallbackSlideBottomSheet(webinarData);
                  },
                );
            if (popResult != null) {
              await PrefsUtil.prefs.setBool(
                'showCallBackDialog',
                !popResult['popped_with_checked'],
              );

              if (popResult['pressed_ok'] == true) {
                if (!context.mounted) return;
                final msg = await context
                    .read<WebinarProvider>()
                    .webinarCallBack(webinarId: webinarData.id!);

                if (msg == "Request added successfully") {
                  if (!context.mounted) return;
                  snak(context, msg);
                } else {
                  if (!context.mounted) return;
                  snak(context, msg);
                }
              }
            } else {
              await PrefsUtil.prefs.setBool('showCallBackDialog', true);
            }
          } else {
            if (!context.mounted) return;
            final msg = await context.read<WebinarProvider>().webinarCallBack(
              webinarId: webinarData.id!,
            );

            if (msg == "Request added successfully") {
              if (!context.mounted) return;
              snak(context, msg);
            } else {
              if (!context.mounted) return;
              snak(context, msg);
            }
          }
        }
      },
      style: IconButton.styleFrom(
        elevation: 4,
        shadowColor: grey.withValues(alpha: 0.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(defaultBorderRadius),
        ),
        backgroundColor: faintYellow,
        fixedSize: const Size.square(65),
        minimumSize: const Size.square(65),
      ),
      icon: const Icon(Icons.phone_callback_rounded),
    );
  }
}

class GetEmailBottomSheet extends StatefulWidget {
  const GetEmailBottomSheet({super.key});

  @override
  State<GetEmailBottomSheet> createState() => _GetEmailBottomSheetState();
}

class _GetEmailBottomSheetState extends State<GetEmailBottomSheet> {
  final TextEditingController emailController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              onPressed: () => pop(context),
              icon: const Icon(Icons.close_rounded, color: black),
            ),
          ),
          const Gap(defaultPadding * 2),
          const Text(
            "Please confirm your email",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Gap(defaultPadding),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: defaultPadding,
              vertical: defaultPadding,
            ),
            child: Form(
              key: _formKey,
              child: TextFormField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                onEditingComplete: () {
                  FocusScope.of(context).unfocus();
                },
                inputFormatters: [
                  LengthLimitingTextInputFormatter(254),
                  FilteringTextInputFormatter(
                    RegExp("[a-z A-Z 0-9 @_.-]"),
                    allow: true,
                    // replacementString: ' ',
                  ),
                ],
                validator: (val) {
                  if (val != null && val.trim().isNotEmpty) {
                    const regex = r'^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+$';
                    bool isValid = RegExp(regex).hasMatch(val);
                    bool isValidPackage = EmailValidator.validate(val);

                    if (!isValidPackage || !isValid) {
                      return 'invalid_email'.tr();
                    }
                  } else {
                    return 'invalid_email'.tr();
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  labelText: 'Email address',
                  border: OutlineInputBorder(),
                  floatingLabelBehavior: FloatingLabelBehavior.auto,
                  floatingLabelStyle: TextStyle(),
                  suffixIcon: Icon(Icons.email),
                ),
              ),
            ),
          ),
          const Gap(defaultPadding),
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            width: !isLoading ? SizeConfig.width - defaultPadding * 2 : 60,
            decoration: BoxDecoration(
              shape: !isLoading ? BoxShape.rectangle : BoxShape.circle,
            ),
            child: ElevatedButton(
              onPressed: () async {
                if (!isLoading) {
                  if (_formKey.currentState!.validate()) {
                    setState(() {
                      isLoading = true;
                    });
                    final result = await context
                        .read<HomeScreenProvider>()
                        .updateProfile(
                          firstName: kProfile.firstName,
                          lastName: kProfile.lastName,
                          state: kProfile.state,
                          city: kProfile.city,
                          optInWhatsapp: kProfile.whatsAppOpted!,
                          email: emailController.text,
                          emailSource: kProfile.emailSource,
                          imageUrl: kProfile.image,
                        );

                    try {
                      if (!context.mounted) return;
                      await context.read<HomeScreenProvider>().getProfile();

                      if (!context.mounted) return;
                      await KisanEvent.configure(
                        bearer: 'Bearer ${loginInfo.token!}',
                        clientId: clientId,
                        clientSecrete: clientSecret,
                        lang: context
                            .read<LanguageProvider>()
                            .selectedLanguageKey,
                        source: source,
                        razorPayKey: razorpayID,
                      );
                    } catch (e, s) {
                      logger.e('Error in fetching profile data:: $e\n$s');
                    }

                    if (result) {
                      setState(() {
                        isLoading = false;
                      });
                      if (!context.mounted) return;
                      pop(context, true);
                    }
                  }
                } else {
                  null;
                }
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(defaultBorderRadius),
                ),
                fixedSize: Size(SizeConfig.width - defaultPadding * 2, 65),
                backgroundColor: yellow,
              ),
              child: !isLoading
                  ? const Text(
                      'CONTINUE',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    )
                  : const CentralProgressIndicator(),
            ),
          ),
          const Gap(defaultPadding),
        ],
      ),
    );
  }
}

class CallbackSlideBottomSheet extends StatelessWidget {
  CallbackSlideBottomSheet(this.webinarData, {super.key});

  final Webinar webinarData;
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(defaultPadding),
      child: Column(
        children: [
          const Text(
            'Your mobile number\nand profile details\nwill be shared with',
            style: TextStyle(fontWeight: FontWeight.w300, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const Gap(defaultPadding),
          const Text(
            'Sonalika Tractors',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Gap(defaultPadding / 2),
          const Text(
            'You should receive a call from them.',
            style: TextStyle(color: grey, fontWeight: FontWeight.w300),
          ),
          const Gap(defaultPadding),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: white,
                backgroundImage: kProfile.image != null && kProfile.image != ''
                    ? NetworkImage(kProfile.image!)
                    : const AssetImage('assets/images/default_profile.png')
                          as ImageProvider,
              ),
              Image.asset("assets/images/arrow.png", width: 27, height: 22),
              CircleAvatar(
                radius: 50,
                backgroundColor: white,
                backgroundImage:
                    webinarData.imageBigthumbUrl != null &&
                        webinarData.imageBigthumbUrl != ''
                    ? NetworkImage(webinarData.imageBigthumbUrl!)
                    : const AssetImage(
                            '/assets/images/defaultprofileorganization.jpg',
                          )
                          as ImageProvider,
              ),
            ],
          ),
          const Gap(defaultPadding),
          StatefulBuilder(
            builder: (context, setState) {
              return CheckboxListTile(
                tileColor: Colors.transparent,
                selectedTileColor: Colors.transparent,
                value: isSelected,
                onChanged: (value) async {
                  setState(() => isSelected = value ?? false);
                },
                controlAffinity: ListTileControlAffinity.leading,
                checkboxShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                  side: const BorderSide(width: 2, color: grey),
                ),
                title: const Text(
                  'Do not show this message again.',
                  style: TextStyle(
                    color: grey,
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              );
            },
          ),
          const Spacer(),
          FittedBox(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () => pop(context),
                  style: TextButton.styleFrom(
                    foregroundColor: black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(defaultBorderRadius),
                    ),
                    fixedSize: Size(SizeConfig.width / 2, 65),
                  ),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(fontWeight: FontWeight.w300, fontSize: 20),
                  ),
                ),
                const Gap(defaultPadding / 2),
                TextButton(
                  onPressed: () {
                    final popResult = {
                      "pressed_ok": true,
                      "popped_with_checked": isSelected,
                    };
                    pop(context, popResult);
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(defaultBorderRadius),
                    ),
                    fixedSize: Size(SizeConfig.width / 2, 65),
                  ),
                  child: const WText('Okay'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ButtonControllerWidget extends StatefulWidget {
  const ButtonControllerWidget({
    super.key,
    required this.webinarData,
    required this.wP,
  });

  final Webinar webinarData;
  final WebinarProvider wP;

  @override
  State<ButtonControllerWidget> createState() => _ButtonControllerWidgetState();
}

class _ButtonControllerWidgetState extends State<ButtonControllerWidget>
    with TickerProviderStateMixin {
  List<Answer>? questionnaireResponse = [];

  bool isLoading = true;

  final Razorpay _razorpay = Razorpay();

  CountdownModel? _countdown;

  late List<AnimationController> _secondsAnimations;
  late List<AnimationController> _minutesAnimations;
  late List<AnimationController> _hoursAnimations;
  late List<AnimationController> _daysAnimations;

  /// a list to store all animation controllers to make it easier when we want
  /// to operate on all of them
  late final List<AnimationController> _clockAnimations = [
    ..._secondsAnimations,
    ..._minutesAnimations,
    ..._hoursAnimations,
    ..._daysAnimations,
  ];

  Timer? timer;

  // Zoom grZoomPlugin = Zoom();

  List meetStatus = [];

  @override
  void dispose() {
    if (_countdown != null) {
      _countdown!.dispose();
      for (final controller in _clockAnimations) {
        controller.dispose();
      }
    }
    super.dispose();
  }

  @override
  void initState() {
    _init();
    super.initState();
  }

  Future<void> _init() async {
    await context.read<WebinarProvider>().getWebinarDetails(
      webinarId: widget.webinarData.id!,
    );

    if (widget.wP.isRegisteredWebinar && !widget.wP.isEndedWebinar) {
      if (isUnderThreeMins && !widget.wP.isEndedWebinar) {
        widget.wP.setWebinarState('live');
      } else {
        if (!mounted) return;
        _countdown = CountdownModel(
          scheduledTime: widget.wP.st!,
          context: context,
        );

        _secondsAnimations = [
          _buildClockAnimation(this), // tens
          _buildClockAnimation(this), // ones
        ];
        _minutesAnimations = [
          _buildClockAnimation(this), // tens
          _buildClockAnimation(this), // ones
        ];
        _hoursAnimations = [
          _buildClockAnimation(this), // tens
          _buildClockAnimation(this), // ones
        ];
        _daysAnimations = [
          _buildClockAnimation(this), // hundreds
          _buildClockAnimation(this), // tens
          _buildClockAnimation(this), // ones
        ];

        context.read<WebinarProvider>().startTimer(
          this,
          ctd: _countdown,
          sa: _secondsAnimations,
          ma: _minutesAnimations,
          ha: _hoursAnimations,
          da: _daysAnimations,
        );
        _countdown!.stream.listen(_animateDigits);
      }
    }

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);

    if (isLoading) {
      setState(() {
        isLoading = false;
      });
    }
  }

  AnimationController _buildClockAnimation(TickerProvider tickerProvider) {
    return AnimationController(
      vsync: tickerProvider,
      duration: const Duration(milliseconds: 750),
    );
  }

  void _animateLeftDigit(
    int prev,
    int current,
    AnimationController controller,
  ) {
    final prevFirstDigit = (prev / 10).floor();
    final currentFirstDigit = (current / 10).floor();
    if (prevFirstDigit != currentFirstDigit) {
      controller.forward();
    }
  }

  void _animateDigits(Countdown countdown) {
    // reset all digits position
    for (final controller in _clockAnimations) {
      controller.reset();
    }

    // move the ones digit
    if (countdown.currentDiff.seconds != countdown.nextDiff.seconds) {
      _secondsAnimations[1].forward();
    }
    if (countdown.currentDiff.minutes != countdown.nextDiff.minutes) {
      _minutesAnimations[1].forward();
    }
    if (countdown.currentDiff.hours != countdown.nextDiff.hours) {
      _hoursAnimations[1].forward();
    }
    if (countdown.currentDiff.days != countdown.nextDiff.days) {
      _daysAnimations[2].forward();
    }

    // move the tens digit
    if (countdown.currentDiff.days != countdown.nextDiff.days) {
      _daysAnimations[1].forward();
    }

    // move the 1st digit of the seconds segment
    _animateLeftDigit(
      countdown.currentDiff.seconds,
      countdown.nextDiff.seconds,
      _secondsAnimations[0],
    );

    // move the 1st digit of the minutes segment
    _animateLeftDigit(
      countdown.currentDiff.minutes,
      countdown.nextDiff.minutes,
      _minutesAnimations[0],
    );

    // move the 1st digit of the hours segment
    _animateLeftDigit(
      countdown.currentDiff.hours,
      countdown.nextDiff.hours,
      _hoursAnimations[0],
    );

    // move the 1st digit of the days segment
    _animateLeftDigit(
      countdown.currentDiff.days,
      countdown.nextDiff.days,
      _daysAnimations[0],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WebinarProvider>(
      builder: (BuildContext context, WebinarProvider wP, _) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            !isLoading
                ? wP.state != WebinarState.completed
                      ? wP.isCallBackWebinar
                            ? Align(
                                alignment: Alignment.bottomCenter,
                                child: CallBackButton(
                                  webinarData: wP.webinarData!,
                                ),
                              )
                            : const SizedBox.shrink()
                      : const SizedBox.shrink()
                : const ShimmerContainer(
                    height: 65,
                    width: 65,
                    borderRadius: defaultBorderRadius,
                  ),
            Column(
              children: [
                !isLoading
                    ? wP.isPaidWebinar &&
                              !wP.isRegisteredWebinar &&
                              !wP.isEndedWebinar
                          ? Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(
                                'Pay ₹ ${widget.webinarData.price ?? '-'}',
                                style: const TextStyle(),
                              ),
                            )
                          : const SizedBox.shrink()
                    : const ShimmerContainer(
                        height: 15,
                        width: 50,
                        borderRadius: defaultBorderRadius,
                      ),
                !isLoading
                    ? ElevatedButton(
                        onPressed: () {
                          snak(context, 'Feature will be available soon.');
                        },
                        style: ElevatedButton.styleFrom(
                          elevation: 4,
                          shadowColor: grey.withValues(alpha: 0.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              defaultBorderRadius,
                            ),
                          ),
                          backgroundColor: wP.btnColor,
                          foregroundColor: black.withValues(alpha: 0.5),
                          minimumSize: Size(
                            wP.state != WebinarState.completed
                                ? widget.wP.isCallBackWebinar
                                      ? 280
                                      : SizeConfig.width - defaultPadding * 2
                                : SizeConfig.width - defaultPadding * 2,
                            65,
                          ),
                        ),
                        child: wP.getTextWidget,
                      )
                    : const Expanded(
                        child: ShimmerContainer(
                          height: 65,
                          width: 280,
                          borderRadius: defaultBorderRadius,
                        ),
                      ),
              ],
            ),
          ],
        );
      },
    );
  }

  bool get isUnderThreeMins {
    return widget.wP.st!.difference(DateTime.now()).inSeconds <=
        const Duration(minutes: 3).inSeconds;
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    setState(() {
      isLoading = true;
    });

    final success = await context.read<WebinarProvider>().verifyPaymentWebinar(
      razorpayPaymentId: response.paymentId!,
      razorpayOrderId: response.orderId!,
      razorpaySignature: response.signature!,
      webinarId: widget.webinarData.id!,
    );

    setState(() {
      isLoading = false;
    });

    if (success == "true") {
      if (widget.wP.isQuestionnaireWebinar) {
        if (!mounted) return;
        final questionApiResult = await context
            .read<WebinarProvider>()
            .submitRegiterQue(
              webinarId: widget.webinarData.id!,
              answers: questionnaireResponse,
            );

        if (questionApiResult == 'false') {
          if (!mounted) return;
          snak(context, 'Error in Submitting Questionnaires!');
        }
      }
      widget.wP.isLiveWebinar || isUnderThreeMins
          ? await statrtmeet()
          : await add2Calender().then((value) async {
              if (value) {
                if (!mounted) return;
                await push(
                  context,
                  WebinarCongratsScreen(webinarData: widget.webinarData),
                );
              }
            });
      if (isLoading == false) {
        setState(() {
          isLoading = true;
        });
        _init();
      }
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    snak(context, 'Payment failed');
  }

  Future<void> webinarRegister(
    int webId,
    Webinar webinarData,
    WebinarProvider wP, {
    bool isQuestionnaireWebinar = false,
  }) async {
    String msg = '';
    ProgressDialog pd = ProgressDialog(context: context);
    pd.show(max: 100, msg: 'Loading...');

    if (!wP.isPaidWebinar) {
      msg = await context.read<WebinarProvider>().freeWebinarRegister(
        webinarId: webId,
      );

      pd.close();
      if (msg == "Success Data") {
        if (wP.isQuestionnaireWebinar) {
          if (!mounted) return;
          final questionApiResult = await context
              .read<WebinarProvider>()
              .submitRegiterQue(
                webinarId: webId,
                answers: questionnaireResponse,
              );

          if (questionApiResult == 'false') {
            if (!mounted) return;
            snak(context, 'Error in Submitting Questionnaires!');
          }
        }
        wP.isLiveWebinar || isUnderThreeMins
            ? await statrtmeet()
            : await add2Calender().then((value) async {
                if (value) {
                  if (!mounted) return;
                  await push(
                    context,
                    WebinarCongratsScreen(webinarData: widget.webinarData),
                  );
                }
              });
        if (isLoading == false) {
          setState(() {
            isLoading = true;
          });
          _init();
        }
      } else {
        if (!mounted) return;
        snak(context, msg);
      }
    } else {
      final msg = await context.read<WebinarProvider>().createorderWebinar(
        webinarId: webId,
      );
      if (msg == "Order Created Success") {
        openCheckout(webinarData.price ?? "0");

        pd.close();
      } else {
        pd.close();
        if (!mounted) return;
        snak(context, msg);
      }
    }
  }

  void openCheckout(String amount) async {
    Map<String, Object?> options;

    options = {
      'key': kProfile.razorpayKey,
      'amount': "${amount}00",
      'name': 'KISAN',
      'theme': {'color': '#008940'},
      'description': 'Webinar register',
      'currency': 'INR',
      'order_id': context.read<WebinarProvider>().orderIdWebinar,
      'prefill': {
        'contact': kProfile.phone,
        'email': kProfile.email,
        'name': '${kProfile.firstName} ${kProfile.lastName}',
      },
      'external': {
        'wallets': ['paytm'],
      },
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      logger.e('Error in opening Razorpay window\n$e');
    }
  }

  Future<void> statrtmeet() async {
    var useremail = kProfile.email;
    var meetingId = widget.webinarData.meetingId;
    var meetingpwd = widget.webinarData.meetingPassword;
    var userName = '${kProfile.firstName} ${kProfile.lastName}';
    var eventId = widget.webinarData.id;
    var userId = kProfile.userId;

    await _startzoomMeeting(
      useremail!,
      meetingId!,
      meetingpwd!,
      userName,
      eventId,
      userId,
    );
  }

  Future<bool> add2Calender() async {
    final Event event = Event(
      title: widget.webinarData.title,
      description: widget.webinarData.about,
      startDate: widget.webinarData.parsedStartDate,
      endDate: widget.webinarData.parsedEndDate,
      timeZone: 'IST',
      iosParams: IOSParams(
        reminder: const Duration(minutes: 30),
        url: '$deeplinkDomain${widget.webinarData.id}',
      ),
      androidParams: AndroidParams(
        emailInvites: [
          kProfile.email!,
        ], // on Android, you can add invite emails to your event.
      ),
    );

    var eventAdded = await Add2Calendar.addEvent2Cal(event);
    logger.d('Event Added $eventAdded');
    return eventAdded;
  }

  Future<void> _startzoomMeeting(
    String userEmail,
    String meetID,
    String meetPassword,
    String fullName,
    int? eventId,
    int? userId,
  ) async {
    meetStatus.clear();

    // final tokenIssueTimestamp =
    //     widget.webinarData.parsedStartDate.millisecondsSinceEpoch ~/
    //     Duration.millisecondsPerSecond;
    // final tokenExpireTimestamp =
    //     ((widget.webinarData.parsedEndDate.add(
    //       const Duration(minutes: 30),
    //     )).millisecondsSinceEpoch) ~/
    //     Duration.millisecondsPerSecond;

    try {
      /* ZoomOptions zoomOptions = ZoomOptions(
        domain: "zoom.us",
        jwtToken: generateJWT(
          tokenIssueTimestamp,
          tokenExpireTimestamp,
        ),
        customAndroidUi: true,
      );
      var meetingOptions = ZoomMeetingOptions(
        userId: fullName,
        meetingId: meetID,
        meetingPassword: meetPassword,
        meetingName: widget.webinarData.title,
        displayName: fullName,
        disableDialIn: "true",
        disableDrive: "true",
        disableInvite: "true",
        disableShare: "true",
        noAudio: "false",
        noDisconnectAudio: "false",
      );

      await grZoomPlugin.init(zoomOptions).then((results) async {
        if (results[0] == 0) {
          grZoomPlugin.onMeetingStateChanged.listen((status) async {
            logger.i('[Meeting Status Stream] : \n${status[0]} \n${status[1]}');
            meetStatus.add(await grZoomPlugin.meetingStatus(meetID));

            if (meetStatus
                .any((element) => element[0] == 'MEETING_STATUS_INMEETING')) {
              for (var i in meetStatus) {
                if (i[0] == 'MEETING_STATUS_WAITINGFORHOST') {
                  meetStatus.remove(i);
                  break;
                }
              }
            }

            if (status[0] == 'MEETING_STATUS_FAILED') {
              if (!mounted) return;
              snak(context,
                  'Webinar join failed,\nplease contact to KISAN Admin.');
              return;
            } else if (status[0] == 'MEETING_STATUS_INMEETING') {
              logJoinEntry();
            } else {
              if (status[0] == "MEETING_STATUS_DISCONNECTING" &&
                  status[0] != "MEETING_STATUS_ENDED") {
                if (meetStatus.any((element) =>
                    element[0] == 'MEETING_STATUS_WAITINGFORHOST')) {
                  if (!mounted) return;
                  snak(context, 'Webinar host has not joined yet');
                  return;
                } else {
                  if (meetStatus.any(
                      (element) => element[0] == 'MEETING_STATUS_INMEETING')) {
                    logLeaveEntry();

                    if (!mounted) return;
                    push(
                      context,
                      WebinarThanksScreen(webinarData: widget.webinarData),
                    );
                  }
                }
                grZoomPlugin.onMeetingStateChanged.drain();
              }
            }
          });
          logger.i('listen on event channel');
          await grZoomPlugin
              .joinMeeting(meetingOptions)
              .then((joinMeetingResult) {
            logger.i(
                'joinMeetingResult : $joinMeetingResult --- \nMeeting join success');
          }).catchError((error, stackTrace) {
            logger.e('Error in Join meeting',
                error: error, stackTrace: stackTrace);
          });
        }
      }).catchError((error, stackTrace) {
        logger.e('Error in Initilaizing ZoomSDK',
            error: error, stackTrace: stackTrace);
      }); */
    } catch (e, s) {
      logger.e('Error in setting ZoomSDK options', error: e, stackTrace: s);
    }
  }

  Future<void> logJoinEntry() async {
    try {
      final result = await context.read<WebinarProvider>().webinarJoinTracking(
        webinarId: widget.webinarData.id,
      );

      if (result == 'true') {
        logger.i('Webinar join entry logged for the user');
      } else {
        logger.f('Webinar join entry not logged for the user');
      }
    } catch (e, s) {
      logger.e('Webinar join log entry API failed: $e\n$s');
    }
  }

  Future<void> logLeaveEntry() async {
    try {
      final result = await context.read<WebinarProvider>().webinarLeaveTracking(
        webinarId: widget.webinarData.id,
      );

      if (result == 'true') {
        logger.i('Webinar leave entry logged for the user');
      } else {
        logger.f('Webinar leave entry not logged for the user');
      }
    } catch (e, s) {
      logger.e('Webinar leave log entry API failed: $e\n$s');
    }
  }
}

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key, required this.webinar});

  final Webinar webinar;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: defaultPadding,
        right: defaultPadding,
        top: defaultPadding / 2,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => pop(context),
            style: IconButton.styleFrom(
              // surfaceTintColor: white,
              foregroundColor: white,
              backgroundColor: grey.withValues(alpha: 0.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(defaultBorderRadius),
              ),
              side: const BorderSide(color: Color(0xFFE0E0E0)),
              fixedSize: const Size(55, 55),

              padding: const EdgeInsets.symmetric(horizontal: 20),
            ),
            icon: const Icon(Icons.arrow_back_ios),
          ),
          IconButton(
            onPressed: () async {
              final RenderBox? box = context.findRenderObject() as RenderBox?;

              var response = await http.get(Uri.parse(webinar.imgPath));
              final String documentDirectory;
              File imgFile;
              XFile? imgXFile;
              try {
                documentDirectory = Platform.isAndroid
                    ? (await getExternalStorageDirectory())!.path
                    : (await getDownloadsDirectory())!.path;
                imgFile = File('$documentDirectory/${webinar.title}.png');
                imgFile.writeAsBytesSync(response.bodyBytes);
                imgXFile = XFile(imgFile.path);
              } catch (e, s) {
                logger.e('Error in Image file processing! $e\n$s');
              }

              ShareResult? shareResult;

              ShareParams shareParams = Platform.isIOS
                  ? ShareParams(
                      text:
                          'Don\'t miss the *${webinar.title}*\nscheduled on *${webinar.getDayAndDate.split(',').first}, ${webinar.getMonth} ${webinar.getDate}* on the KISAN App.\nTo register $deeplinkDomain${webinar.id}.',
                      subject: webinar.imagePathMedium,
                      sharePositionOrigin:
                          box!.localToGlobal(Offset.zero) & box.size,
                    )
                  : ShareParams(
                      files: [imgXFile!],
                      subject: webinar.title,
                      text:
                          'Don\'t miss the *${webinar.title}*\nscheduled on *${webinar.getDayAndDate.split(',').first}, ${webinar.getMonth} ${webinar.getDate}* on the KISAN App.\nTo register $deeplinkDomain${webinar.id}.',
                    );

              Platform.isIOS
                  ? shareResult = await sharePlus.share(shareParams)
                  : shareResult = await sharePlus.share(shareParams);

              if (shareResult.status == ShareResultStatus.success) {
                if (!context.mounted) return;
                snak(context, 'Invite sent!');
              } else {
                if (!context.mounted) return;
                snak(context, 'Invite not sent!');
              }
            },
            style: IconButton.styleFrom(
              foregroundColor: white,
              backgroundColor: grey.withValues(alpha: 0.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(defaultBorderRadius),
              ),
              side: const BorderSide(color: Color(0xFFE0E0E0)),
              fixedSize: const Size(55, 55),
            ),
            icon: const Icon(Icons.share),
          ),
        ],
      ),
    );
  }
}
