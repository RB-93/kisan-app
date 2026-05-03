import 'package:flutter/material.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/helper/constants.dart';

import '../helpers/multi_event/kisan_register/helper/slider_navigation.dart';
import '../model/top_adds.dart';

class AdWidget extends StatelessWidget {
  const AdWidget({
    super.key,
    required this.record,
  });

  final Records? record;

  @override
  Widget build(BuildContext context) {
    if (record == null ||
        record!.bigthumbUrl == null ||
        record!.bigthumbUrl!.isEmpty) {
      return const SizedBox();
    }
    return InkWell(
      onTap: () async {
        isFromHomescreen = true;

        await sliderNAdsNavHelper(
          record!,
          context,
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: defaultPadding / 2),
        child: Stack(
          children: [
            Container(
              constraints: const BoxConstraints(
                maxWidth: 400,
                maxHeight: 400,
              ),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(record!.bigthumbUrl!),
                ),
              ),
            ),
            Positioned(
              top: defaultPadding * 1.5,
              right: defaultPadding,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 5,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(2),
                  boxShadow: const [
                    BoxShadow(
                      offset: Offset(0, 2),
                      blurRadius: 1,
                      color: Colors.black45,
                    ),
                  ],
                ),
                child: const Text('AD'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
