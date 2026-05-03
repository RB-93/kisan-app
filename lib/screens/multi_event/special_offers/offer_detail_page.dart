import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/device_size/size_config.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/helper/constants.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/offer_list_response/offer.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/helpers/pop_ups.dart';
import 'package:kisan_lite/providers/ticket_provider.dart';
import 'package:provider/provider.dart';
import 'package:sn_progress_dialog/sn_progress_dialog.dart';

import '../../../helpers/basic_helpers.dart';
import '../../../helpers/logger.dart';
import '../../../helpers/multi_event/kisan_register/kisan_register.dart';
import '../../../helpers/multi_event/kisan_register/providers/event_details_provider.dart';
import '../../../helpers/multi_event/kisan_register/providers/offer_list_provider.dart';
import '../../../localisation/languages.dart';
import '../../../widgets/white_text.dart';
import '../free_ticket_form.dart';
import '../invite_detail_screen.dart';
import '../pending_invite_list.dart';

class OfferDetailPage extends StatefulWidget {
  OfferDetailPage({
    super.key,
    required this.offerDetails,
    required this.heroTagIndex,
    required this.primaryColor,
  });

  Offer offerDetails;
  final int heroTagIndex;

  Color? primaryColor;

  @override
  State<OfferDetailPage> createState() => _OfferDetailPageState();
}

class _OfferDetailPageState extends State<OfferDetailPage> {
  final bool _pinned = false;

  final bool _snap = false;

  final bool _floating = true;

  bool reloadOnPop = false;

  Offer get _offer => widget.offerDetails;

  set _offer(Offer offerData) {
    widget.offerDetails = offerData;
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();

  List<Map<String, dynamic>> pageBody = [];

  @override
  void initState() {
    super.initState();
    pageBody = [
      {
        "icon": Icons.info_outline,
        "title": 'Offer Details',
        "desc": _offer.offerDetails,
      },
      {
        "icon": Icons.location_on_outlined,
        "title": 'Where to Redeem?',
        "desc": null,
      },
      {
        "icon": Icons.description_outlined,
        "title": 'Disclaimer',
        "desc":
            'Offers are provided by the companies or Exhibitors. KISAN is only responsible for connecting the visitors and companies. KISAN does not have any responsibility, legal or otherwise, with respect to the transactions that may happen between the visitors and exhibitors.',
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async  {
        pop(context, reloadOnPop);
        return false;
      },
      child: Scaffold(
        key: _scaffoldKey,
        body: SafeArea(
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomScrollView(
                slivers: [
                  SliverAppBar(
                    pinned: _pinned,
                    snap: _snap,
                    floating: _floating,
                    stretch: true,
                    expandedHeight: 200 + kToolbarHeight,
                    titleTextStyle: const TextStyle(
                      color: white,
                      fontWeight: FontWeight.bold,
                    ),
                    title: Align(
                      alignment: Alignment.centerLeft,
                      child: FittedBox(
                        child: OutlinedButton(
                          onPressed: () => pop(context, reloadOnPop),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: grey.shade400.withValues(alpha: 0.3),
                            side: BorderSide.none,
                            padding: const EdgeInsets.only(
                                right: defaultPadding / 4),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.arrow_back_ios_rounded,
                                color: white,
                              ),
                              Gap(defaultPadding / 3),
                              Text(
                                'Back',
                                style: TextStyle(
                                  color: white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    automaticallyImplyLeading: false,
                    flexibleSpace: FlexibleSpaceBar(
                      background:
                          _offer.imageUrl != null && _offer.imageUrl != ''
                              ? Hero(
                                  tag: 'offer-image-${widget.heroTagIndex}',
                                  child: Image.network(
                                    _offer.imageUrl!,
                                    width: SizeConfig.width,
                                    height: 200 + kToolbarHeight,
                                    fit: BoxFit.fill,
                                    frameBuilder: (BuildContext context,
                                        Widget child,
                                        int? frame,
                                        bool wasSynchronouslyLoaded) {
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
                                  ),
                                )
                              : Image.asset(
                                  'assets/images/defaultprofileorganization.jpg',
                                ),
                    ),
                  ),
                  _offer.isOpted != null && _offer.isOpted != ''
                      ? SliverToBoxAdapter(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: defaultPadding,
                              vertical: defaultPadding / 1.5,
                            ),
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFFE9FDCD),
                                  Color(0xFFE5FFEE),
                                ],
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.check_circle_rounded,
                                  color: widget.primaryColor,
                                  size: 29,
                                ),
                                const Gap(defaultPadding),
                                const Text(
                                  'Congrats! You have opted in for this offer.',
                                  style: TextStyle(
                                    color: green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : const SliverGap(0),
                  const SliverGap(defaultPadding),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: defaultPadding,
                        right: defaultPadding,
                        bottom: defaultPadding,
                      ),
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: offerTitle(_offer.offerTitle ?? '-'),
                          ),
                          const Gap(defaultPadding * 2),
                          validWidget(_offer.dateInDMY),
                          const Gap(defaultPadding * 1.5),
                          ListView.separated(
                            physics: const NeverScrollableScrollPhysics(),
                            primary: false,
                            shrinkWrap: true,
                            itemCount: pageBody.length,
                            itemBuilder: (context, index) {
                              final pageItem = pageBody[index];
                              return contentWidget(
                                pageItem['icon'],
                                pageItem['title'],
                                pageItem['desc'],
                              );
                            },
                            separatorBuilder: (context, index) {
                              return const Gap(defaultPadding * 1.5);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SliverGap(defaultPadding * 4),
                ],
              ),
              _offer.isOpted == null || _offer.isOpted == ''
                  ? Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Padding(
                        padding: const EdgeInsets.all(defaultPadding),
                        child: Consumer2<TicketProvider, OfferListProvider>(
                          builder: (BuildContext context,
                              TicketProvider ticketProvider,
                              OfferListProvider offerProvider,
                              Widget? child) {
                            return ElevatedButton(
                              onPressed: () async {
                                ProgressDialog pd =
                                    ProgressDialog(context: context);

                                pd.show(msg: 'Getting this offer...');

                                if (KisanEvent.eventDetails.allowToRegister ==
                                    -1) {
                                  snak(context,
                                      translate('registration_yet_start'));
                                } else {
                                  // Checks Self-ticket generation, invite accepted ticket & shows it.
                                  if (ticketProvider.freeTicketBought) {
                                    offerProvider.update(true);
                                  } else {
                                    // No Self-ticket generation, invite accepted ticket.. then
                                    // checks for unaccepted invites & navigates accordingly to respective Invite screen.
                                    await showModalBottomSheet<bool?>(
                                      context: context,
                                      builder: (context) => context
                                                  .read<EventDetailsProvider>()
                                                  .noOfPendingInvitation >
                                              0
                                          ? GetTicketBottomSheet(
                                              contentString: 'accept a invite',
                                              btnText: 'Accept Invite',
                                              color: widget.primaryColor,
                                            )
                                          : GetTicketBottomSheet(
                                              contentString: 'get a ticket',
                                              btnText: 'Get your ticket',
                                              color: widget.primaryColor,
                                            ),
                                    ).then((value) async {
                                      if (value ?? false) {
                                        if (!context.mounted) return;
                                        if (context
                                                .read<EventDetailsProvider>()
                                                .noOfPendingInvitation >
                                            0) {
                                          if (context
                                                  .read<EventDetailsProvider>()
                                                  .noOfPendingInvitation >
                                              1) {
                                            push(context,
                                                const PendingInviteList());
                                          } else {
                                            final t = await KisanEvent
                                                .getEventPendingInvitations();

                                            if (!context.mounted) return;
                                            await push(
                                              context,
                                              InviteDetailScreen(
                                                inviteTicket:
                                                    t.first.invites[0],
                                                eventDetails:
                                                    t.first.eventDetails,
                                              ),
                                            );

                                            if (await KisanEvent
                                                .hasAcceptedInvite()) {
                                              offerProvider.update(true);
                                            }
                                          }
                                        } else {
                                          // No unaccepted invites then
                                          // it is self-ticket generation..
                                          // Before that checks for reg fields exists & naviagates
                                          // to ticket form with reg fields.
                                          if (KisanEvent.registrationFieldList
                                              .isNotEmpty) {
                                            final colorPrimary = strToColor(
                                                KisanEvent.eventDetails
                                                    .eventPrimaryColor!);
                                            final colorSecondary = strToColor(
                                                KisanEvent.eventDetails
                                                    .eventSecondaryColor!);

                                            final bool? result = await push(
                                              context,
                                              FreeTicketForm(
                                                darkColor: colorPrimary,
                                                lightColor: colorSecondary,
                                              ),
                                            );

                                            if (result ?? false) {
                                              offerProvider.update(result!);
                                            }
                                          } else {
                                            // No reg fields exists.. then
                                            // Self-ticket generation is processed & lands to
                                            // Ticket detail page.
                                            ProgressDialog pd = ProgressDialog(
                                                context: context);

                                            pd.show(
                                                msg: 'Generating ticket...');

                                            try {
                                              offerProvider.update(true);
                                            } catch (e, s) {
                                              snak(
                                                  context,
                                                  translate(
                                                      'something_went_wrong'));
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
                                    });
                                  }
                                }

                                if (!context.mounted) return;
                                await context
                                    .read<TicketProvider>()
                                    .checkFreeTicket();

                                if (!context.mounted) return;
                                context
                                    .read<EventDetailsProvider>()
                                    .getEventMyTickets();

                                if (offerProvider.proceedToGetOffer) {
                                  offerProvider.update(false);

                                  await showModalBottomSheet<bool?>(
                                    context: context,
                                    builder: (context) => ConfirmBottomSheet(
                                      _offer.id,
                                      _offer.brandname,
                                      widget.primaryColor,
                                    ),
                                  ).then((value) async {
                                    pd.close();
                                    if (value ?? false) {
                                      if (!context.mounted) return;
                                      try {
                                        await context
                                            .read<OfferListProvider>()
                                            .checkOfferOptedIn(
                                                currentOfferId: _offer.id);

                                        if (!context.mounted) return;
                                        _offer = context
                                            .read<OfferListProvider>()
                                            .currentOfferData!;

                                        reloadOnPop = true;

                                        setState(() {});
                                      } catch (e) {
                                        snak(context,
                                            translate('something_went_wrong'));
                                        logger.e(e);
                                      }
                                    }
                                  });
                                }
                                if (pd.isOpen()) {
                                  pd.close();
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: strToColor(
                                    KisanEvent.eventDetails.eventPrimaryColor!),
                                fixedSize: Size(
                                  SizeConfig.width,
                                  65,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                      defaultBorderRadius),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Gap(defaultPadding),
                                  const WText(
                                    'Get this offer',
                                  ),
                                  Icon(
                                    Icons.arrow_forward_rounded,
                                    color: white.withValues(alpha: 0.5),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }

  Widget offerTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 22,
      ),
    );
  }

  Widget validWidget(String date) {
    return Row(
      children: [
        const Icon(
          FontAwesomeIcons.calendarDay,
          size: 20,
        ),
        const Gap(defaultPadding),
        Text(
          'Valid till - $date',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Widget contentWidget(
    IconData contentIcon,
    String contentTitle,
    String? contentDesc,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              contentIcon,
              size: 20,
            ),
            const Gap(defaultPadding),
            Text(
              contentTitle,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
        const Gap(defaultPadding),
        if (contentDesc == null)
          Text.rich(
            TextSpan(
              children: [
                const TextSpan(text: 'Visit '),
                TextSpan(
                  text: _offer.brandname ?? '-',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const TextSpan(
                  text: ' at ',
                ),
                TextSpan(
                  text: '$kEventTitle ',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const TextSpan(text: ' to redeem the offer.'),
              ],
            ),
            style: TextStyle(
              color: black.withValues(alpha: 0.5),
              fontWeight: FontWeight.w300,
              height: 2,
            ),
          ),
        if (contentDesc != null)
          Text(
            contentDesc,
            style: TextStyle(
              color: black.withValues(alpha: 0.5),
              fontWeight: FontWeight.w300,
              height: 2,
            ),
          ),
      ],
    );
  }
}

class ConfirmBottomSheet extends StatelessWidget {
  const ConfirmBottomSheet(
    this.offerId,
    this.brandName,
    this.primaryColor, {
    super.key,
  });

  final String? offerId;
  final String? brandName;

  final Color? primaryColor;

  @override
  Widget build(BuildContext context) {
    return BottomSheet(
      onClosing: () {},
      enableDrag: false,
      constraints: const BoxConstraints.tightForFinite(height: 300),
      elevation: 2,
      shadowColor: grey,
      backgroundColor: white,
      builder: (context) {
        return Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: defaultPadding * 3,
                left: defaultPadding,
                right: defaultPadding,
                bottom: defaultPadding,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Please confirm',
                    style: TextStyle(
                      color: strToColor(
                          KisanEvent.eventDetails.eventPrimaryColor!),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Gap(defaultPadding),
                  Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(text: 'Your '),
                        const TextSpan(
                          text: 'details',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const TextSpan(text: ' and '),
                        const TextSpan(
                          text: 'mobile number',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const TextSpan(text: ' will be shared with '),
                        TextSpan(
                          text: brandName ?? '-',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const TextSpan(text: '.'),
                      ],
                    ),
                    style: const TextStyle(
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () async {
                      try {
                        final result = await context
                            .read<OfferListProvider>()
                            .optInOffer(offerId);

                        if (result['success'] == "true" &&
                            result['data'] == 1) {
                          if (!context.mounted) return;
                          pop(context, true);
                        } else {
                          if (!context.mounted) return;
                          snak(
                              context,
                              context
                                  .read<OfferListProvider>()
                                  .optInResponse!['message']);
                          pop(context);
                        }
                      } catch (e) {
                        if (!context.mounted) return;
                        pop(context);
                        snak(context, translate('something_went_wrong'));
                        logger.e(e);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      fixedSize: Size(
                        SizeConfig.width,
                        65,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(defaultBorderRadius),
                      ),
                    ),
                    child: const WText(
                      'Yes, get this offer',
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 8,
              top: 8,
              child: IconButton.filled(
                onPressed: () => pop(context),
                style: const ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(grey),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                icon: const Icon(
                  Icons.close_rounded,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class GetTicketBottomSheet extends StatelessWidget {
  const GetTicketBottomSheet({
    super.key,
    required this.contentString,
    required this.btnText,
    required this.color,
  });

  final String contentString;
  final String btnText;

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return BottomSheet(
      onClosing: () {},
      enableDrag: false,
      constraints: const BoxConstraints.tightForFinite(height: 300),
      elevation: 2,
      shadowColor: grey,
      backgroundColor: white,
      builder: (context) {
        return Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: defaultPadding * 3,
                left: defaultPadding,
                right: defaultPadding,
                bottom: defaultPadding,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Ticket required!',
                    style: TextStyle(
                      color: strToColor(
                          KisanEvent.eventDetails.eventPrimaryColor!),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Gap(defaultPadding),
                  Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(text: 'You need to '),
                        TextSpan(
                          text: '$contentString ',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const TextSpan(text: 'to '),
                        TextSpan(
                          text: kEventTitle,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const TextSpan(text: ' to avail the offers.'),
                      ],
                    ),
                    style: const TextStyle(
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {
                      pop(context, true);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      fixedSize: Size(
                        SizeConfig.width,
                        65,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(defaultBorderRadius),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/Bulk-Ticket.svg',
                          height: 15,
                        ),
                        const Gap(defaultPadding / 2),
                        WText(
                          btnText,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 8,
              top: 8,
              child: IconButton.filled(
                onPressed: () => pop(context),
                style: const ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(grey),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                icon: const Icon(
                  Icons.close,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
