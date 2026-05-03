import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/helpers/color_helpers.dart';
import 'package:kisan_lite/providers/companies_provider.dart';
import 'package:like_button/like_button.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../constants.dart';
import '../localisation/languages.dart';

class CollapsedPanel extends StatefulWidget {
  const CollapsedPanel({
    super.key,
    required this.onTap,
    required this.companyColor,
    required this.onLikeClicked,
    required this.liked,
  });
  final VoidCallback onTap;
  final Color companyColor;

  final VoidCallback onLikeClicked;
  final bool liked;

  @override
  State<CollapsedPanel> createState() => _CollapsedPanelState();
}

class _CollapsedPanelState extends State<CollapsedPanel> {
  late bool isLiked;

  @override
  void initState() {
    super.initState();

    isLiked = widget.liked;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      width: double.maxFinite,
      decoration: const BoxDecoration(
        color: white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(defaultBorderRadius * 2),
          topRight: Radius.circular(defaultBorderRadius * 2),
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              height: 5,
            ),
            Row(
              children: [
                const Gap(defaultPadding),
                Container(
                  margin: const EdgeInsets.only(top: 22),
                  padding: const EdgeInsets.all(defaultPadding - 4),
                  decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(
                      defaultBorderRadius,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 2,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                  child: LikeButton(
                    isLiked: isLiked,
                    bubblesColor: BubblesColor(
                      dotPrimaryColor: Colors.pink,
                      dotSecondaryColor: widget.companyColor,
                    ),
                    circleSize: 0.0,
                    onTap: (val) async {
                      widget.onLikeClicked();
                      isLiked = !isLiked;
                      return isLiked;
                    },
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        context
                                    .read<CompaniesProvider>()
                                    .representatives.isEmpty
                            ? '${context.read<CompaniesProvider>().representatives.length} representatives are online'
                            : context
                                        .read<CompaniesProvider>()
                                        .representatives
                                        .length >
                                    1
                                ? '${context.read<CompaniesProvider>().representatives.length} representatives are online'
                                : '${context.read<CompaniesProvider>().representatives.length} representative is online',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: defaultPadding),
                        width: double.maxFinite,
                        child: InkWell(
                          onTap: widget.onTap,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Shimmer.fromColors(
                                period: const Duration(seconds: 3),
                                baseColor: widget.companyColor,
                                highlightColor:
                                    widget.companyColor.withValues(alpha: 0.3),
                                child: Container(
                                  width: double.maxFinite,
                                  padding: const EdgeInsets.all(defaultPadding),
                                  decoration: BoxDecoration(
                                      color: widget.companyColor,
                                      borderRadius: BorderRadius.circular(
                                          defaultBorderRadius)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.call,
                                        color: colorAccordingToBg(
                                            widget.companyColor),
                                      ),
                                      const Gap(defaultPadding),
                                      Text(
                                        translate('contact'),
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: colorAccordingToBg(
                                              widget.companyColor),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.call,
                                    color:
                                        colorAccordingToBg(widget.companyColor),
                                  ),
                                  const Gap(defaultPadding / 2),
                                  Text(
                                    translate('contact'),
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: colorAccordingToBg(
                                          widget.companyColor),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
