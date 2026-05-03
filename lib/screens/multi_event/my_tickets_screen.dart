import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
// import 'package:go_router/go_router.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/basic_helpers.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/kisan_register.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:kisan_lite/screens/multi_event/ticket_detail_screen.dart';
import 'package:kisan_lite/screens/multi_event/ticket_form.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';
import 'package:provider/provider.dart';

// import '../../environments/deeplink_env.dart';
import '../../helpers/logger.dart';
import '../../helpers/multi_event/kisan_register/helper/constants.dart';
import '../../helpers/multi_event/kisan_register/model/ticket_response.dart';
import '../../helpers/navigation_helpers.dart';
import '../../helpers/pop_ups.dart';
import '../../providers/ticket_provider.dart';
import 'buy_tickets_screen.dart';

class MyTicketsScreen extends StatefulWidget {
  const MyTicketsScreen({
    super.key,
    // this.isFromDeeplink = false,
    this.endpoint = '',
  });

  // final bool isFromDeeplink;
  final String endpoint;

  @override
  State<MyTicketsScreen> createState() => _MyTicketsScreenState();
}

class _MyTicketsScreenState extends State<MyTicketsScreen> {
  bool allTicketsAssigned = false;
  bool isLoading = true;

  List<MultiEventData> eventList = [];

  List<MultiEventData> unAssignedEventList = [];
  List<MultiEventData> assignedEventList = [];

  List<Tickets> unassignedTicketList = [];
  List<Tickets> assignedTicketList = [];

  Map<MyTicketsEventDetails, List<Tickets>> ua = {};

  @override
  void initState() {
    _initTicketingData();
    super.initState();
  }

  Future<void> _initTicketingData() async {
    ua.clear();
    unAssignedEventList.clear();
    assignedEventList.clear();
    unassignedTicketList.clear();
    assignedTicketList.clear();

    final unAssigned = await KisanEvent.getAllUnassignedMyTickets();
    final assigned = await KisanEvent.getAllAssignedMyTickets();

    for (final i in unAssigned!) {
      unAssignedEventList.add(i);
    }

    for (final i in assigned!) {
      assignedEventList.add(i);
    }

    for (final j in unAssignedEventList) {
      ua.addAll({j.eventDetails!: j.tickets!});
    }

    for (final j in unAssignedEventList) {
      for (final k in j.tickets!) {
        unassignedTicketList.add(k);
      }
    }

    for (final j in assignedEventList) {
      for (final k in j.tickets!) {
        assignedTicketList.add(k);
      }
    }

    /// Prepares & sets PageView widgets when My Tickets is navigated
    /// with or without Deeplink.
    setPageView();

    setState(() {
      isLoading = false;
    });
  }

  /// Prepares & sets PageView widgets when My Tickets is navigated
  /// with or without Deeplink.
  void setPageView() {
    // TicketListTab tab;
    // String msg;

    // if (widget.isFromDeeplink == true) {
    //   DeeplinkEnv.deeplink = false;

    //   showSnackBarForDeeplink(widget.endpoint);
    //   // widget.endpoint == 'at' > for Unassigned tickets tab
    //   // widget.endpoint == 'mt' > for Assigned tickets tab
    //   if (widget.endpoint == 'at') {
    //     tab = TicketListTab.unassigned;
    //     msg = translate('generate_ticket_qr');
    //     context.read<TicketProvider>().initMyTicketsPaging(tab: tab, msg: msg);
    //     context.read<TicketProvider>().pageController =
    //         PageController(initialPage: 0);
    //   } else {
    //     tab = TicketListTab.assigned;
    //     msg = translate('view_ticket_qr');
    //     context.read<TicketProvider>().initMyTicketsPaging(tab: tab, msg: msg);
    //     context.read<TicketProvider>().pageController =
    //         PageController(initialPage: 1);
    //   }
    // } else {
    context.read<TicketProvider>().initMyTicketsPaging();
    context.read<TicketProvider>().pageController =
        PageController(initialPage: 0);
    // }
  }

  /// Shows snackbar based on [unassignedTicketList], [assignedTicketList] items
  /// and Deeplink [endpoint] keyword.
  ///
  /// `'at'` is for Unassigned Tickets tab.
  /// `'mt'` is for Assigned Tickets tab.
  void showSnackBarForDeeplink(String endpoint) {
    if (unassignedTicketList.isEmpty && assignedTicketList.isEmpty) {
      snak(context, translate('no_ticket'));
    } else {
      if (endpoint == 'at' && unassignedTicketList.isEmpty) {
        snak(context, translate('no_unassigned_ticket'));
      }

      if (endpoint == 'mt' && assignedTicketList.isEmpty) {
        snak(context, translate('no_assigned_ticket'));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // if (widget.isFromDeeplink) {
        //   popAll(context);
        //   context.go('/home');
        //   return false;
        // }
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            translate('my_ticket_list'),
          ),
          leading: IconButton(
            onPressed: () {
              // if (widget.isFromDeeplink) {
              //   popAll(context);
              //   context.go('/home');
              // } else {
              pop(context);
              // }
            },
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
          ),
        ),
        body: !isLoading
            ? Consumer<TicketProvider>(
                builder: (context, state, _) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: defaultPadding),
                        child: unassignedTicketList.isNotEmpty ||
                                assignedTicketList.isEmpty
                            ? tabSelectorWidget(state)
                            : ticketAssignedWidget(),
                      ),
                      //const Gap(defaultPadding),

                      unassignedTicketList.isNotEmpty ||
                              assignedTicketList.isEmpty
                          ? Expanded(child: ticketListingPageBody(state))
                          : Expanded(
                              child: Scrollbar(
                                thickness: 6,
                                radius:
                                    const Radius.circular(defaultBorderRadius),
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: defaultPadding,
                                    // vertical: defaultPadding,
                                  ),
                                  itemCount: assignedEventList.length,
                                  itemBuilder: (context, index) {
                                    final eventDetailObj =
                                        assignedEventList[index];
                                    return Column(
                                      children: [
                                        assignedListHeader(
                                          context,
                                          eventDetailObj.eventDetails,
                                        ),
                                        const Gap(defaultPadding),
                                        contentAssignedList(
                                          eventDetailObj.eventDetails!.id,
                                          eventName: eventDetailObj
                                              .eventDetails!.emailName!,
                                        ),
                                      ],
                                    );
                                  },
                                  separatorBuilder: (context, index) {
                                    return SizedBox(
                                      width: MediaQuery.of(context).size.width,
                                      height: 20,
                                      child: OverflowBox(
                                        maxWidth:
                                            MediaQuery.of(context).size.width,
                                        child: Divider(color: Colors.grey[300]),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                    ],
                  );
                },
              )
            : const CentralProgressIndicator(),
      ),
    );
  }

  Widget tabSelectorWidget(TicketProvider state) {
    const activeBgColor = green;
    const activeFgColor = white;

    const inactiveBgColor = Color(0xffF5F5F5);
    const inactiveFgColor = Color(0xff606060);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: defaultPadding / 2),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(defaultBorderRadius * 3 - 10),
              boxShadow: const [
                BoxShadow(
                  blurRadius: 2,
                  color: Colors.black38,
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    highlightColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    onTap: () {
                      state.changeTicketTab(TicketListTab.unassigned);
                    },
                    child: Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(defaultPadding),
                      decoration: BoxDecoration(
                        color: state.ticketListTab == TicketListTab.unassigned
                            ? activeBgColor
                            : inactiveBgColor,
                        borderRadius: const BorderRadius.only(
                          topLeft:
                              Radius.circular(defaultBorderRadius * 3 - 10),
                          bottomLeft:
                              Radius.circular(defaultBorderRadius * 3 - 10),
                        ),
                      ),
                      child: Text(
                        translate('unassigned'),
                        style: TextStyle(
                          fontWeight:
                              state.ticketListTab == TicketListTab.unassigned
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                          color: state.ticketListTab == TicketListTab.unassigned
                              ? activeFgColor
                              : inactiveFgColor,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    highlightColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    onTap: () {
                      state.changeTicketTab(TicketListTab.assigned);
                    },
                    child: Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(defaultPadding),
                      decoration: BoxDecoration(
                        color: state.ticketListTab == TicketListTab.assigned
                            ? activeBgColor
                            : inactiveBgColor,
                        borderRadius: const BorderRadius.only(
                          topRight:
                              Radius.circular(defaultBorderRadius * 3 - 10),
                          bottomRight:
                              Radius.circular(defaultBorderRadius * 3 - 10),
                        ),
                      ),
                      child: Text(
                        translate('assigned'),
                        style: TextStyle(
                          fontWeight:
                              state.ticketListTab == TicketListTab.assigned
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                          color: state.ticketListTab == TicketListTab.assigned
                              ? activeFgColor
                              : inactiveFgColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        assignedEventList.isNotEmpty
            ? Column(
                children: [
                  const Gap(defaultPadding / 2),
                  Text(state.pageMsg),
                  const Gap(defaultPadding / 2),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: defaultPadding / 10,
                    child: OverflowBox(
                      maxWidth: MediaQuery.of(context).size.width,
                      child: Divider(color: Colors.grey[300]),
                    ),
                  ),
                ],
              )
            : unAssignedEventList.isNotEmpty
                ? Column(
                    children: [
                      const Gap(defaultPadding / 2),
                      Text(state.pageMsg),
                      const Gap(defaultPadding / 2),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: defaultPadding / 10,
                        child: OverflowBox(
                          maxWidth: MediaQuery.of(context).size.width,
                          child: Divider(color: Colors.grey[300]),
                        ),
                      ),
                    ],
                  )
                : const SizedBox.shrink(),
      ],
    );
  }

  Widget ticketAssignedWidget() {
    return SizedBox(
      height: defaultPadding * 1.5,
      child: OverflowBox(
        maxWidth: MediaQuery.of(context).size.width,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: defaultPadding / 4),
          color: paleGreen,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle_rounded,
                color: green,
                size: 19,
              ),
              const Gap(5),
              Text(
                translate('all_ticket_assign'),
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  color: green,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget ticketListingPageBody(TicketProvider state) {
    return PageView(
      controller: state.pageController,
      onPageChanged: state.changePageFromInt,
      children: [
        Scrollbar(
          thickness: 6,
          radius: const Radius.circular(defaultBorderRadius),
          child: ua.isNotEmpty
              ? ListView.separated(
                  padding:
                      const EdgeInsets.symmetric(horizontal: defaultPadding),
                  primary: true,
                  itemCount: ua.length,
                  //shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final eventListObj = ua.entries;
                    return Column(
                      children: [
                        unAssignedListHeader(
                          context,
                          eventListObj.elementAt(index).key,
                        ),
                        const Gap(defaultPadding),
                        contentUnAssignedList(eventListObj.elementAt(index)),
                      ],
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: 20,
                      child: OverflowBox(
                        maxWidth: MediaQuery.of(context).size.width,
                        child: Divider(color: Colors.grey[300]),
                      ),
                    );
                  },
                )
              : Center(
                  child: Text(translate('no_ticket_found')),
                ),
        ),
        Scrollbar(
          thickness: 6,
          radius: const Radius.circular(defaultBorderRadius),
          child: assignedEventList.isNotEmpty
              ? ListView.separated(
                  padding:
                      const EdgeInsets.symmetric(horizontal: defaultPadding),
                  itemCount: assignedEventList.length,
                  itemBuilder: (context, index) {
                    final eventDetailObj = assignedEventList[index];
                    return Column(
                      children: [
                        assignedListHeader(
                          context,
                          eventDetailObj.eventDetails,
                        ),
                        const Gap(defaultPadding),
                        contentAssignedList(
                          eventDetailObj.eventDetails!.id!,
                          eventName: eventDetailObj.eventDetails!.title!,
                        ),
                      ],
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: 20,
                      child: OverflowBox(
                        maxWidth: MediaQuery.of(context).size.width,
                        child: Divider(color: Colors.grey[300]),
                      ),
                    );
                  },
                )
              : Center(
                  child: Text(translate('no_ticket_found')),
                ),
        ),
      ],
    );
  }

  Widget unAssignedListHeader(
      BuildContext context, MyTicketsEventDetails? eventDetails) {
    final darkColor = eventDetails!.eventPrimaryColor != null
        ? strToColor(eventDetails.eventPrimaryColor!)
        : singleEntry;
    final lightColor = eventDetails.eventSecondaryColor != null
        ? strToColor(eventDetails.eventSecondaryColor!)
        : singleEntryLight;
    return Padding(
      padding: const EdgeInsets.only(top: defaultPadding / 2),
      child: Row(
        children: [
          eventDetails.appDetailsLogo == null
              ? const CircleAvatar(
                  backgroundColor: Colors.transparent,
                  radius: 22,
                  backgroundImage: AssetImage(
                      'assets/images/defaultprofileorganization.jpg'),
                )
              : CircleAvatar(
                  backgroundColor: Colors.transparent,
                  radius: 22,
                  backgroundImage: NetworkImage(eventDetails.appDetailsLogo!),
                ),
          const Gap(defaultPadding / 2),
          Expanded(
            flex: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  eventDetails.title!,
                  style: const TextStyle(
                    fontSize: 14,
                    overflow: TextOverflow.ellipsis,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Color.fromARGB(29, 255, 255, 255),
                        offset: Offset(0, 3),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
                Text(
                  '${eventDetails.emailDate ?? ''}, ${eventDetails.eventHostCity ?? ''}',
                  style: const TextStyle(
                    fontSize: 14,
                    overflow: TextOverflow.ellipsis,
                    shadows: [
                      Shadow(
                        color: Color.fromARGB(29, 255, 255, 255),
                        offset: Offset(0, 3),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          eventDetails.showBuyButton
              ? OutlinedButton.icon(
                  onPressed: () async {
                    await KisanEvent.setEventId(eventDetails.eventId!);

                    if (!context.mounted) return;
                    await push(
                      context,
                      const BuyTicketsScreen(),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: lightColor,
                    foregroundColor: darkColor,
                    padding: EdgeInsets.zero,
                    side: BorderSide(
                      color: darkColor,
                    ),
                  ),
                  icon: SvgPicture.asset(
                    'assets/icons/Bulk-Ticket-2.svg',
                    width: 9,
                    height: 12,
                    colorFilter: ColorFilter.mode(
                      darkColor,
                      BlendMode.srcATop,
                    ),
                  ),
                  label: Text(
                    translate('buy'),
                    style: TextStyle(
                      color: darkColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }

  Widget assignedListHeader(
      BuildContext context, MyTicketsEventDetails? eventDetails) {
    final darkColor = eventDetails!.eventPrimaryColor != null
        ? strToColor(eventDetails.eventPrimaryColor!)
        : singleEntry;
    final lightColor = eventDetails.eventSecondaryColor != null
        ? strToColor(eventDetails.eventSecondaryColor!)
        : singleEntryLight;
    return Padding(
      padding: const EdgeInsets.only(top: defaultPadding / 2),
      child: Row(
        children: [
          eventDetails.appDetailsLogo == null
              ? Image.asset(
                  'assets/images/defaultprofileorganization.jpg',
                  width: 45,
                  height: 45,
                )
              : Image.network(
                  eventDetails.appDetailsLogo!,
                  width: 45,
                  height: 45,
                ),
          const Gap(defaultPadding / 2),
          Expanded(
            flex: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  eventDetails.title ?? '',
                  style: const TextStyle(
                    fontSize: 14,
                    overflow: TextOverflow.ellipsis,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Color.fromARGB(29, 255, 255, 255),
                        offset: Offset(0, 3),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
                Text(
                  '${eventDetails.emailDate ?? ''}, ${eventDetails.eventHostCity ?? ''}',
                  style: const TextStyle(
                    fontSize: 14,
                    overflow: TextOverflow.ellipsis,
                    shadows: [
                      Shadow(
                        color: Color.fromARGB(29, 255, 255, 255),
                        offset: Offset(0, 3),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          eventDetails.showBuyButton
              ? OutlinedButton.icon(
                  onPressed: () async {
                    await KisanEvent.setEventId(eventDetails.eventId!);

                    if (!context.mounted) return;
                    await push(
                      context,
                      const BuyTicketsScreen(),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: lightColor,
                    foregroundColor: darkColor,
                    padding: EdgeInsets.zero,
                    side: BorderSide(color: darkColor),
                  ),
                  icon: SvgPicture.asset(
                    'assets/icons/Bulk-Ticket-2.svg',
                    width: 9,
                    height: 12,
                    colorFilter: ColorFilter.mode(
                      darkColor,
                      BlendMode.srcATop,
                    ),
                  ),
                  label: Text(
                    translate('buy'),
                    style: TextStyle(
                      color: darkColor,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }

  Widget contentUnAssignedList(
      MapEntry<MyTicketsEventDetails, List<Tickets>> unAssignedTickets) {
    return ListView.separated(
      primary: false,
      shrinkWrap: true,
      padding: const EdgeInsets.only(
        bottom: defaultPadding,
      ),
      itemBuilder: (context, index) {
        final unAssignedTicket = unAssignedTickets.value[index];
        return UnassignedTicketsTile(
          ticket: unAssignedTicket,
          onTap: () async {
            logger.i('Unassigned tile');

            if (kEventDetailsInfoResponse == null ||
                kEventDetailsInfoResponse != null &&
                    kEventId != unAssignedTicket.eventId) {
              await KisanEvent.setEventId(unAssignedTicket.eventId!);
            }

            if (!context.mounted) return;
            final bool? reload = await push(
              context,
              TicketForm(
                ticketList: unAssignedTickets.value,
                currentTicket: unAssignedTicket,
                currentTicketIndex: index,
              ),
            );

            if (reload ?? false) {
              setState(() {
                isLoading = true;
              });

              _initTicketingData();
            }
          },
        );
      },
      separatorBuilder: (context, index) {
        return const Gap(defaultPadding);
      },
      itemCount: unAssignedTickets.value.length,
    );
  }

  Widget contentAssignedList(int? eventId, {required String eventName}) {
    return ListView.separated(
      primary: false,
      shrinkWrap: true,
      padding: const EdgeInsets.only(
        bottom: defaultPadding,
      ),
      itemBuilder: (context, index) {
        final ticket = assignedTicketList[index];
        kEventTitle = eventName;
        return eventId == ticket.eventId
            ? AssignedTicketsTile(
                onTap: () {
                  logger.i('assigned tile');

                  push(
                      context,
                      TicketDetailScreen(
                        tickets: assignedTicketList,
                        selectedTicketIndex: index,
                      ));
                },
                ticket: ticket,
              )
            : const SizedBox();
      },
      separatorBuilder: (context, index) {
        final ticket = assignedTicketList[index];
        return eventId == ticket.eventId
            ? const Gap(defaultPadding)
            : const SizedBox();
      },
      itemCount: assignedTicketList.length,
    );
  }
}

class AssignedTicketsTile extends StatelessWidget {
  const AssignedTicketsTile({
    super.key,
    required this.onTap,
    required this.ticket,
  });

  final VoidCallback onTap;
  final Tickets ticket;

  @override
  Widget build(BuildContext context) {
    final primaryColor = ticket.ticketPrimaryColor != null
        ? strToColor(ticket.ticketPrimaryColor!)
        : singleEntry;
    final secondaryColor = ticket.ticketSecondaryColor != null
        ? strToColor(ticket.ticketSecondaryColor!)
        : singleEntryLight;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(defaultBorderRadius),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(defaultBorderRadius),
          border: Border.all(color: primaryColor),
          color: secondaryColor,
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(
                defaultPadding / 2,
              ),
              child: Stack(
                children: [
                  Row(
                    children: [
                      ClipOval(
                        child: CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.transparent,
                          backgroundImage: ticket.imageUrl != null &&
                                  ticket.imageUrl!.isNotEmpty
                              ? Image.network(ticket.imageUrl!).image
                              : Image.asset('assets/images/default_profile.png')
                                  .image,
                        ),
                      ),
                      const Gap(defaultPadding / 2),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${ticket.firstName ?? ''} ${ticket.lastName ?? ''}',
                              style: TextStyle(
                                fontSize: 16,
                                color: primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              ticket.mobile ?? '',
                              style: TextStyle(
                                fontSize: 11,
                                color: primaryColor,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  (ticket.displayDay != null && ticket.displayMonth != null)
                      ? ticket.ticketType == TicketType.single
                          ? Positioned(
                              top: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: defaultPadding / 2,
                                  vertical: defaultPadding / 8,
                                ),
                                decoration: ShapeDecoration(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                        defaultBorderRadius),
                                  ),
                                  color: primaryColor,
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      '${ticket.displayDay} ${ticket.displayMonth}',
                                      style: const TextStyle(
                                        color: white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : const SizedBox.shrink()
                      : const SizedBox.shrink()
                ],
              ),
            ),
            //Spacer(),
            Container(
              padding: const EdgeInsets.all(defaultPadding / 2),
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: const BorderRadius.only(
                  bottomRight: Radius.circular(defaultBorderRadius - 1),
                  bottomLeft: Radius.circular(defaultBorderRadius - 1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        ticket.ticketNote ?? '',
                        style: const TextStyle(
                          fontSize: 8,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        ticket.ticketTypeName ?? '',
                        style: const TextStyle(
                          fontSize: 8,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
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
    );
  }
}

class UnassignedTicketsTile extends StatelessWidget {
  const UnassignedTicketsTile({
    super.key,
    required this.ticket,
    required this.onTap,
  });

  final Tickets ticket;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final lightColor = ticket.ticketSecondaryColor != null
        ? strToColor(ticket.ticketSecondaryColor!)
        : singleEntryLight;
    final darkColor = ticket.ticketPrimaryColor != null
        ? strToColor(ticket.ticketPrimaryColor!)
        : singleEntry;

    final ticketType = ticket.ticketTypeName ?? '';

    final ticketText = 'Assign $ticketType';
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(defaultBorderRadius),
      splashColor: darkColor,
      child: Container(
        padding: const EdgeInsets.only(
          left: defaultPadding,
          right: defaultPadding / 3,
          top: defaultPadding,
          bottom: defaultPadding,
        ),
        decoration: BoxDecoration(
          color: lightColor,
          border: Border.all(color: darkColor),
          borderRadius: BorderRadius.circular(defaultBorderRadius),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(defaultPadding),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: darkColor),
              ),
              child: ticket.unassignedUserLogo!.contains('.svg')
                  ? SvgPicture.network(
                      ticket.unassignedUserLogo ?? '',
                      width: 20,
                      height: 20,
                    )
                  : Image.network(
                      ticket.unassignedUserLogo ?? '',
                      width: 20,
                      height: 20,
                    ),
            ),
            const Gap(defaultPadding / 2),
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ticket.mediaUrl == null
                      ? Row(
                          children: [
                            Text(
                              ticketText,
                              style: TextStyle(
                                color: darkColor,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            SvgPicture.network(
                              ticket.ticketIconUrl ?? '',
                              height: 20,
                              width: 20,
                            )
                          ],
                        )
                      : Text(
                          ticketText,
                          style: TextStyle(
                            color: darkColor,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                  ticket.mediaUrl != null
                      ? Image.network(
                          ticket.mediaUrl!,
                          alignment: Alignment.centerLeft,
                          width: 180,
                          height: 25,
                        )
                      : const SizedBox(),
                ],
              ),
            ),
            SizedBox(
              width: 40,
              child: DottedLine(
                dashColor: darkColor.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
