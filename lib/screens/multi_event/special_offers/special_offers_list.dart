import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/providers/offer_list_provider.dart';
import 'package:provider/provider.dart';

import '../../../helpers/navigation_helpers.dart';
import '../ticket_detail_screen.dart';

class SpecialOffersList extends StatelessWidget {
  const SpecialOffersList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white.withValues(alpha: 0.95),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => pop(context),
          icon: const Icon(Icons.arrow_back_ios_rounded),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Special Offers',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const Gap(defaultPadding / 3),
            Text(
              '${context.read<OfferListProvider>().offerListCount} offers',
              style: const TextStyle(
                color: grey,
                fontWeight: FontWeight.w300,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
      body: Consumer<OfferListProvider>(
        builder: (context, offerListProvider, _) {
          return OfferList(
            darkColor: green,
            offerList: offerListProvider.offerList,
          );
        },
      ),
    );
  }
}
