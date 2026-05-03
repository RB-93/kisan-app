import 'dart:io';
import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/logger.dart';

import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/helpers/pop_ups.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:kisan_lite/providers/homescreen_provider.dart';
import 'package:kisan_lite/screens/webinar/constants.dart';
import 'package:kisan_lite/screens/webinar/webinar_list_screen.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';

import '../../model/webinar.dart';

class WebinarCongratsScreen extends StatefulWidget {
  const WebinarCongratsScreen({super.key, required this.webinarData});

  final Webinar webinarData;

  // final int indexweb;
  @override
  State<WebinarCongratsScreen> createState() => _WebinarCongratsScreenState();
}

class _WebinarCongratsScreenState extends State<WebinarCongratsScreen> {
  ConfettiController confettiController = ConfettiController(
    duration: const Duration(seconds: 3),
  );
  ConfettiController sideconfettiController = ConfettiController(
    duration: const Duration(seconds: 10),
  );

  SharePlus sharePlus = SharePlus.instance;

  Webinar get webinar => widget.webinarData;

  @override
  void initState() {
    confettiController.play();
    sideconfettiController.play();
    _initProfile();
    super.initState();
  }

  Future<void> _initProfile() async {
    await context.read<HomeScreenProvider>().getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: defaultPadding,
                  right: defaultPadding,
                  top: defaultPadding * 3,
                  //bottom: defaultPadding,
                ),
                child: Column(
                  children: [
                    Align(
                      child: Text(
                        'Congratulations ${context.read<HomeScreenProvider>().profile!.firstName}!',
                        style: const TextStyle(
                          color: green,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const Gap(defaultPadding),
                    const Text(
                      'You have successfully registered\nfor the webinar.',
                      style: TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    const Gap(defaultPadding),
                    Card(
                      clipBehavior: Clip.hardEdge,
                      elevation: 4,
                      shadowColor: grey.withValues(alpha: 0.5),
                      child: WebinarTile(
                        webinarImage: webinar.imagePathMedium,
                        webinarDate: webinar.getDate,
                        webinarMonth: webinar.getMonth,
                        webinarTitle: webinar.title,
                        webinarDayTime: webinar.getDayAndTime,
                        webinarLanguage: webinar.language,
                        showLiveTag: false,
                        webinarOrgImage: webinar.imageBigthumbUrl,
                        webinarOrgName: webinar.organisationName,
                      ),
                    ),
                    const Gap(defaultPadding),
                    Text(
                      translate('registrtion_successful2'),
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),

                    // Removed as User does not get WA webinar notification.

                    /* const Gap(defaultPadding),
                    Consumer<HomeScreenProvider>(
                      builder: (BuildContext context,
                          HomeScreenProvider provider, _) {
                        return OutlinedButton.icon(
                          onPressed: () async {
                            if (!provider.isWhatsAppReminderOpted) {
                              final result = await context
                                  .read<WebinarProvider>()
                                  .whtasappOptInOut(inOut: "OPT_IN");

                              if (result == "true") {
                                await context
                                    .read<HomeScreenProvider>()
                                    .getProfile();
                                snak(context,
                                    'WhatsApp Reminder set successfully');
                              } else {
                                snak(context, 'Something went wrong');
                              }
                            } else {
                              null;
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: !provider.isWhatsAppReminderOpted
                                ? null
                                : green,
                            foregroundColor: !provider.isWhatsAppReminderOpted
                                ? null
                                : white,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(defaultBorderRadius),
                            ),
                            side: const BorderSide(
                              width: 3,
                              color: green,
                            ),
                            fixedSize: const Size(310, 65),
                          ),
                          icon: !provider.isWhatsAppReminderOpted
                              ? SvgPicture.asset(
                                  'assets/icons/whatsapp_green.svg',
                                  width: 35,
                                  height: 35,
                                )
                              : const Icon(
                                  Icons.check_rounded,
                                  size: 35,
                                ),
                          label: FittedBox(
                            child: Text(
                              !provider.isWhatsAppReminderOpted
                                  ? 'Remind me on WhatsApp'
                                  : 'WhatsApp reminder set',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        );
                      },
                    ), */
                    const Gap(defaultPadding),
                    OutlinedButton.icon(
                      onPressed: () async {
                        var response = await http.get(
                          Uri.parse(webinar.imgPath),
                        );
                        final String documentDirectory;
                        File imgFile;
                        XFile? imgXFile;
                        try {
                          documentDirectory = Platform.isAndroid
                              ? (await getExternalStorageDirectory())!.path
                              : (await getDownloadsDirectory())!.path;
                          imgFile = File(
                            '$documentDirectory/${webinar.title}.png',
                          );
                          imgFile.writeAsBytesSync(response.bodyBytes);
                          imgXFile = XFile(imgFile.path);
                        } catch (e, s) {
                          logger.e('Error in Image file processing! $e\n$s');
                        }

                        ShareResult? shareResult;
                        ShareParams shareParams;

                        shareParams = Platform.isIOS
                            ? ShareParams(
                                text:
                                    'Don\'t miss the *${webinar.title}*\nscheduled on *${webinar.getDayAndDate.split(',').first}, ${webinar.getMonth} ${webinar.getDate}* on the KISAN App.\nTo register $deeplinkDomain${webinar.id}.',
                              )
                            : ShareParams(
                                subject: webinar.title,
                                files: [imgXFile!],
                                text:
                                    'Don\'t miss the *${webinar.title}*\nscheduled on *${webinar.getDayAndDate.split(',').first}, ${webinar.getMonth} ${webinar.getDate}* on the KISAN App.\nTo register $deeplinkDomain${webinar.id}.',
                              );

                        shareResult = await sharePlus.share(shareParams);

                        if (shareResult.status == ShareResultStatus.success) {
                          if (!context.mounted) return;
                          snak(context, 'Invite sent!');
                        } else {
                          if (!context.mounted) return;
                          snak(context, 'Invite not sent!');
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            defaultBorderRadius,
                          ),
                        ),
                        side: const BorderSide(width: 3, color: green),
                        fixedSize: const Size(310, 65),
                      ),
                      icon: Image.asset(
                        "assets/images/profileIcon.png",
                        width: 26,
                        height: 26,
                      ),
                      label: const FittedBox(
                        child: Text(
                          'Invite friends to webinar',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const Gap(defaultPadding * 2),
                    TextButton.icon(
                      onPressed: () => pop(context),
                      style: TextButton.styleFrom(foregroundColor: black),
                      icon: const Icon(Icons.arrow_back_rounded),
                      label: Text(
                        'Back to Webinar'.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: confettiController,
                blastDirection: pi / 2,
                maxBlastForce: 10, // set a lower max blast force
                minBlastForce: 2, // set a lower min blast force
                emissionFrequency: 0.6,
                numberOfParticles: 1, // a lot of particles at once
                gravity: 0.05,
                shouldLoop: false,
              ),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: ConfettiWidget(
                confettiController: sideconfettiController,
                blastDirection: pi / 4,
                emissionFrequency: 0.01,
                numberOfParticles: 20,
                maxBlastForce: 100,
                minBlastForce: 80,
                gravity: 0.3,
              ),
            ),
            Align(
              alignment: Alignment.topRight,
              child: ConfettiWidget(
                confettiController: sideconfettiController,
                blastDirection: 2 * pi / 3,
                emissionFrequency: 0.01,
                numberOfParticles: 20,
                maxBlastForce: 100,
                minBlastForce: 80,
                gravity: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
