import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/helpers/device_size/size_config.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/helper/constants.dart';

import '../constants.dart';

class OfferTile extends StatelessWidget {
  const OfferTile({
    super.key,
    required this.darkColor,
    required this.brandIcon,
    required this.brandName,
    required this.offerImg,
    required this.offerTitle,
    required this.offerSubTitle,
    required this.offerValidity,
    required this.isOptedIn,
    required this.heroTagIndex,
  });

  final Color? darkColor;

  final String? brandIcon;
  final String? brandName;
  final String? offerImg;
  final String? offerTitle;
  final String? offerSubTitle;
  final String? offerValidity;
  final String? isOptedIn;
  final int heroTagIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            offerImg != null && offerImg != ''
                ? Hero(
                    tag: 'offer-image-$heroTagIndex',
                    child: Image.network(
                      offerImg!,
                      width: SizeConfig.width,
                      height: 200,
                      fit: BoxFit.fill,
                      frameBuilder: (BuildContext context, Widget child,
                          int? frame, bool wasSynchronouslyLoaded) {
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
                      errorBuilder: (context, error, stackTrace) {
                        return Image.asset(
                          'assets/images/cover_placeholder.png',
                          width: SizeConfig.width,
                          height: 200,
                          fit: BoxFit.fill,
                        );
                      },
                    ),
                  )
                : Image.asset(
                    'assets/images/cover_placeholder.png',
                    width: SizeConfig.width,
                    height: 200,
                    fit: BoxFit.fill,
                  ),
            isOptedIn != null && isOptedIn != ''
                ? Positioned(
                    top: defaultPadding / 2,
                    right: defaultPadding / 2,
                    child: Container(
                      padding: const EdgeInsets.all(defaultPadding / 3),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFE9FDCD),
                            Color(0xFFE5FFEE),
                          ],
                        ),
                        borderRadius:
                            BorderRadius.circular(defaultBorderRadius),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            size: 14,
                            color: darkColor,
                          ),
                          const Gap(defaultPadding / 4),
                          Text(
                            'Opted in',
                            style: TextStyle(
                              color: darkColor,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : const SizedBox(),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(defaultPadding / 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                offerTitle ?? '-',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Gap(defaultPadding / 2),
              Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(text: 'At'),
                    const WidgetSpan(
                      child: Padding(
                        padding: EdgeInsets.only(right: defaultPadding / 2),
                      ),
                    ),
                    WidgetSpan(
                      child: Container(
                        width: 24,
                        height: 24,
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: brandIcon != null && brandIcon != ''
                                ? NetworkImage(brandIcon!)
                                : const AssetImage(
                                    'assets/images/defaultprofileorganization.jpg',
                                  ) as ImageProvider<Object>,
                            fit: BoxFit.fill,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: grey,
                              blurRadius: 2,
                              spreadRadius: 1,
                            )
                          ],
                        ),
                      ),
                    ),
                    const WidgetSpan(
                      child: Padding(
                        padding: EdgeInsets.only(right: defaultPadding / 2),
                      ),
                    ),
                    TextSpan(
                      text: brandName ?? '-',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: ' stall at $kEventTitle')
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
