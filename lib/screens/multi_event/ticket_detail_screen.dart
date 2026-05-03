import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/helpers/basic_helpers.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/offer_list_response/offer.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/ticket_response.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/providers/offer_list_provider.dart';
import 'package:kisan_lite/screens/multi_event/special_offers/offer_detail_page.dart';
import 'package:kisan_lite/widgets/app_shimmers.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';
import 'package:kisan_lite/widgets/white_text.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';

import '../../constants.dart';
import '../../helpers/device_size/size_config.dart';
import '../../helpers/multi_event/kisan_register/helper/constants.dart';
import '../../helpers/multi_event/kisan_register/kisan_register.dart';
import '../../helpers/navigation_helpers.dart';
import '../../localisation/languages.dart';
import '../../providers/ticket_provider.dart';
import '../../widgets/offer_tile.dart';

class TicketDetailScreen extends StatefulWidget {
  const TicketDetailScreen({
    super.key,
    required this.tickets,
    required this.selectedTicketIndex,
    this.isSingle = false,
    this.showConfettie = false,
    this.isOffline = false,
  });

  factory TicketDetailScreen.single({
    required Tickets ticket,
    bool showConfettie = false,
  }) {
    return TicketDetailScreen(
      tickets: [ticket],
      selectedTicketIndex: 0,
      isSingle: true,
      showConfettie: showConfettie,
    );
  }

  final bool isSingle;
  final bool showConfettie;
  final bool isOffline;

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();

  final List<Tickets> tickets;
  final int selectedTicketIndex;
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  List<Tickets> _ticketList = [];

  /// Stores the `_ticketList[_currentIndex].ticketPrimaryColor` for the
  /// currently visible ticket.
  ///
  /// Used for changing [Scaffold] and [AppBar] background color.
  Color? darkColor;

  ConfettiController confettiController =
      ConfettiController(duration: const Duration(seconds: 1));

  late int _currentIndex;
  List<ScreenshotController> screenshotController = [];

  @override
  void initState() {
    for (final i in widget.tickets) {
      int index = widget.tickets.indexOf(i);
      screenshotController.insert(index, ScreenshotController());
    }

    _currentIndex = widget.selectedTicketIndex;

    context.read<TicketProvider>().setCurrentPage = _currentIndex + 1;

    _ticketList = widget.tickets;

    changeTktBgColor();

    if (widget.showConfettie) {
      confettiController.play();
    }

    _initOffers();

    super.initState();
  }

  Future<void> _initOffers() async {
    if (!widget.isSingle) {
      if (kEventDetailsInfoResponse == null ||
          kEventDetailsInfoResponse != null &&
              kEventId != _ticketList[_currentIndex].eventId!) {
        await KisanEvent.setEventId(_ticketList[_currentIndex].eventId!);
      }

      if (!mounted) return;
      await context.read<TicketProvider>().checkFreeTicket();

      if (!mounted) return;
      await context.read<OfferListProvider>().getOfferList();
    }
  }

  /// Changes the ticket detail screen background color.
  ///
  /// This changes [Scaffold] and [Appbar] background color in respect to
  /// `_currentIndex` value which corresponds to the current ticket
  /// `_ticketList[_currentIndex].ticketPrimaryColor`.
  void changeTktBgColor() {
    darkColor = _ticketList[_currentIndex].ticketPrimaryColor != null
        ? strToColor(_ticketList[_currentIndex].ticketPrimaryColor!)
        : singleEntry;
  }

  @override
  void dispose() {
    screenshotController.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        pop(context, true);
        return false;
      },
      child: Scaffold(
        backgroundColor: white,
        appBar: AppBar(
          toolbarTextStyle: const TextStyle(
            fontSize: 16,
          ),
          title: Text(
            !widget.isOffline ? translate('my_ticket') : 'My Tickets',
          ),
          centerTitle: false,
          leading: IconButton(
            onPressed: () {
              pop(context, true);
            },
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              // color: white,
            ),
          ),
          actions: !widget.isSingle && _ticketList.length > 1
              ? [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () async {
                          _currentIndex =
                              context.read<TicketProvider>().initialPage - 1;

                          if (_currentIndex > 0) {
                            _currentIndex--;

                            // Scroll to vertical page to index 0, if current page == 1.
                            if (context
                                    .read<TicketProvider>()
                                    .ticketPageVerticalController
                                    .page ==
                                1) {
                              await context
                                  .read<TicketProvider>()
                                  .changeVerticalTicketPageFromInt(0);
                            }

                            if (!context.mounted) return;
                            await context
                                .read<TicketProvider>()
                                .changeTicketPageFromInt(_currentIndex);

                            if (!context.mounted) return;
                            context.read<TicketProvider>().setCurrentPage =
                                _currentIndex + 1;
                          }
                        },
                        icon: Container(
                          decoration: const BoxDecoration(
                            color: black,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.chevron_left,
                            color: white,
                          ),
                        ),
                      ),
                      Text(
                        '${context.watch<TicketProvider>().initialPage}/${_ticketList.length}',
                        style: const TextStyle(color: grey),
                      ),
                      IconButton(
                        onPressed: () async {
                          _currentIndex =
                              context.read<TicketProvider>().initialPage - 1;
                          if (_currentIndex < _ticketList.length - 1) {
                            _currentIndex++;

                            // Scroll to vertical page to index 0, if current page == 1.
                            if (context
                                    .read<TicketProvider>()
                                    .ticketPageVerticalController
                                    .page ==
                                1) {
                              await context
                                  .read<TicketProvider>()
                                  .changeVerticalTicketPageFromInt(0);
                            }

                            if (!context.mounted) return;
                            await context
                                .read<TicketProvider>()
                                .changeTicketPageFromInt(_currentIndex);

                            if (!context.mounted) return;
                            context.read<TicketProvider>().setCurrentPage =
                                _currentIndex + 1;
                          }
                        },
                        icon: Container(
                          decoration: const BoxDecoration(
                            color: black,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.chevron_right,
                            color: white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ]
              : null,
        ),
        body: Consumer2<TicketProvider, OfferListProvider>(
          builder: (context, ticketProviderState, offerListProvider, _) {
            return PageView(
              physics: !widget.isSingle &&
                      (OfferListProvider.offerListData != null &&
                          offerListProvider.offerList.isNotEmpty)
                  ? const AlwaysScrollableScrollPhysics()
                  : const NeverScrollableScrollPhysics(),
              scrollDirection: Axis.vertical,
              controller: ticketProviderState.ticketPageVerticalController,
              onPageChanged:
                  ticketProviderState.changeVerticalTicketPageFromInt,
              children: [
                ticketDetailWidgetBody(
                  ticketProviderState,
                  widget.isOffline,
                ),

                // Offers listing
                !widget.isSingle
                    ? OfferListProvider.offerListData != null &&
                            offerListProvider.offerList.isNotEmpty
                        ? SpecialOffersWidget(
                            darkColor: darkColor,
                            offerList: offerListProvider.offerList,
                          )
                        : const SizedBox.shrink()
                    : const SizedBox.shrink(),
              ],
            );
          },
        ),
        floatingActionButton: Consumer2<TicketProvider, OfferListProvider>(
          builder: (context, ticketProvider, offerListProvider, child) {
            return !widget.isSingle
                ? OfferListProvider.offerListData != null &&
                        offerListProvider.offerList.isNotEmpty
                    ? Visibility(
                        visible:
                            ticketProvider.ticketPageVerticalController.page ==
                                0,
                        child: FloatingActionButton.extended(
                          onPressed: () {
                            ticketProvider.changeVerticalTicketPageFromInt(1);
                          },
                          splashColor: const Color(0xFFFF8900),
                          backgroundColor: const Color(0xFFF7E455),
                          foregroundColor: Colors.brown.shade800,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(defaultBorderRadius * 2),
                            side: const BorderSide(
                              width: 3,
                              color: white,
                            ),
                          ),
                          icon: SvgPicture.asset(
                            'assets/icons/discount.svg',
                          ),
                          label: Row(
                            children: [
                              const Text(
                                'Special Offers',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const Gap(defaultPadding * 2),
                              SvgPicture.asset(
                                'assets/icons/arrow_down.svg',
                              ),
                            ],
                          ),
                        ),
                      )
                    : const SizedBox.shrink()
                : const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget ticketDetailWidgetBody(TicketProvider state, bool isOffline) {
    return Stack(
      children: [
        PageView.builder(
          controller: state.ticketPageController,
          physics: const NeverScrollableScrollPhysics(),
          onPageChanged: state.changeTicketPageFromInt,
          itemCount: _ticketList.length,
          itemBuilder: (context, index) {
            final ticket = _ticketList[_currentIndex];

            final Color primaryColor = ticket.ticketPrimaryColor != null
                ? strToColor(ticket.ticketPrimaryColor!)
                : singleEntry;
            final Color secondaryColor = ticket.ticketSecondaryColor != null
                ? strToColor(ticket.ticketSecondaryColor!)
                : singleEntryLight;
            return SingleChildScrollView(
              primary: true,
              child: Padding(
                padding: const EdgeInsets.all(defaultPadding),
                child: Column(
                  children: [
                    Screenshot(
                      controller: screenshotController[index],
                      child: _TicketDetailsWidget(
                        name:
                            '${ticket.firstName ?? ''} ${ticket.lastName ?? ''}',
                        location:
                            '${ticket.city ?? ''}, ${ticket.state ?? ''}, 🇮🇳',
                        validText: ticket.ticketNote ?? 'Entry',
                        qr: ticket.ticketCode != null
                            ? ticket.ticketCode.toString()
                            : '',
                        darkColor: primaryColor,
                        lightColor: secondaryColor,
                        imageUrl: ticket.imageUrl,
                        eventLogo: ticket.appTicketLogo,
                        ticketIconUrl: ticket.ticketIconUrl,
                        ticketTypeLogo: ticket.bigthumbUrl,
                        isOffline: widget.isOffline,
                        ticketType: ticket.ticketType,
                      ),
                    ),
                    if (ticket.invitationId != null)
                      _invitationWidget(
                        companyImageUrl: ticket.invitedByImageUrl,
                        companyName: ticket.invitedByBrandname ?? '',
                        darkColor: primaryColor,
                      ),
                    Padding(
                      padding: const EdgeInsets.only(top: defaultPadding),
                      child: TextButton(
                        onPressed: () async {
                          final directory =
                              (await getApplicationDocumentsDirectory())
                                  .path; //from path_provide package
                          final filePath = '$directory/image';
                          final result = await screenshotController[index]
                              .captureAndSave(filePath,
                                  fileName:
                                      'ticket-${DateTime.now().microsecondsSinceEpoch}');

                          if (result == null) return;
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: primaryColor,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              !widget.isOffline
                                  ? translate('share_on')
                                  : 'Share On',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: black,
                              ),
                            ),
                            const Gap(defaultPadding / 2),
                            SvgPicture.asset('assets/icons/whatsapp_green.svg'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        Align(
          alignment: Alignment.topCenter,
          child: ConfettiWidget(
            confettiController: confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            blastDirection: pi / 2,
            maxBlastForce: 10, // set a lower max blast force
            minBlastForce: 2, // set a lower min blast force
            emissionFrequency: 0.6,
            numberOfParticles: 1, // a lot of particles at once
            // gravity: 0.05,
            shouldLoop: false,
          ),
        ),
      ],
    );
  }

  Padding _invitationWidget({
    required String? companyImageUrl,
    required String companyName,
    required Color darkColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        top: defaultPadding,
        left: defaultPadding,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipOval(
            child: CircleAvatar(
              radius: 30,
              backgroundColor: Colors.transparent,
              backgroundImage:
                  (companyImageUrl != null && companyImageUrl.isNotEmpty
                      ? Image.network(companyImageUrl.replaceAll('"', '')).image
                      : Image.asset('assets/images/default_profile.png').image),
            ),
          ),
          const Gap(defaultPadding / 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  translate('invitation_from'),
                  style: TextStyle(
                    fontSize: 13,
                    color: darkColor,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                Text(
                  companyName,
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SpecialOffersWidget extends StatelessWidget {
  const SpecialOffersWidget({
    super.key,
    required this.darkColor,
    required this.offerList,
  });

  final Color? darkColor;
  final List<Offer> offerList;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF5F5F5),
      child: Column(
        children: [
          specialOfferLabel(),
          const Gap(defaultPadding),
          Expanded(
            child: OfferList(
              darkColor: darkColor,
              offerList: offerList,
            ),
          ),
        ],
      ),
    );
  }

  Widget specialOfferLabel() {
    return Container(
      padding: const EdgeInsets.only(
        top: defaultPadding,
        left: defaultPadding,
        right: defaultPadding,
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/icons/discount.svg',
            colorFilter: ColorFilter.mode(
              darkColor!,
              BlendMode.srcATop,
            ),
          ),
          const Gap(defaultPadding / 2),
          Flexible(
            child: Text(
              'Special Offers for you at $kEventTitle',
              style: TextStyle(
                color: darkColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OfferList extends StatefulWidget {
  const OfferList({
    super.key,
    required this.darkColor,
    required this.offerList,
  });

  final Color? darkColor;
  final List<Offer> offerList;

  @override
  State<OfferList> createState() => _OfferListState();
}

class _OfferListState extends State<OfferList> {
  bool isLoading = false;

  Future<void> _init() async {
    await context.read<OfferListProvider>().getOfferList();

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return !isLoading
        ? ListView.separated(
            padding: const EdgeInsets.all(defaultPadding),
            shrinkWrap: true,
            itemCount: widget.offerList.length,
            itemBuilder: (context, index) {
              final offerObj = widget.offerList[index];
              return Card(
                clipBehavior: Clip.hardEdge,
                elevation: 6,
                shadowColor: grey.withValues(alpha: 0.5),
                child: InkWell(
                  splashFactory: InkSparkle.splashFactory,
                  onTap: () async {
                    final bool? popResult = await push(
                      context,
                      OfferDetailPage(
                        offerDetails: offerObj,
                        heroTagIndex: index,
                        primaryColor: widget.darkColor,
                      ),
                    );

                    if (popResult ?? false) {
                      setState(() {
                        isLoading = true;
                      });
                      _init();
                    }
                  },
                  child: OfferTile(
                    darkColor: widget.darkColor,
                    brandIcon: offerObj.imageBigthumbUrl,
                    brandName: offerObj.brandname,
                    offerImg: offerObj.imageUrl,
                    offerTitle: offerObj.offerTitle,
                    offerSubTitle: offerObj.offerDetails,
                    offerValidity: offerObj.dateInDMY,
                    isOptedIn: offerObj.isOpted,
                    heroTagIndex: index,
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) {
              return const Gap(defaultPadding / 2);
            },
          )
        : const CentralProgressIndicator();
  }
}

class _TicketDetailsWidget extends StatelessWidget {
  const _TicketDetailsWidget({
    required this.name,
    required this.location,
    required this.validText,
    required this.qr,
    required this.darkColor,
    required this.lightColor,
    required this.imageUrl,
    required this.eventLogo,
    required this.ticketIconUrl,
    required this.ticketTypeLogo,
    this.isOffline = false,
    required this.ticketType,
  });

  final String name;

  final String location;

  final String validText;

  final String qr;

  final Color darkColor;

  final Color lightColor;

  final String? imageUrl;

  final bool upgradeActive = false;

  final String? eventLogo;
  final String? ticketTypeLogo;
  final String? ticketIconUrl;

  final bool isOffline;

  final TicketType ticketType;

  @override
  Widget build(BuildContext context) {
    final double circleRadius;
    final double paddingBottom;

    if (SizeConfig.isLaptop || SizeConfig.isDesktop) {
      circleRadius = 50;
    } else {
      circleRadius = SizeConfig.width / 10;
    }

    if (upgradeActive) {
      paddingBottom = 20;
    } else {
      paddingBottom = 0;
    }

    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: 0,
            bottom: paddingBottom,
          ),
          child: Card(
            clipBehavior: Clip.hardEdge,
            elevation: 5,
            shadowColor: lightColor,
            color: darkColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(defaultBorderRadius),
            ),
            child: Column(
              children: [
                eventLogo != null
                    ? Image.network(
                        eventLogo!,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;

                          return ShimmerContainer(
                            height: 60,
                            width: SizeConfig.width,
                          );
                        },
                      )
                    : const SizedBox(),
                Padding(
                  padding: const EdgeInsets.all(defaultPadding),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: circleRadius,
                            backgroundImage: imageUrl != null && imageUrl != ''
                                ? NetworkImage(imageUrl!)
                                : Image.asset(
                                        'assets/images/default_profile.png')
                                    .image,
                          ),
                          const Gap(defaultPadding / 2),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: white,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  location,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: white,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Gap(defaultPadding / 2),
                      Visibility(
                        visible: ticketTypeLogo != null,
                        child: Padding(
                          padding: const EdgeInsets.only(top: defaultPadding),
                          child: CachedNetworkImage(
                            imageUrl: ticketTypeLogo ?? '',
                            height: 30,
                          ),
                        ),
                      ),
                      Visibility(
                        visible:
                            ticketTypeLogo == null && ticketIconUrl != null,
                        child: Padding(
                          padding:
                              const EdgeInsets.only(right: defaultPadding / 4),
                          child: SvgPicture.network(
                            ticketTypeLogo ?? '',
                            height: 30,
                          ),
                        ),
                      ),
                      const Gap(defaultPadding / 2),
                      WText(
                        ticketType == TicketType.single
                            ? 'Single Entry'
                            : 'Multi Entry',
                      ),
                      const Gap(defaultPadding / 2),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: defaultPadding),
                            child: Container(
                              width: SizeConfig.width,
                              height: 280,
                              decoration: BoxDecoration(
                                backgroundBlendMode: BlendMode.srcATop,
                                color: black.withValues(alpha: 0.15),
                                borderRadius:
                                    BorderRadius.circular(defaultBorderRadius),
                              ),
                              child: Stack(
                                clipBehavior: Clip.hardEdge,
                                alignment: Alignment.center,
                                children: [
                                  Positioned(
                                    top: 20,
                                    child: Column(
                                      children: [
                                        QrImageView(
                                          data: qr,
                                          eyeStyle: const QrEyeStyle(
                                            color: white,
                                            eyeShape: QrEyeShape.square,
                                          ),
                                          dataModuleStyle:
                                              const QrDataModuleStyle(
                                            color: white,
                                            dataModuleShape:
                                                QrDataModuleShape.square,
                                          ),
                                          size: 200,
                                        ),
                                        Text(
                                          qr,
                                          style: const TextStyle(
                                            color: white,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          (!isOffline)
                                              ? translate('show_this_code')
                                              : 'Show this code at the entrance gate.',
                                          style: const TextStyle(
                                            color: white,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            top: 5,
                            child: Container(
                              padding: const EdgeInsets.all(
                                defaultPadding / 4,
                              ),
                              decoration: const BoxDecoration(
                                color: white,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  bottomRight: Radius.circular(10),
                                ),
                              ),
                              child: Text(
                                validText,
                                style: TextStyle(
                                  color: darkColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        upgradeActive
            ? Positioned(
                bottom: 0,
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    translate('upgrade_multi_entry'),
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
            : const SizedBox.shrink(),
      ],
    );
  }
}
