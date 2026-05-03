import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:gap/gap.dart';
// import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/providers/offer_list_provider.dart';
import 'package:kisan_lite/screens/multi_event/invite_detail_screen.dart';
import 'package:kisan_lite/screens/multi_event/pavilion_products_companies_screen.dart';
import 'package:kisan_lite/screens/multi_event/pending_invite_list.dart';
import 'package:kisan_lite/screens/multi_event/special_offers/special_offers_list.dart';
import 'package:kisan_lite/screens/multi_event/ticket_detail_screen.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sn_progress_dialog/sn_progress_dialog.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/firebase/master_control_model.dart';
import 'package:kisan_lite/helpers/pop_ups.dart';
import 'package:kisan_lite/providers/ticket_provider.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';

// import '../../environments/deeplink_env.dart';
import '../../environments/environment.dart';
import '../../helpers/basic_helpers.dart';
import '../../helpers/device_size/size_config.dart';
import '../../helpers/logger.dart';
import '../../helpers/multi_event/kisan_register/helper/constants.dart';
import '../../helpers/multi_event/kisan_register/helper/master_buy_btn_controller.dart';
import '../../helpers/multi_event/kisan_register/kisan_register.dart';
import '../../helpers/multi_event/kisan_register/model/ticket_response.dart';
import '../../helpers/multi_event/kisan_register/providers/event_details_provider.dart';
import '../../helpers/navigation_helpers.dart';
import '../../localisation/languages.dart';
import '../../routers/router.dart';
import '../../widgets/white_text.dart';
import 'buy_tickets_screen.dart';
import 'event_pavilions_screen.dart';
import 'free_ticket_form.dart';
import 'organized_by.dart';

class EventScreen extends StatefulWidget {
  const EventScreen({
    super.key,
    required this.eventId,
    // this.isFromDeeplink = false,
  });

  final int eventId;

  // final bool isFromDeeplink;

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  bool isLoading = true;

  bool freeticketbought = false;

  SharePlus sharePlus = SharePlus.instance;

  @override
  void dispose() {
    isEventDetailsJourney = false;
    isFromHomescreen = false;
    super.dispose();
  }

  @override
  void initState() {
    // if (widget.isFromDeeplink == true) {
    //   DeeplinkEnv.deeplink = false;
    // }
    super.initState();
    initTask();
  }

  Future<void> initTask() async {
    logger.d('====widget eventid ${widget.eventId}');

    // For setting kProfile data viz. to get updated imageurl of user.
    await KisanEvent.configure(
      bearer: 'Bearer ${loginInfo.token!}',
      clientId: clientId,
      clientSecrete: clientSecret,
      lang: context.read<LanguageProvider>().selectedLanguageKey,
      source: source,
      razorPayKey: razorpayID,
    );

    await KisanEvent.setEventId(widget.eventId);
    try {
      if (!mounted) return;
      await context.read<OfferListProvider>().getOfferList();
    } catch (e, s) {
      logger.e('Error in getting Offers List $e\n$s');
    }

    if (!mounted) return;
    await context
        .read<EventDetailsProvider>()
        .getEventMyTickets(widget.eventId);

    if (!mounted) return;
    await context.read<TicketProvider>().checkFreeTicket();

    BuyButtonMasterController.toggler(KisanEvent.eventDetails);

    await _loadImages();

    setState(() {
      isLoading = false;
    });
  }

  Future<void> _loadImages() async {
    await precacheImage(
        NetworkImage(KisanEvent.eventDetails.mediaUrl!), context);

    if (!mounted) return;
    await precacheImage(
        NetworkImage(KisanEvent.eventDetails.mapImageUrl!), context);
  }

  String get shareContent {
    final startdate = DateFormat('EEEE, d MMMM y')
        .format(DateTime.parse(KisanEvent.eventDetails.startDate!));

    final endDate = DateFormat('EEEE, d MMMM y')
        .format(DateTime.parse(KisanEvent.eventDetails.endDate!));
    final sharelink = KisanEvent.eventDetails.shareLink;

    final address = KisanEvent.eventDetails.address!.replaceAll(
        '''\n''', '').replaceAll('''\r''', '').replaceAll('<br>', '');

    return 'Check out ${KisanEvent.eventDetails.title} from $startdate to $endDate at $address. $sharelink';
  }

  @override
  Widget build(BuildContext context) {
    return !isLoading
        ? WillPopScope(
            onWillPop: () async {
              // if (widget.isFromDeeplink) {
              //   popAll(context);
              //   context.go('/home');
              //   return false;
              // }
              return true;
            },
            child: Scaffold(
              body: SafeArea(
                child: Stack(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(
                            width: double.maxFinite,
                            child: Stack(
                              children: [
                                Image.network(
                                    KisanEvent.eventDetails.mediaUrl!),
                                Align(
                                  alignment: Alignment.topRight,
                                  child: Padding(
                                    padding: const EdgeInsets.all(
                                        defaultPadding / 2),
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        surfaceTintColor: Colors.white,
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                                defaultBorderRadius)),
                                        backgroundColor:
                                            Colors.white.withValues(alpha: 0.8),
                                        minimumSize: const Size(
                                          50,
                                          50,
                                        ),
                                      ),
                                      onPressed: () {
                                        ShareParams shareParams = ShareParams(
                                        text: shareContent,
                                        subject:
                                            'Check out ${KisanEvent.eventDetails.title}',
                                      );
                                      sharePlus.share(shareParams);
                                      },
                                      child: const Icon(
                                        Icons.share,
                                        color: black,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: defaultPadding,
                              vertical: defaultPadding,
                            ),
                            child: Consumer<MasterControlModel>(
                              builder: (context, masterControlModel, child) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (allSponsers.isNotEmpty)
                                      _OrganisedBuyWidget(
                                        eventID: widget.eventId,
                                        allPartners: allSponsers,
                                      ),
                                    const SizedBox(height: defaultPadding),
                                    const _AboutEventWidget(),
                                    if (KisanEvent
                                        .eventDetails.eventNotes!.isNotEmpty)
                                      const _PleaseNoteWidget(),
                                    const Gap(defaultPadding),
                                    OfferListProvider.offerListData != null &&
                                            OfferListProvider.offerListData!
                                                .data!.offers!.isNotEmpty
                                        ? _SpecialOffersButton()
                                        : const SizedBox.shrink(),
                                    const SizedBox(height: defaultPadding),
                                    if (KisanEvent.eventDetails
                                            .allowMeetingRequest! &&
                                        !isFromHomescreen)
                                      const SendMeetingReqButton(),
                                    KisanEvent.showExhCatalog
                                        ? const _ExhibitionCatlogButton()
                                        : const SizedBox(),
                                    const SizedBox(height: defaultPadding),
                                    const _VenueWidget(),
                                  ],
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: defaultPadding / 2,
                        vertical: defaultPadding / 2,
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          // if (widget.isFromDeeplink) {
                          //   popAll(context);
                          //   context.replace('/home');
                          // } else {
                          pop(context);
                          // }
                        },
                        style: ElevatedButton.styleFrom(
                          surfaceTintColor: Colors.white,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(defaultBorderRadius)),
                          backgroundColor: Colors.white.withValues(alpha: 0.8),
                          minimumSize: const Size(
                            50,
                            50,
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          color: black,
                          // color: white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              bottomNavigationBar: KisanEvent.eventDetails.allowToRegister != 0
                  ? Container(
                      height: SizeConfig.height * 0.12,
                      padding: const EdgeInsets.symmetric(
                          horizontal: defaultPadding,
                          vertical: defaultPadding / 2),
                      child: buttonView(),
                    )
                  : const SizedBox.shrink(),
            ),
          )
        : const Scaffold(
            body: SafeArea(child: CentralProgressIndicator()),
          );
  }

  Widget buttonView() {
    if (BuyButtonMasterController.showBuyButton == true) {
      return const BuyNowButton();
    }

    if (BuyButtonMasterController.showRegisterFreeButton == true) {
      return FreeButton(
        ticketbought: freeticketbought,
        onTicketBought: (_) {
          setState(() {
            freeticketbought = true;
          });
        },
      );
    }

    return const SizedBox.shrink();
  }
}

class _SpecialOffersButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        isEventDetailsJourney = true;
        await push(
          context,
          const SpecialOffersList(),
        );

        if (!context.mounted) return;
        // Checks self-ticket generation and refreshes screen;
        // state updates to Free Button.
        ProgressDialog pd = ProgressDialog(context: context);
        try {
          if (!context.mounted) return;
          await context.read<TicketProvider>().checkFreeTicket();

          if (!context.mounted) return;
          if (context.read<TicketProvider>().freeTicket != null) {
            pd.show(msg: 'Refreshing...');
          }

          pd.close();
        } catch (e, s) {
          if (!context.mounted) return;
          snak(context, translate('something_went_wrong'));
          pd.close();
          logger.e(
            'My ticket error',
            error: e,
            stackTrace: s,
          );
        }
      },
      child: Container(
        height: 65,
        padding: const EdgeInsets.symmetric(horizontal: defaultPadding / 2),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFE9FDCD),
              Color(0xFFE5FFEE),
            ],
          ),
          border: Border.all(
            color: strToColor(KisanEvent.eventDetails.eventPrimaryColor!),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(defaultBorderRadius),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SvgPicture.asset(
              'assets/icons/discount.svg',
              colorFilter: ColorFilter.mode(
                strToColor(KisanEvent.eventDetails.eventPrimaryColor!),
                BlendMode.srcATop,
              ),
            ),
            Text(
              'Special Offer at ${kEventTitle.split(' ').first}',
              style: TextStyle(
                color: strToColor(KisanEvent.eventDetails.eventPrimaryColor!),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SvgPicture.asset(
              'assets/icons/arrow_right.svg',
              colorFilter: ColorFilter.mode(
                strToColor(KisanEvent.eventDetails.eventPrimaryColor!),
                BlendMode.srcATop,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

List<Sponser> get allSponsers {
  final List<Sponser> partnersList = [
    ...(kEventDetailsResponse!.data!.hostInfo ?? []).map((e) => Sponser(
          image: e.bigthumbUrl,
          companyId: e.companyUserid,
          website: e.website,
        )),
    ...(kEventDetailsResponse!.data!.cohostInfo ?? []).map((e) => Sponser(
          image: e.bigthumbUrl,
          companyId: e.companyUserid,
          website: e.website,
        )),
    ...(kEventDetailsResponse!.data!.sponserInfo ?? []).map((e) => Sponser(
          image: e.bigthumbUrl,
          companyId: e.companyUserid,
          website: e.website,
        )),
    ...(kEventDetailsResponse!.data!.supportedbyInfo ?? []).map((e) => Sponser(
          image: e.bigthumbUrl,
          companyId: e.companyUserid,
          website: e.website,
        ))
  ];
  return partnersList;
}

class Sponser {
  final String? image;
  final int? companyId;
  final String? website;
  Sponser({
    this.image,
    this.companyId,
    this.website,
  });
}

class _PleaseNoteWidget extends StatelessWidget {
  const _PleaseNoteWidget();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(defaultPadding),
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: const Color(0xffFFF0A0),
        borderRadius: BorderRadius.circular(defaultBorderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            translate('please_note'),
            style: const TextStyle(color: green),
          ),
          const SizedBox(height: defaultPadding / 2),
          HtmlWidget(KisanEvent.eventDetails.eventNotes!),
        ],
      ),
    );
  }
}

class _VenueWidget extends StatelessWidget {
  const _VenueWidget();

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 500),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _LabelText(text: translate('venue_direction')),
          InkWell(
            onTap: () async {
              String query =
                  "&destination=${KisanEvent.eventDetails.address?.replaceAll('<br>', ' ')}";

              String googleUrl = "https://www.google.com/maps/dir/?api=1$query";

              log(googleUrl);
              if (!await launchUrl(Uri.parse(googleUrl),
                  mode: LaunchMode.externalApplication)) {
                throw Exception('Could not launch ');
              }
            },
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                    color: const Color.fromARGB(
                  255,
                  233,
                  232,
                  232,
                )),
                borderRadius: BorderRadius.circular(defaultBorderRadius),
                color: white,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(defaultBorderRadius),
                child: Container(
                  color: white,
                  child: Stack(
                    alignment: Alignment.bottomLeft,
                    children: [
                      ShaderMask(
                        shaderCallback: (Rect bounds) {
                          return const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black,
                              Colors.transparent,
                            ],
                          ).createShader(bounds);
                        },
                        blendMode: BlendMode.dstIn,
                        child:
                            Image.network(KisanEvent.eventDetails.mapImageUrl!),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(defaultPadding / 4),
                        child: Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 30,
                              color: strToColor(
                                  KisanEvent.eventDetails.eventPrimaryColor ??
                                      ''),
                            ),
                            const Gap(5),
                            Expanded(
                              child: Text(
                                KisanEvent.eventDetails.address!.removeBR(),
                                style: const TextStyle(
                                  color: Color(0xff525252),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(defaultPadding),
                              decoration: BoxDecoration(
                                color: strToColor(
                                    KisanEvent.eventDetails.eventPrimaryColor ??
                                        ''),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: SvgPicture.asset(
                                'assets/icons/direction.svg',
                                colorFilter: const ColorFilter.mode(
                                  white,
                                  BlendMode.srcATop,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BuyNowButton extends StatelessWidget {
  const BuyNowButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (KisanEvent.eventDetails.allowToRegister == -1) {
          snak(context, translate('registration_yet_start'));
        } else {
          push(context, const BuyTicketsScreen());
        }
      },
      child: FocusableActionDetector(
        child: Container(
          width: double.maxFinite,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: strToColor(KisanEvent.eventDetails.eventPrimaryColor!),
            borderRadius: BorderRadius.circular(defaultBorderRadius),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                'assets/icons/Bulk-Ticket.svg',
                height: 15,
              ),
              const Gap(defaultPadding / 2),
              WText(
                translate('buy_tickets'),
                fontWeight: FontWeight.bold,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FreeButton extends StatelessWidget {
  const FreeButton({
    super.key,
    required this.ticketbought,
    required this.onTicketBought,
  });

  final bool ticketbought;

  final ValueChanged<Tickets> onTicketBought;

  @override
  Widget build(BuildContext context) {
    return Consumer<TicketProvider>(
      builder: (context, ticketProvider, child) {
        return InkWell(
          onTap: () async {
            if (KisanEvent.eventDetails.allowToRegister == -1) {
              snak(context, translate('registration_yet_start'));
            } else {
              // Checks Self-ticket generation, invite accepted ticket & shows it.
              if (ticketProvider.freeTicketBought) {
                ProgressDialog pd = ProgressDialog(context: context);

                pd.show(msg: 'Please wait...');
                try {
                  await context.read<TicketProvider>().checkFreeTicket();

                  if (!context.mounted) return;
                  final ticket = context.read<TicketProvider>().freeTicket;
                  pd.close();
                  push(context, TicketDetailScreen.single(ticket: ticket!));
                } catch (e, s) {
                  snak(context, translate('something_went_wrong'));
                  pd.close();
                  logger.e(
                    'My ticket error',
                    error: e,
                    stackTrace: s,
                  );
                }
              } else {
                // No Self-ticket generation, invite accepted ticket.. then
                // checks for unaccepted invites & navigates accordingly to respective Invite screen.
                if (context.read<EventDetailsProvider>().noOfPendingInvitation >
                    0) {
                  if (context
                          .read<EventDetailsProvider>()
                          .noOfPendingInvitation >
                      1) {
                    push(context, const PendingInviteList());
                  } else {
                    final t = await KisanEvent.getEventPendingInvitations();

                    if (!context.mounted) return;
                    push(
                      context,
                      InviteDetailScreen(
                        inviteTicket: t.first.invites[0],
                        eventDetails: t.first.eventDetails,
                      ),
                    );
                  }
                } else {
                  // No unaccepted invites then
                  // it is self-ticket generation..
                  // Before that checks for reg fields exists & naviagates
                  // to ticket form with reg fields.
                  if (KisanEvent.registrationFieldList.isNotEmpty) {
                    final colorPrimary =
                        strToColor(KisanEvent.eventDetails.eventPrimaryColor!);
                    final colorSecondary = strToColor(
                        KisanEvent.eventDetails.eventSecondaryColor!);

                    final bool? result = await push(
                        context,
                        FreeTicketForm(
                          darkColor: colorPrimary,
                          lightColor: colorSecondary,
                        ));

                    if (result ?? false) {
                      if (!context.mounted) return;
                      ProgressDialog pd = ProgressDialog(context: context);

                      pd.show(msg: 'Refreshing...');
                      try {
                        await context.read<TicketProvider>().checkFreeTicket();

                        if (!context.mounted) return;
                        final ticket =
                            context.read<TicketProvider>().freeTicket;
                        onTicketBought(ticket!);
                        pd.close();
                      } catch (e, s) {
                        snak(context, translate('something_went_wrong'));
                        pd.close();
                        logger.e(
                          'My ticket error',
                          error: e,
                          stackTrace: s,
                        );
                      }
                    }
                  } else {
                    // No reg fields exists.. then
                    // Self-ticket generation is processed & lands to
                    // Ticket detail page.
                    ProgressDialog pd = ProgressDialog(context: context);

                    pd.show(msg: 'Generating ticket...');

                    try {
                      final ticket = await KisanEvent.getFreeTicket();

                      onTicketBought(ticket);

                      if (!context.mounted) return;
                      context.read<EventDetailsProvider>().getEventMyTickets();

                      pd.close();

                      push(
                        context,
                        TicketDetailScreen.single(
                          ticket: ticket,
                          showConfettie: true,
                        ),
                      );
                    } catch (e, s) {
                      snak(context, translate('something_went_wrong'));
                      pd.close();
                      logger.e(
                        'Free ticket error',
                        error: e,
                        stackTrace: s,
                      );
                    }
                  }
                }
              }
            }
          },
          child: FocusableActionDetector(
            child: Container(
              width: double.maxFinite,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: strToColor(KisanEvent.eventDetails.eventPrimaryColor!),
                borderRadius: BorderRadius.circular(defaultBorderRadius),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/icons/Bulk-Ticket.svg',
                    height: 15,
                  ),
                  const Gap(defaultPadding / 2),
                  WText(
                    ticketProvider.freeTicketBought
                        ? translate('view_ticket')
                        : translate('get_ticket'),
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AboutEventWidget extends StatelessWidget {
  const _AboutEventWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _LabelText(
          text: translate('about_event'),
        ),
        CustomReadMore(
          tagColor: strToColor(KisanEvent.eventDetails.eventPrimaryColor ?? ''),
          tagFgColor:
              strToColor(KisanEvent.eventDetails.eventSecondaryColor ?? ''),
          child: HtmlWidget(KisanEvent.eventDetails.about!),
        ),
      ],
    );
  }
}

class _ExhibitionCatlogButton extends StatelessWidget {
  const _ExhibitionCatlogButton();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        isEventDetailsJourney = true;

        await callToPavilionList(context);

        if (!context.mounted) return;
        // Checks self-ticket generation and refreshes screen;
        // state updates to Free Button.
        ProgressDialog pd = ProgressDialog(context: context);
        try {
          await context.read<TicketProvider>().checkFreeTicket();

          if (!context.mounted) return;
          if (context.read<TicketProvider>().freeTicket != null) {
            pd.show(msg: 'Refreshing...');
          }

          pd.close();
        } catch (e, s) {
          snak(context, translate('something_went_wrong'));
          pd.close();
          logger.e(
            'My ticket error',
            error: e,
            stackTrace: s,
          );
        }
      },
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: defaultPadding),
        decoration: BoxDecoration(
          color: const Color(0xffFFDA41),
          borderRadius: BorderRadius.circular(defaultBorderRadius),
          image: const DecorationImage(
            image: AssetImage('assets/images/yellow_img_bg.png'),
            alignment: Alignment.centerRight,
          ),
        ),
        width: double.maxFinite,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const Icon(
              Icons.library_books_outlined,
              size: 30,
            ),
            Text(
              translate('exhibition_catalogue'),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const Icon(
              Icons.arrow_forward_rounded,
            ),
          ],
        ),
      ),
    );
  }
}

class _OrganisedBuyWidget extends StatelessWidget {
  const _OrganisedBuyWidget({
    required this.eventID,
    required this.allPartners,
  });

  final int eventID;

  final List<Sponser> allPartners;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _LabelText(text: translate('organised_by')),
            InkWell(
              onTap: () {
                push(
                  context,
                  OrganizedBy(eventId: eventID),
                );
              },
              child: const Icon(Icons.arrow_forward_ios_rounded),
            )
          ],
        ),
        InkWell(
          onTap: () {
            push(
              context,
              OrganizedBy(eventId: eventID),
            );
          },
          child: SponsersWidget(
            sponsers: allPartners,
            eventId: eventID,
          ),
        ),
      ],
    );
  }
}

class _LabelText extends StatelessWidget {
  const _LabelText({
    this.text,
  });
  final String? text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: defaultPadding / 2),
      child: Text(
        text!,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Color(0xff5A5A5A),
        ),
      ),
    );
  }
}

class CustomReadMore extends StatefulWidget {
  const CustomReadMore({
    super.key,
    this.child,
    this.maxHeight = 60,
    this.tagColor,
    this.tagFgColor,
  });

  final Widget? child;

  final double maxHeight;

  final Color? tagColor;

  final Color? tagFgColor;

  @override
  State<CustomReadMore> createState() => _CustomReadMoreState();
}

class _CustomReadMoreState extends State<CustomReadMore> {
  bool fullView = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        ShaderMask(
          blendMode: BlendMode.dstIn,
          shaderCallback: (va) {
            return LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black,
                fullView ? Colors.black : Colors.transparent,
              ],
            ).createShader(Rect.fromLTRB(
              0,
              0,
              va.width,
              va.height,
            ));
          },
          child: SizedBox(
            width: double.maxFinite,
            height: fullView ? null : widget.maxHeight,
            child: widget.child,
          ),
        ),
        TextButton(
          onPressed: () {
            setState(() {
              fullView = !fullView;
            });
          },
          style: TextButton.styleFrom(foregroundColor: widget.tagFgColor),
          child: Text(
            translate(fullView ? 'read_less' : 'read_more'),
            style: TextStyle(
              color: widget.tagColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class SponsersWidget extends StatefulWidget {
  const SponsersWidget({
    super.key,
    required this.sponsers,
    required this.eventId,
  });

  final List<Sponser> sponsers;

  final int eventId;

  @override
  State<SponsersWidget> createState() => _SponsersWidgetState();
}

class _SponsersWidgetState extends State<SponsersWidget>
    with SingleTickerProviderStateMixin {
  ScrollController? _controller;
  AnimationController? _animationController;
  late CurvedAnimation _curvedAnimation;

  double tileSize = 100;
  double? deviceWidth = SizeConfig.width;
  double containerMargin = 15;
  double get listWidth {
    return (tileSize + (containerMargin * 2)) * widget.sponsers.length;
  }

  double get scrollWidth {
    return listWidth - deviceWidth!;
  }

  @override
  void dispose() {
    if (_animationController != null) {
      _animationController!.dispose();
    }
    _controller!.dispose();

    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    _controller = ScrollController();

    if (scrollWidth > 0) {
      int animationDuration = widget.sponsers.length;

      _animationController = AnimationController(
        vsync: this,
        duration: Duration(seconds: animationDuration),
        lowerBound: 0,
        upperBound: scrollWidth,
      );
      _animationController!.forward();

      _curvedAnimation =
          CurvedAnimation(parent: _animationController!, curve: Curves.easeIn);

      _curvedAnimation.addListener(() async {
        if (_animationController!.isCompleted) {
          await Future.delayed(const Duration(seconds: 2));
          _animationController!.reset();
          await Future.delayed(const Duration(seconds: 2));
          _animationController!.forward();
        }

        _controller!.jumpTo(_animationController!.value);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: tileSize + defaultPadding,
      padding: const EdgeInsets.symmetric(vertical: defaultPadding / 2),
      child: ListView.builder(
        controller: _controller,
        physics: const NeverScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemCount: widget.sponsers.length,
        itemBuilder: (context, index) {
          final image = widget.sponsers[index].image;

          if (image == null || image == '') {
            return const SizedBox();
          }
          return Container(
            margin:
                EdgeInsets.symmetric(horizontal: containerMargin, vertical: 2),
            height: tileSize,
            width: tileSize,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: NetworkImage(image),
                fit: BoxFit.contain,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 2,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class SendMeetingReqButton extends StatelessWidget {
  const SendMeetingReqButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        isEventDetailsJourney = true;

        await callToPavilionList(context);

        if (!context.mounted) return;
        // Checks self-ticket generation and refreshes screen;
        // state updates to Free Button.
        ProgressDialog pd = ProgressDialog(context: context);
        try {
          await context.read<TicketProvider>().checkFreeTicket();

          if (!context.mounted) return;
          if (context.read<TicketProvider>().freeTicket != null) {
            pd.show(msg: 'Refreshing...');
          }

          pd.close();
        } catch (e, s) {
          snak(context, translate('something_went_wrong'));
          pd.close();
          logger.e(
            'My ticket error',
            error: e,
            stackTrace: s,
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: defaultPadding),
        width: double.maxFinite,
        constraints: const BoxConstraints(maxWidth: 400),
        child: Image.asset('assets/images/meeting_request/schedule_meet.gif'),
      ),
    );
  }
}

Future callToPavilionList(BuildContext context) async {
  ProgressDialog pd = ProgressDialog(context: context);

  pd.show(msg: 'Loading...');

  try {
    final pavilions = await KisanEvent.getPavilions();

    pd.close();

    if (pavilions.isNotEmpty) {
      if (pavilions.length > 1) {
        if (!context.mounted) return;
        await push(context, const EventPavilionsScreen());
      } else {
        if (!context.mounted) return;
        await push(
            context,
            PavilionProductsCompaniesScreen(
              pavilionCode: pavilions.first.code!,
              pavilionId: pavilions.first.id!,
              title: pavilions.first.name!,
            ));
      }
    } else {
      if (!context.mounted) return;
      snak(context, translate('No Pavilions for this event.'));
    }
  } catch (e, s) {
    if (!context.mounted) return;
    snak(context, translate('something_went_wrong'));
    pd.close();
    logger.e(
      'Get Pavilions api error',
      error: e,
      stackTrace: s,
    );
  }
}

extension on String {
  String removeBR() => (this).replaceAll('<br>', '\n');
}
