import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
// import 'package:go_router/go_router.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/helper/constants.dart';
import 'package:kisan_lite/localisation/languages.dart';

import '../../constants.dart';
import '../../helpers/basic_helpers.dart';
import '../../helpers/multi_event/kisan_register/kisan_register.dart';
import '../../helpers/multi_event/kisan_register/model/pending_invites_response.dart';
import '../../helpers/navigation_helpers.dart';
import '../../widgets/central_progress_indicator.dart';
import 'invite_detail_screen.dart';

class PendingInviteList extends StatefulWidget {
  const PendingInviteList({
    super.key,
    // this.isFromDeeplink = false,
  });

  // final bool isFromDeeplink;

  @override
  State<PendingInviteList> createState() => _PendingInviteListState();
}

class _PendingInviteListState extends State<PendingInviteList> {
  List<Invites> invitations = [];
  List<MultiEventInviteData> invitesEventList = [];

  bool isLoading = true;

  Map<MyPendingInvitesEventDetails, List<Invites>> eventInvites = {};

  @override
  void initState() {
    _init();
    super.initState();
  }

  Future<void> _init() async {
    invitesEventList.clear();
    eventInvites.clear();
    invitations.clear();

    final eventInviteData =
        await KisanEvent.getAllMultiEventPendingInvitations(kEventCode);

    for (final i in eventInviteData) {
      invitesEventList.add(i);
    }

    for (final j in invitesEventList) {
      eventInvites.addAll({j.eventDetails: j.invites});
    }

    setState(() {
      isLoading = false;
    });
  }

  Future<void> _loadImages(Invites invites) async {
    if (invites.mediaUrl != null) {
      await precacheImage(NetworkImage(invites.mediaUrl!), context);
    }

    if (invites.ticketIconUrl != null) {
      if (!mounted) return;
      await precacheImage(NetworkImage(invites.ticketIconUrl!), context);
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
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(translate('pending_invitation')),
              Text(
                translate('accept_invitation_qr'),
                style: const TextStyle(color: grey, fontSize: 12),
              ),
            ],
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
            ? Scrollbar(
                thickness: 6,
                radius: const Radius.circular(defaultBorderRadius),
                child: eventInvites.isNotEmpty
                    ? ListView.separated(
                        primary: true,
                        padding: const EdgeInsets.symmetric(
                          horizontal: defaultPadding,
                          //vertical: defaultPadding,
                        ),
                        itemBuilder: (context, index) {
                          final eventDetailObj = eventInvites.entries;
                          return Column(
                            children: [
                              header(
                                context,
                                eventDetailObj.elementAt(index).key,
                              ),
                              const Gap(defaultPadding),
                              contentPendingInviteList(
                                eventDetailObj.elementAt(index).key,
                                eventDetailObj.elementAt(index).value,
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
                        itemCount: eventInvites.length,
                      )
                    : Center(
                        child: Text(translate('no_invites_found')),
                      ),
              )
            : const CentralProgressIndicator(),
      ),
    );
  }

  Widget header(
    BuildContext context,
    MyPendingInvitesEventDetails eventDetails,
  ) {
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
                  eventDetails.title,
                  style: const TextStyle(
                    fontSize: 14,
                    overflow: TextOverflow.ellipsis,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Color.fromARGB(
                          29,
                          255,
                          255,
                          255,
                        ),
                        offset: Offset(0, 3),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
                Text(
                  '${eventDetails.emailDate}, ${eventDetails.eventHostCity}',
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
        ],
      ),
    );
  }

  Widget contentPendingInviteList(
    MyPendingInvitesEventDetails eventDetails,
    List<Invites> inviteTickets,
  ) {
    return ListView.separated(
      primary: false,
      shrinkWrap: true,
      padding: const EdgeInsets.only(bottom: defaultPadding / 2),
      itemBuilder: (context, index) {
        final invites = inviteTickets[index];
        return _PendingTicketTile(
          onTap: () async {
            await _loadImages(invites);

            if (!context.mounted) return;
            final bool? reload = await push(
              context,
              InviteDetailScreen(
                inviteTicket: invites,
                eventDetails: eventDetails,
              ),
            );

            if (reload ?? false) {
              setState(() {
                isLoading = true;
              });

              _init();
            }
          },
          inviteTicket: invites,
        );
      },
      separatorBuilder: (context, index) {
        return const Gap(defaultPadding);
      },
      itemCount: inviteTickets.length,
    );
  }
}

class _PendingTicketTile extends StatelessWidget {
  _PendingTicketTile({
    Key? key,
    required this.onTap,
    required this.inviteTicket,
  }) {
    lightColor = singleEntryLight;
    darkColor = singleEntry;

    key = super.key;
  }

  final Invites inviteTicket;

  final VoidCallback onTap;

  late final Color lightColor;

  late final Color darkColor;

  @override
  Widget build(BuildContext context) {
    final primaryColor = inviteTicket.ticketPrimaryColor != null
        ? strToColor(inviteTicket.ticketPrimaryColor!)
        : singleEntry;
    final secondaryColor = inviteTicket.ticketSecondaryColor != null
        ? strToColor(inviteTicket.ticketSecondaryColor!)
        : singleEntryLight;

    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(defaultBorderRadius),
          border: Border.all(color: primaryColor),
          color: secondaryColor,
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(defaultPadding / 2),
              child: Row(
                children: [
                  ClipOval(
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.transparent,
                      backgroundImage:
                          inviteTicket.invitedByImageBigthumbUrl != "" &&
                                  inviteTicket.invitedByImageBigthumbUrl != null
                              ? NetworkImage(
                                  inviteTicket.invitedByImageBigthumbUrl!)
                              : const AssetImage(
                                      'assets/images/default_profile.png')
                                  as ImageProvider<Object>,
                    ),
                  ),
                  const Gap(defaultPadding / 4),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/Bulk-Message.svg',
                              width: 12,
                              height: 9,
                              colorFilter: ColorFilter.mode(
                                primaryColor,
                                BlendMode.srcATop,
                              ),
                            ),
                            const Gap(5),
                            Text(
                              translate('invitation_from'),
                              style: TextStyle(
                                fontSize: 9,
                                color: primaryColor,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          inviteTicket.invitedByOrganisationName,
                          style: TextStyle(
                            fontSize: 16,
                            color: primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton(
                    onPressed: onTap,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: white,
                      foregroundColor: primaryColor,
                    ),
                    child: Text(
                      translate('view'),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(defaultPadding / 2),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(defaultBorderRadius - 1),
                  bottomRight: Radius.circular(defaultBorderRadius - 1),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    inviteTicket.ticketNote ?? '',
                    style: TextStyle(
                      color: white.withValues(alpha: 0.75),
                      fontSize: 8,
                    ),
                  ),
                  Text(
                    inviteTicket.ticketTypeName,
                    style: TextStyle(
                      color: white.withValues(alpha: 0.75),
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                    ),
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
