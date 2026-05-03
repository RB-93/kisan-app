import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/logger.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/helper/constants.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/kisan_register.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/pending_invites_response.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:kisan_lite/providers/homescreen_provider.dart';
import 'package:kisan_lite/screens/multi_event/ticket_detail_screen.dart';
import 'package:provider/provider.dart';
import 'package:sn_progress_dialog/sn_progress_dialog.dart';

import '../../helpers/basic_helpers.dart';
import '../../helpers/navigation_helpers.dart';
import '../../helpers/pop_ups.dart';
import '../../widgets/white_text.dart';

class InviteDetailScreen extends StatelessWidget {
  const InviteDetailScreen({
    super.key,
    required this.inviteTicket,
    required this.eventDetails,
  });

  final Invites inviteTicket;
  final MyPendingInvitesEventDetails eventDetails;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(translate('invitation_details')),
        leading: IconButton(
          onPressed: () {
            pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      bottomNavigationBar: AcceptButton(
        onTap: () async {
          ProgressDialog pd = ProgressDialog(context: context);

          pd.show(msg: 'Loading...');
          try {
            final ticket = await KisanEvent.acceptInvite(
              inviteTicket.invitationCode,
              eventDetails.eventcode,
            );
            pd.close();

            if (!context.mounted) return;
            context.read<HomeScreenProvider>().getAppStart();

            if (isEventDetailsJourney) {
              pop(context, true);
            } else {
              popAll(context);
              push(
                  context,
                  TicketDetailScreen.single(
                    ticket: ticket,
                    showConfettie: true,
                  ));
            }
          } catch (e, s) {
            snak(context, translate('something_went_wrong'));
            pd.close();
            logger.e(
              'Accept invite error',
              error: e,
              stackTrace: s,
            );
          }
        },
        ticket: inviteTicket,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: defaultPadding,
            vertical: defaultPadding / 2,
          ),
          child: Column(
            children: [
              DetailCard(
                eventLogo: eventDetails.appTicketLogo,
                inviteeImage: inviteTicket.imageUrl,
                inviteeFirstName: inviteTicket.firstName,
                inviteeLastName: inviteTicket.lastName,
                state: inviteTicket.inviteState,
                city: inviteTicket.inviteCity,
                ticketType: inviteTicket.ticketTypeName,
                ticketLogo: inviteTicket.ticketIconUrl,
                ticketMediaUrl: inviteTicket.mediaUrl,
                primaryColor: inviteTicket.ticketPrimaryColor != null
                    ? strToColor(inviteTicket.ticketPrimaryColor!)
                    : singleEntry,
                secondaryColor: inviteTicket.ticketSecondaryColor != null
                    ? strToColor(inviteTicket.ticketSecondaryColor!)
                    : singleEntryLight,
              ),
              const Gap(defaultPadding * 1.5),
              DetailInviteWidget(
                orgImageUrl: inviteTicket.invitedByImageBigthumbUrl,
                orgName: inviteTicket.invitedByOrganisationName,
                primaryColor: inviteTicket.ticketPrimaryColor != null
                    ? strToColor(inviteTicket.ticketPrimaryColor!)
                    : singleEntry,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailInviteWidget extends StatelessWidget {
  const DetailInviteWidget({
    super.key,
    required this.orgName,
    required this.orgImageUrl,
    required this.primaryColor,
  });

  final String? orgName;

  final String? orgImageUrl;

  final Color primaryColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: defaultPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipOval(
            child: CircleAvatar(
              radius: 30,
              backgroundColor: Colors.transparent,
              backgroundImage: orgImageUrl != "" && orgImageUrl != null
                  ? NetworkImage(orgImageUrl!.replaceAll('"', ''))
                  : const AssetImage('assets/images/default_profile.png')
                      as ImageProvider<Object>,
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
                    color: primaryColor,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                Text(
                  orgName!,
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

class DetailCard extends StatelessWidget {
  const DetailCard({
    super.key,
    required this.eventLogo,
    required this.inviteeImage,
    required this.inviteeFirstName,
    required this.inviteeLastName,
    required this.state,
    required this.city,
    required this.ticketType,
    required this.ticketLogo,
    required this.ticketMediaUrl,
    required this.primaryColor,
    required this.secondaryColor,
  });

  final String? eventLogo;
  final String? inviteeImage;

  final String inviteeFirstName;
  final String inviteeLastName;
  final String state;
  final String city;
  final String ticketType;

  final String? ticketLogo;
  final String? ticketMediaUrl;

  final Color primaryColor;
  final Color secondaryColor;

  @override
  Widget build(BuildContext context) {
    return Card(
      //margin: const EdgeInsets.only(top: defaultPadding * 2),
      elevation: 5,
      color: secondaryColor,
      shadowColor: secondaryColor,
      child: SizedBox(
        width: double.maxFinite,
        child: Padding(
          padding: const EdgeInsets.all(defaultPadding / 2),
          child: Column(
            children: [
              Visibility(
                visible: eventLogo != null,
                child: Image.network(
                  eventLogo ?? '',
                  height: 30,
                ),
              ),
              const Gap(defaultPadding / 2),
              CircleAvatar(
                radius: 75,
                backgroundColor: Colors.white,
                backgroundImage: inviteeImage != null && inviteeImage != ''
                    ? NetworkImage(inviteeImage!)
                    : context
                                    .read<HomeScreenProvider>()
                                    .profile!
                                    .userProfile!
                                    .imageUrl !=
                                null &&
                            context
                                .read<HomeScreenProvider>()
                                .profile!
                                .userProfile!
                                .imageUrl!
                                .isNotEmpty
                        ? NetworkImage(context
                            .read<HomeScreenProvider>()
                            .profile!
                            .userProfile!
                            .imageUrl!)
                        : const AssetImage('assets/images/default_profile.png')
                            as ImageProvider<Object>,
              ),
              const Gap(defaultPadding / 2),
              Theme(
                data: ThemeData(
                    textTheme: TextTheme(
                        headlineMedium: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                ))),
                child: Builder(
                  builder: (context) {
                    return FittedBox(
                      child: Text(
                        '$inviteeFirstName $inviteeLastName',
                        style: Theme.of(context).textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                    );
                  },
                ),
              ),
              const Gap(defaultPadding / 2),
              Text(
                '$city, $state, 🇮🇳',
                style: TextStyle(
                  fontWeight: FontWeight.w300,
                  fontSize: 16,
                  color: primaryColor,
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: defaultPadding / 2),
                padding: const EdgeInsets.symmetric(
                  horizontal: defaultPadding,
                  vertical: defaultPadding / 6,
                ),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                  ),
                ),
                child: Text(
                  ticketType,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: white,
                  ),
                ),
              ),
              const Gap(defaultPadding / 2),
              ticketMediaUrl != null
                  ? Image.network(
                      ticketMediaUrl!,
                      alignment: Alignment.center,
                      width: 220,
                      height: 30,
                    )
                  : ticketLogo != null
                      ? SvgPicture.network(
                          ticketLogo!,
                          height: 20,
                          width: 20,
                          /* colorFilter: ColorFilter.mode(
                                strToColor(ticketBorderColor!),
                                BlendMode.srcATop,
                              ), */
                        )
                      : const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }
}

class AcceptButton extends StatelessWidget {
  const AcceptButton({
    super.key,
    required this.onTap,
    required this.ticket,
  });

  final VoidCallback onTap;
  final Invites ticket;

  @override
  Widget build(BuildContext context) {
    final primaryColor = ticket.ticketPrimaryColor != null
        ? strToColor(ticket.ticketPrimaryColor!)
        : singleEntry;
    final secondaryColor = ticket.ticketSecondaryColor != null
        ? strToColor(ticket.ticketSecondaryColor!)
        : singleEntryLight;

    return Container(
      height: 80,
      color: secondaryColor,
      padding: const EdgeInsets.all(defaultPadding),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: secondaryColor,
        ),
        child: WText(translate('accept_invitation')),
      ),
    );
  }
}
