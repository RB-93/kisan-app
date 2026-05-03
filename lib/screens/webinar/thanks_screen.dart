import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/screens/webinar/webinar_list_screen.dart';

import '../../constants.dart';
import '../../helpers/navigation_helpers.dart';
import '../../model/webinar.dart';

class WebinarThanksScreen extends StatelessWidget {
  const WebinarThanksScreen({
    super.key,
    required this.webinarData,
  });

  final Webinar webinarData;

  Webinar get webinar => webinarData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(
              left: defaultPadding,
              right: defaultPadding,
              top: defaultPadding * 3,
            ),
            child: Column(
              children: [
                SvgPicture.asset(
                  'assets/icons/thumbs_up.svg',
                  width: 55,
                  height: 55,
                ),
                const Gap(defaultPadding),
                const Text(
                  'Thank you !',
                  style: TextStyle(
                    color: green,
                    fontSize: 25,
                    shadows: [
                      Shadow(
                        offset: Offset(0, 2),
                        blurRadius: 2,
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const Gap(defaultPadding),
                const Text(
                  'We hope you liked the webinar.',
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const Gap(defaultPadding / 2),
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
                OutlinedButton(
                  onPressed: () => popAll(context),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(defaultBorderRadius),
                    ),
                    side: const BorderSide(
                      width: 3,
                      color: green,
                    ),
                    fixedSize: const Size(
                      310,
                      65,
                    ),
                  ),
                  child: const Text(
                    'Explore more webinars',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                const Gap(defaultPadding),
                TextButton.icon(
                  onPressed: () => pop(context),
                  style: TextButton.styleFrom(
                    foregroundColor: black,
                  ),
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
      ),
    );
  }
}
