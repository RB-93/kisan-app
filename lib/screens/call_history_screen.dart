import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:kisan_lite/model/activity.dart';
import 'package:kisan_lite/screens/company_details_screen.dart';
import 'package:kisan_lite/screens/product_details_screen.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';

import 'package:kisan_lite/providers/call_history_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class CallHistoryScreen extends StatefulWidget {
  const CallHistoryScreen({super.key});

  @override
  State<CallHistoryScreen> createState() => _CallHistoryScreenState();
}

class _CallHistoryScreenState extends State<CallHistoryScreen> {
  bool isLoading = true;

  bool searchActivited = false;

  @override
  void initState() {
    super.initState();

    _init();
  }

  Future<void> _init() async {
    await context.read<CallHistoryProvider>().getCallHistory();

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: !isLoading
          ? SafeArea(
              bottom: false,
              child: Consumer<CallHistoryProvider>(
                builder: (context, provider, _) {
                  return Padding(
                    padding: const EdgeInsets.only(
                      left: defaultPadding,
                      right: defaultPadding,
                    ),
                    child: Column(
                      children: [
                        !searchActivited
                            ? Row(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        setState(() {
                                          searchActivited = true;
                                        });
                                      });
                                    },
                                    icon: const Icon(
                                      (Icons.search),
                                      color: grey,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    'activity'.tr(),
                                    style: const TextStyle(
                                      color: grey,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              )
                            : Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: TextField(
                                  autofocus: true,
                                  controller: context
                                      .read<CallHistoryProvider>()
                                      .searchEditingController,
                                  onSubmitted: (val) {
                                    if (val.isEmpty) {
                                      return;
                                    }
                                    context
                                        .read<CallHistoryProvider>()
                                        .searchClicked();
                                  },
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: const Color(0xffF8F8F8),
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                            defaultBorderRadius)),
                                    hintText:
                                        'search_person_product_company'.tr(),
                                    suffixIcon: IconButton(
                                      onPressed: () async {
                                        setState(() {
                                          searchActivited = false;
                                          isLoading = true;
                                        });

                                        await context
                                            .read<CallHistoryProvider>()
                                            .searchReset();

                                        setState(() {
                                          isLoading = false;
                                        });
                                      },
                                      icon: const Icon(Icons.close),
                                    ),
                                  ),
                                ),
                              ),
                        Visibility(
                          visible: provider.totalCallHistoryCount != null &&
                              provider.totalCallHistoryCount! > 0,
                          replacement: noItems(),
                          child: Expanded(
                            child: Scrollbar(
                              thumbVisibility: false,
                              radius: const Radius.circular(10),
                              child: PagedListView<int, ActivityViewModel>(
                                pagingController:
                                    provider.callHistorypagingController,
                                builderDelegate: PagedChildBuilderDelegate<
                                    ActivityViewModel>(
                                  itemBuilder: (context, item, index) {
                                    return CallHistoryTile(data: item);
                                  },
                                  firstPageProgressIndicatorBuilder: (context) {
                                    return LoadingAnimationWidget
                                        .fourRotatingDots(
                                      color: green,
                                      size: 50,
                                    );
                                  },
                                  firstPageErrorIndicatorBuilder: (context) {
                                    return const Text('Something went wrong.');
                                  },
                                  newPageErrorIndicatorBuilder: (context) {
                                    return const Text('Something went wrong.');
                                  },
                                  newPageProgressIndicatorBuilder: (context) =>
                                      SizedBox(
                                    width: 100,
                                    height: 100,
                                    child:
                                        LoadingAnimationWidget.fourRotatingDots(
                                      color: green,
                                      size: 50,
                                    ),
                                  ),
                                  noItemsFoundIndicatorBuilder: (context) {
                                    return noItems();
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),

                        /// Bottom bar spacing

                        Visibility(
                          visible: !searchActivited,
                          child: const Gap(70),
                        ),
                      ],
                    ),
                  );
                },
              ),
            )
          : const CentralProgressIndicator(),
    );
  }

  Widget noItems() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 100),
        child: Text(
          'call_history_empty'.tr(),
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xff606060),
            fontSize: 20,
          ),
        ),
      ),
    );
  }
}

class CallHistoryTile extends StatelessWidget {
  const CallHistoryTile({
    super.key,
    required this.data,
  });

  final ActivityViewModel data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: defaultPadding / 2),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: 1,
            color: Colors.grey.shade300,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(width: 1, color: Colors.grey.shade300),
              image: DecorationImage(
                image: data.imageUrl != null && data.imageUrl!.isNotEmpty
                    ? NetworkImage(data.imageUrl!)
                    : Image.asset('assets/images/default_profile.png').image,
              ),
            ),
          ),
          const Gap(defaultPadding / 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        data.userName,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Visibility(
                      visible: data.enableWhatsApp,
                      child: InkWell(
                        onTap: () async {
                          final url =
                              'whatsapp://send?phone=${data.mobile}&text=Hi, I need some help';
                          if (!await launchUrl(Uri.parse(url),
                              mode: LaunchMode.externalApplication)) {
                            throw Exception('Could not launch ');
                          }
                          // launchUrlString(url);
                        },
                        child: SvgPicture.asset(
                          'assets/icons/whatsapp_green.svg',
                          width: 30,
                        ),
                      ),
                    ),
                    const Gap(defaultPadding / 4),
                    Visibility(
                      visible: data.enableCall,
                      child: InkWell(
                        onTap: () async {
                          if (!await launchUrl(Uri.parse('tel:${data.mobile}'),
                              mode: LaunchMode.externalApplication)) {
                            throw Exception('Could not launch ');
                          }
                          // launchUrlString('tel:${data.mobile}');
                        },
                        child: const CircleAvatar(
                          backgroundColor: Color(0xffE5F3EB),
                          radius: 15,
                          child: Icon(
                            Icons.call,
                            color: Color(0xff58C12A),
                            size: 15,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const Gap(defaultPadding / 4),
                Row(
                  children: [
                    activityIcon,
                    const Gap(defaultPadding / 4),
                    Text(
                      data.timeText,
                      style: const TextStyle(color: Color(0xff58C12A)),
                    ),
                  ],
                ),
                const Gap(defaultPadding / 4),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        activityText,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    const Gap(defaultPadding / 4),
                    Expanded(
                      flex: 2,
                      child: activityItem(context),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget get activityIcon {
    switch (data.activityType) {
      case ActivityType.call:
        {
          return const Icon(
            Icons.north_east_rounded,
            size: 20,
            color: Color(0xff58C12A),
          );
        }
      case ActivityType.whatsapp:
        {
          return SvgPicture.asset(
            'assets/icons/whatsapp_green.svg',
            height: 20,
          );
        }
      case ActivityType.callbackRequest:
        {
          return const Icon(
            Icons.phone_callback_rounded,
            size: 20,
            color: Color(0xff58C12A),
          );
        }
    }
  }

  String get activityText {
    switch (data.activityType) {
      case ActivityType.call:
        {
          return 'you_connected_on_call'.tr();
        }

      case ActivityType.whatsapp:
        {
          return 'you_connected_on_whatsapp'.tr();
        }
      case ActivityType.callbackRequest:
        {
          return 'you_requested_na_call_for'.tr();
        }
    }
  }

  Widget activityItem(BuildContext context) {
    return InkWell(
      onTap: () {
        if (data.productId != null) {
          push(context, ProductDetailsScreen(productId: data.productId!));
        } else {
          push(context, CompanyDetailsScreen(companyId: data.companyId));
        }
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Visibility(
            visible: data.miniImage != null,
            replacement: Container(
              height: 25,
              width: 25,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.grey.shade300, width: 1),
                image:
                    DecorationImage(image: NetworkImage(data.miniImage ?? '')),
              ),
            ),
            child: Container(
              height: 25,
              width: 25,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.grey.shade300, width: 1),
                image:
                    DecorationImage(image: NetworkImage(data.miniImage ?? '')),
              ),
            ),
          ),
          const Gap(defaultPadding / 2),
          Expanded(
            child: Text(
              (data.productName ?? data.companyName) ?? '',
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: const TextStyle(fontSize: 10),
            ),
          ),
          const Icon(
            Icons.keyboard_arrow_right_rounded,
            color: Colors.grey,
          )
        ],
      ),
    );
  }
}
