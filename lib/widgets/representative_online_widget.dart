import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/helpers/color_helpers.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants.dart';
import '../helpers/device_size/size_config.dart';
import '../helpers/pop_ups.dart';
import '../localisation/languages.dart';
import '../model/representative.dart';
import '../providers/call_history_provider.dart';
import '../providers/companies_provider.dart';
import '../providers/homescreen_provider.dart';

class RepresetativesOnlineWIdget extends StatelessWidget {
  const RepresetativesOnlineWIdget({
    super.key,
    required this.onCallbackRequestClicked,
    required this.companyname,
    required this.productName,
    required this.companyId,
    required this.productId,
    required this.companyColor,
  });

  final VoidCallback onCallbackRequestClicked;

  final String? productName;

  final String companyname;
  final int companyId;
  final int? productId;

  final Color companyColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(defaultPadding),
      constraints: BoxConstraints(maxHeight: SizeConfig.height * 0.7),
      width: double.maxFinite,
      decoration: const BoxDecoration(
        color: white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(defaultBorderRadius * 2),
          topRight: Radius.circular(defaultBorderRadius * 2),
        ),
      ),
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(productName ?? companyname),
              const Gap(defaultPadding / 2),
              Text(
                '${translate('contactPopUpInfo')} $companyname',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const Gap(defaultPadding / 2),
          Expanded(
            child: context.read<CompaniesProvider>().representatives.isNotEmpty
                ? SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: context
                          .read<CompaniesProvider>()
                          .representatives
                          .map((e) => representativeTile(e, context))
                          .toList(),
                    ),
                  )
                : const Center(
                    child: Text('No representatives online'),
                  ),
          ),
          InkWell(
            onTap: onCallbackRequestClicked,
            child: Column(
              children: [
                const SizedBox(
                  height: 15,
                ),
                const Text(
                  'Get a call from the company',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const Gap(defaultPadding / 2),
                Container(
                  padding: const EdgeInsets.all(defaultPadding),
                  decoration: BoxDecoration(
                    color: companyColor,
                    borderRadius: BorderRadius.circular(defaultBorderRadius),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.phone_callback,
                        color: colorAccordingToBg(companyColor),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      Flexible(
                        child: Text(
                          translate('call_back_request'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: colorAccordingToBg(companyColor),
                          ),
                        ),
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

  Widget languageChips(String langStr) {
    final list = langStr.split(', ');

    return Wrap(
      spacing: 5,
      runSpacing: 5,
      children: list
          .map(
            (e) => Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color(0xffF9FFCC),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 5,
                vertical: 2,
              ),
              child: Text(
                e,
                style: const TextStyle(fontSize: 10),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget representativeTile(
    Representative r,
    BuildContext context,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: defaultPadding / 4),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: grey,
            backgroundImage: r.imageUrl != null &&
                    r.imageUrl!.isNotEmpty &&
                    r.imageUrl != 'None'
                ? NetworkImage(r.imageUrl!)
                : Image.asset('assets/images/default_profile.png').image,
          ),
          const Gap(defaultPadding),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${r.firstName ?? ''} ${r.lastName ?? ''}',
                  maxLines: 1,
                  overflow: TextOverflow.fade,
                ),
                const SizedBox(height: 2),
                languageChips(r.languages!)
              ],
            ),
          ),
          if (r.contactPhone ?? false)
            IconButton(
              onPressed: () async {
                if (!await launchUrl(Uri.parse('tel:${r.mobile}'),
                    mode: LaunchMode.externalApplication)) {
                  throw Exception('Could not launch ');
                }

                if (!context.mounted) return;
                final sent = await context
                    .read<CompaniesProvider>()
                    .individualCallback(
                        companyId: companyId,
                        productId: productId,
                        exhId: r.userId!,
                        userId: context
                            .read<HomeScreenProvider>()
                            .profile!
                            .userProfile!
                            .user!,
                        action: CallBackAction.call);

                if (sent) {
                  if (!context.mounted) return;
                  snak(context, 'Call request sent');
                  context.read<CallHistoryProvider>().getCallHistory();
                } else {
                  if (!context.mounted) return;
                  snak(context, 'Could not sent call request');
                }
              },
              icon: const CircleAvatar(
                backgroundColor: Color(0xffE5F3EB),
                radius: 16,
                child: Icon(
                  Icons.call,
                  color: Color(0xff58C12A),
                  size: 18,
                ),
              ),
            ),
          if (r.contactWhatsapp ?? false)
            IconButton(
              onPressed: () async {
                final sent =
                    await context.read<CompaniesProvider>().individualCallback(
                          companyId: companyId,
                          productId: productId,
                          exhId: r.userId!,
                          userId: context
                              .read<HomeScreenProvider>()
                              .profile!
                              .userProfile!
                              .user!,
                          action: CallBackAction.whatsapp,
                        );

                if (sent) {
                  if (!context.mounted) return;
                  snak(context, 'Whatsapp request sent');
                  context.read<CallHistoryProvider>().getCallHistory();
                } else {
                  if (!context.mounted) return;
                  snak(context, 'Could not sent whatsapp request');
                }
              },
              icon: Image.asset(
                'assets/images/whatsappGrey.png',
                height: 23,
              ),
            ),
        ],
      ),
    );
  }
}
