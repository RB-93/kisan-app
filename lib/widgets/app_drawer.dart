import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:gap/gap.dart';

import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/firebase/master_control_model.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/providers/homescreen_provider.dart';
import 'package:kisan_lite/screens/multi_event/ticket_detail_screen.dart';
import 'package:kisan_lite/screens/user_profile_screen.dart';

import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../helpers/multi_event/kisan_register/helper/constants.dart';
import '../helpers/package_info.dart';
import '../localisation/languages.dart';
import '../providers/bottom_tabs_controller.dart';
import '../providers/login_info.dart';
import '../providers/ticket_provider.dart';

import '../screens/select_language_screen.dart';
import 'white_text.dart';

class KisanAppDrawer extends StatelessWidget {
  final Function(KTab) onItemTap;
  final Function(bool) onDrawerStateChanged;

  const KisanAppDrawer({
    super.key,
    required this.onItemTap,
    required this.onDrawerStateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: green,
      child: Column(
        children: [
          const SizedBox(height: defaultPadding),
          Container(
            padding: const EdgeInsets.fromLTRB(
              16,
              16,
              16,
              4,
            ),
            child: SizedBox(
              width: double.maxFinite,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: context
                                    .read<HomeScreenProvider>()
                                    .profile!
                                    .userProfile!
                                    .imageUrl ==
                                null ||
                            context
                                .read<HomeScreenProvider>()
                                .profile!
                                .userProfile!
                                .imageUrl!
                                .isEmpty
                        ? Image.asset('assets/images/default_profile.png').image
                        : Image.network(context
                                .read<HomeScreenProvider>()
                                .profile!
                                .userProfile!
                                .imageUrl!)
                            .image,
                  ),
                  const Gap(5),
                  WText(
                    '${context.read<HomeScreenProvider>().profile!.firstName ?? ''} ${context.read<HomeScreenProvider>().profile!.lastName ?? ''}',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  WText(
                    (context
                        .read<HomeScreenProvider>()
                        .profile!
                        .userProfile!
                        .mobile1!),
                    fontSize: 10,
                    fontWeight: FontWeight.w300,
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                            text: context
                                .read<HomeScreenProvider>()
                                .profile!
                                .userProfile!
                                .state!),
                        const TextSpan(text: ', '),
                        TextSpan(
                            text: context
                                .read<HomeScreenProvider>()
                                .profile!
                                .userProfile!
                                .city!),
                      ],
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w300,
                        color: white,
                      ),
                    ),
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Visibility(
                    visible: (context
                                .read<HomeScreenProvider>()
                                .profile!
                                .userProfile!
                                .email ??
                            '')
                        .isNotEmpty,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          (context
                                  .read<HomeScreenProvider>()
                                  .profile!
                                  .userProfile!
                                  .email ??
                              ''),
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w300,
                            color: white,
                          ),
                        ),
                        const Gap(2),
                        Visibility(
                          visible: context
                                  .read<HomeScreenProvider>()
                                  .profile!
                                  .userProfile!
                                  .isEmailVerified ??
                              false,
                          child: const Icon(
                            Icons.verified_outlined,
                            color: white,
                            size: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Divider(color: white),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _AppTile(
                    onTap: () {
                      push(
                        context,
                        const UserProfileScreen(
                          userProfileType: UserProfileType.edit,
                        ),
                      );
                      onDrawerStateChanged(false);
                    },
                    title: translate('edit_profile'),
                    leading: const Icon(Icons.edit, color: white),
                  ),
                  Consumer<MasterControlModel>(
                    builder: (context, masterControlModel, child) {
                      return masterControlModel.appDrawerTicketPage == true
                          ? _AppTile(
                              onTap: () async {
                                if (context
                                    .read<TicketProvider>()
                                    .freeTicketBought) {
                                  push(
                                    context,
                                    TicketDetailScreen.single(
                                      ticket: context
                                          .read<TicketProvider>()
                                          .freeTicket!,
                                    ),
                                  );
                                  onDrawerStateChanged(false);
                                } else {
                                  // push(context, const me.MyTicketsScreen());

                                  String base64UserId = base64Encode(
                                    utf8.encode(kProfile.userId.toString()),
                                  );

                                  if (!await launchUrl(
                                    Uri.parse(
                                      '${masterControlModel.autoLoginMyTicketLink!}$base64UserId',
                                    ),
                                    mode: LaunchMode.inAppBrowserView,
                                  )) {
                                    throw Exception('Could not launch ');
                                  }

                                  // push(
                                  //     context,
                                  //     WebviewBody(
                                  //         url:
                                  //             '${masterControlModel.autoLoginMyTicketLink!}$base64UserId'));
                                  onDrawerStateChanged(false);
                                }
                              },
                              title: translate('my_ticket_list'),
                              leading: const Icon(
                                Icons.confirmation_number,
                                color: white,
                              ),
                            )
                          : const SizedBox();
                    },
                  ),
                  _AppTile(
                    onTap: () async {
                      if (!await launchUrl(
                        Uri.parse('https://kisan.app/web/support_en.html'),
                        mode: LaunchMode.externalApplication,
                      )) {
                        throw Exception('Could not launch ');
                      }
                      onDrawerStateChanged(false);
                    },
                    title: translate('faq_support'),
                    leading: const Icon(Icons.help, color: white),
                  ),
                  _AppTile(
                    onTap: () async {
                      if (!await launchUrl(
                        Uri.parse('https://kisan.net/t&c/index.html'),
                        mode: LaunchMode.externalApplication,
                      )) {
                        throw Exception('Could not launch ');
                      }
                    },
                    title: translate('terms_conditions'),
                    leading: const Icon(Icons.description, color: white),
                  ),
                  Consumer<MasterControlModel>(
                    builder: (context, masterControlModel, child) {
                      return masterControlModel.showWebinarTile == true
                          ? _AppTile(
                              onTap: () {
                                onItemTap(KTab.webinar);
                                onDrawerStateChanged(false);
                              },
                              title: 'webinars'.tr(),
                              leading: const Icon(
                                Icons.videocam_rounded,
                                color: white,
                              ),
                            )
                          : const SizedBox();
                    },
                  ),
                  _AppTile(
                    onTap: () {
                      push(
                        context,
                        const SelectLanguageScreen(isInitialScreen: false),
                      );
                      onDrawerStateChanged(false);
                    },
                    title: translate('language_select_text'),
                    leading: const Icon(Icons.language, color: white),
                  ),
                  _AppTile(
                    onTap: () {
                      context.read<LoginState>().clickLogout();
                      onDrawerStateChanged(false);
                    },
                    title: translate('logout'),
                    leading: const Icon(
                      Icons.logout,
                      color: white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          WText(
            AppInfo.version,
            fontSize: 10,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _AppTile extends StatelessWidget {
  const _AppTile({
    required this.title,
    required this.onTap,
    required this.leading,
  });

  final Widget leading;
  final VoidCallback onTap;
  final String title;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        pop(context);
        onTap();
      },
      child: SizedBox(
        width: double.maxFinite,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: defaultPadding / 2,
                horizontal: defaultPadding,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  leading,
                  const Gap(defaultPadding / 2),
                  WText(
                    title,
                    fontSize: 15,
                    fontWeight: FontWeight.normal,
                  ),
                  const Gap(2),
                ],
              ),
            ),
            const Divider(color: white),
          ],
        ),
      ),
    );
  }
}
