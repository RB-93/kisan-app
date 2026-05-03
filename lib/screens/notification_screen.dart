import 'package:flutter/material.dart';
// import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/device_size/size_config.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/providers/notifications_provider.dart';
import 'package:kisan_lite/screens/webinar/webinar_detail.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

// import '../environments/deeplink_env.dart';
import '../localisation/languages.dart';
import '../model/notifications.dart';
import '../providers/webinar_provider.dart';
import '../widgets/white_text.dart';
import 'product_details_screen.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({
    super.key,
    this.isFromDeeplink = false,
  });

  final bool isFromDeeplink;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool isLoading = false;

  @override
  void initState() {
    // if (widget.isFromDeeplink == true) {
    //   DeeplinkEnv.deeplink = false;
    // }
    super.initState();
  }

  Future<void> _init() async {
    setState(() {
      isLoading = true;
    });

    context.read<NotificatonsProvider>().initNotificationPagingController();

    await context.read<NotificatonsProvider>().getNotifications(1);

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (widget.isFromDeeplink) {
          popAll(context);
          context.go('/home');
          return false;
        }
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            translate('noti'),
          ),
          leading: IconButton(
            onPressed: () async {
              if (widget.isFromDeeplink) {
                popAll(context);
                context.go('/home');
              } else {
                pop(context);
              }
            },
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
          ),
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            _init();
          },
          child: Consumer<NotificatonsProvider>(
            builder: (context, provider, _) {
              return CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.all(defaultPadding),
                    sliver: PagedSliverList<int, Records>.separated(
                      pagingController: provider.notificationPagingController,
                      builderDelegate: PagedChildBuilderDelegate(
                        animateTransitions: true,
                        newPageProgressIndicatorBuilder: (context) => SizedBox(
                          width: 100,
                          height: 100,
                          child: LoadingAnimationWidget.fourRotatingDots(
                            color: green,
                            size: 50,
                          ),
                        ),
                        noItemsFoundIndicatorBuilder: (context) {
                          return Text(translate('no_notifications'));
                        },
                        itemBuilder: (context, notification, index) {
                          return notificationTile(notification, index);
                        },
                      ),
                      separatorBuilder: (context, index) {
                        return const Gap(defaultPadding);
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget notificationTile(Records r, int index) {
    if (r.action != null) {
      switch (r.action) {
        case 'org_product_promotion':
          {
            final String id = r.id;
            final String companyName = r.field8 ?? '';

            final String companyImage = r.field9 ?? '';

            final String productName = r.field1 ?? '';
            final String productImage = r.field11 ?? '';

            final int? productId = int.tryParse(r.field4 ?? '');

            const midMsg = 'has invited you to see their product';

            return Card(
              color: r.tappedDatetime != null ||
                      context
                          .read<NotificatonsProvider>()
                          .notificationTapped[index]
                  ? white
                  : faintGreen2,
              clipBehavior: Clip.hardEdge,
              child: InkWell(
                onTap: () {
                  if (productId != null) {
                    context.read<NotificatonsProvider>().tapped(id, index);
                    push(
                      context,
                      ProductDetailsScreen(
                        productId: productId,
                      ),
                    );
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: defaultPadding,
                    top: defaultPadding,
                    right: defaultPadding,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: white,
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: const [
                                BoxShadow(
                                  color: grey,
                                  offset: Offset(0, 1),
                                  blurRadius: 2,
                                ),
                              ],
                              image: DecorationImage(
                                image: companyImage != ''
                                    ? NetworkImage(companyImage)
                                    : const AssetImage(
                                            'assets/images/defaultprofileorganization.jpg')
                                        as ImageProvider,
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                          ),
                          const Gap(defaultPadding),
                          Flexible(
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: '$companyName ',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const TextSpan(text: '$midMsg '),
                                  TextSpan(
                                    text: productName,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Gap(defaultPadding),
                      AspectRatio(
                        aspectRatio: 1 / 1,
                        child: Container(
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: productImage != ''
                                  ? NetworkImage(
                                      productImage,
                                    )
                                  : const AssetImage(
                                          'assets/images/cover_placeholder.png')
                                      as ImageProvider,
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: defaultPadding / 2,
                          right: defaultPadding,
                          bottom: defaultPadding / 2,
                        ),
                        child: Row(
                          children: [
                            TextButton(
                              onPressed: () {
                                if (productId != null) {
                                  context
                                      .read<NotificatonsProvider>()
                                      .tapped(id, index);

                                  push(
                                    context,
                                    ProductDetailsScreen(
                                      productId: productId,
                                    ),
                                  );
                                }
                              },
                              style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero),
                              child: const Text(
                                'SEE DETAILS',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

        case 'org_event_promotion' || 'custom_event_promotion':
          {
            final String id = r.id;
            final String webinarName = r.field1 ?? '';

            final String notificationImage = r.field11 ?? '';

            const midMsg = 'has invited you to see their webinar';

            final String companyImage = r.field9 ?? '';

            final String companyName = r.field8 ?? '';

            final int? wId = int.tryParse(r.field4 ?? '');

            return Card(
              color: r.tappedDatetime != null ||
                      context
                          .read<NotificatonsProvider>()
                          .notificationTapped[index]
                  ? white
                  : faintGreen2,
              clipBehavior: Clip.hardEdge,
              child: InkWell(
                onTap: () async {
                  context.read<NotificatonsProvider>().tapped(id, index);
                  await context
                      .read<WebinarProvider>()
                      .getWebinarDetails(webinarId: wId!);

                  if (!mounted) return;
                  if (context.read<WebinarProvider>().webinarData != null) {
                    push(
                      context,
                      WebinarDetail(
                        webinarId: wId,
                        webinarData:
                            context.read<WebinarProvider>().webinarData!,
                      ),
                    );
                  }
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: defaultPadding,
                        top: defaultPadding,
                        right: defaultPadding,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: white,
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: const [
                                BoxShadow(
                                  color: grey,
                                  offset: Offset(0, 1),
                                  blurRadius: 2,
                                ),
                              ],
                              image: DecorationImage(
                                image: companyImage != ''
                                    ? NetworkImage(companyImage)
                                    : const AssetImage(
                                            'assets/images/defaultprofileorganization.jpg')
                                        as ImageProvider,
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                          ),
                          const Gap(defaultPadding),
                          Flexible(
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: '$companyName ',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const TextSpan(text: '$midMsg '),
                                  TextSpan(
                                    text: webinarName,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(defaultPadding),
                    AspectRatio(
                      aspectRatio: 2 / 1,
                      child: Container(
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: notificationImage != ''
                                ? NetworkImage(
                                    notificationImage,
                                  )
                                : const AssetImage(
                                        'assets/images/cover_placeholder.png')
                                    as ImageProvider,
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        left: defaultPadding,
                        top: defaultPadding / 2,
                        right: defaultPadding,
                        bottom: defaultPadding / 2,
                      ),
                      child: Row(
                        children: [
                          TextButton(
                            onPressed: () async {
                              if (wId != null) {
                                context
                                    .read<NotificatonsProvider>()
                                    .tapped(id, index);
                                await context
                                    .read<WebinarProvider>()
                                    .getWebinarDetails(webinarId: wId);

                                if (!mounted) return;
                                if (context
                                        .read<WebinarProvider>()
                                        .webinarData !=
                                    null) {
                                  push(
                                    context,
                                    WebinarDetail(
                                      webinarId: wId,
                                      webinarData: context
                                          .read<WebinarProvider>()
                                          .webinarData!,
                                    ),
                                  );
                                }
                              }
                            },
                            style:
                                TextButton.styleFrom(padding: EdgeInsets.zero),
                            child: const Text(
                              'SEE DETAILS',
                              style: TextStyle(fontWeight: FontWeight.w600),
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

        case 'custom':
          {
            final String id = r.id;
            final String title = r.field1 ?? '';

            final String about = r.field2 ?? '';

            final String website = r.field6 ?? '';

            final String notificationImage = r.field11 ?? '';

            return Card(
              color: r.tappedDatetime != null ||
                      context
                          .read<NotificatonsProvider>()
                          .notificationTapped[index]
                  ? white
                  : faintGreen2,
              clipBehavior: Clip.hardEdge,
              child: InkWell(
                onTap: () {
                  context.read<NotificatonsProvider>().tapped(id, index);
                  push(
                    context,
                    _NotificationDetails(
                      image: notificationImage,
                      title: title,
                      about: about,
                      website: website,
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: defaultPadding,
                    top: defaultPadding,
                    right: defaultPadding,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              title,
                              softWrap: true,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Gap(defaultPadding),
                      AspectRatio(
                        aspectRatio: 2 / 1,
                        child: Container(
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: notificationImage != ''
                                  ? NetworkImage(
                                      notificationImage,
                                    )
                                  : const AssetImage(
                                          '/assets/images/cover_placeholder.png')
                                      as ImageProvider,
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: defaultPadding / 2,
                          right: defaultPadding,
                          bottom: defaultPadding / 2,
                        ),
                        child: Row(
                          children: [
                            TextButton(
                              onPressed: () {
                                context
                                    .read<NotificatonsProvider>()
                                    .tapped(id, index);
                                push(
                                  context,
                                  _NotificationDetails(
                                    image: notificationImage,
                                    title: title,
                                    about: about,
                                    website: website,
                                  ),
                                );
                              },
                              style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero),
                              child: const Text(
                                'SEE DETAILS',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

        case 'org_custom_promotion':
          {
            final String id = r.id;
            final String title = r.field1 ?? '';

            final String about = r.field2 ?? '';

            final String website = r.field6 ?? '';

            final String notificationImage = r.field11 ?? '';

            final String companyImage = r.field9 ?? '';

            return Card(
              color: r.tappedDatetime != null ||
                      context
                          .read<NotificatonsProvider>()
                          .notificationTapped[index]
                  ? white
                  : faintGreen2,
              clipBehavior: Clip.hardEdge,
              child: InkWell(
                onTap: () {
                  context.read<NotificatonsProvider>().tapped(id, index);
                  push(
                    context,
                    _NotificationDetails(
                      image: notificationImage,
                      title: title,
                      about: about,
                      website: website,
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: defaultPadding,
                    top: defaultPadding,
                    right: defaultPadding,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: white,
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: const [
                                BoxShadow(
                                  color: grey,
                                  offset: Offset(0, 1),
                                  blurRadius: 2,
                                ),
                              ],
                              image: DecorationImage(
                                image: companyImage != ''
                                    ? NetworkImage(companyImage)
                                    : AssetImage(companyImage) as ImageProvider,
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                          ),
                          const Gap(defaultPadding),
                          Flexible(
                            child: Text(
                              title,
                              softWrap: true,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Gap(defaultPadding),
                      AspectRatio(
                        aspectRatio: 2 / 1,
                        child: Container(
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: notificationImage != ''
                                  ? NetworkImage(
                                      notificationImage,
                                    )
                                  : const AssetImage(
                                          '/assets/images/cover_placeholder.png')
                                      as ImageProvider,
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: defaultPadding / 2,
                          right: defaultPadding,
                          bottom: defaultPadding / 2,
                        ),
                        child: Row(
                          children: [
                            TextButton(
                              onPressed: () {
                                context
                                    .read<NotificatonsProvider>()
                                    .tapped(id, index);
                                push(
                                  context,
                                  _NotificationDetails(
                                    image: notificationImage,
                                    title: title,
                                    about: about,
                                    website: website,
                                  ),
                                );
                              },
                              style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero),
                              child: const Text(
                                'SEE DETAILS',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

        case 'event_starts_soon':
          {
            final String id = r.id;
            final String webinarName = r.field1 ?? '';

            final String notificationImage = r.field11 ?? '';

            final String companyImage = r.field9 ?? '';

            final int? wId = int.tryParse(r.field4 ?? '');

            return Card(
              color: r.tappedDatetime != null ||
                      context
                          .read<NotificatonsProvider>()
                          .notificationTapped[index]
                  ? white
                  : faintGreen2,
              clipBehavior: Clip.hardEdge,
              child: InkWell(
                onTap: () async {
                  context.read<NotificatonsProvider>().tapped(id, index);

                  await context
                      .read<WebinarProvider>()
                      .getWebinarDetails(webinarId: wId!);

                  if (!mounted) return;
                  if (context.read<WebinarProvider>().webinarData != null) {
                    push(
                      context,
                      WebinarDetail(
                        webinarId: wId,
                        webinarData:
                            context.read<WebinarProvider>().webinarData!,
                      ),
                    );
                  }
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: defaultPadding,
                        top: defaultPadding,
                        right: defaultPadding,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: white,
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: const [
                                BoxShadow(
                                  color: grey,
                                  offset: Offset(0, 1),
                                  blurRadius: 2,
                                ),
                              ],
                              image: DecorationImage(
                                image: companyImage != ''
                                    ? NetworkImage(companyImage)
                                    : const AssetImage(
                                            'assets/images/defaultprofileorganization.jpg')
                                        as ImageProvider,
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                          ),
                          const Gap(defaultPadding),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Webinar is about to start'),
                                const Gap(defaultPadding / 2),
                                Text(
                                  webinarName,
                                  softWrap: true,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(defaultPadding),
                    AspectRatio(
                      aspectRatio: 2 / 1,
                      child: Container(
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: notificationImage != ''
                                ? NetworkImage(
                                    notificationImage,
                                  )
                                : const AssetImage(
                                        'assets/images/cover_placeholder.png')
                                    as ImageProvider,
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        left: defaultPadding,
                        top: defaultPadding / 2,
                        right: defaultPadding,
                        bottom: defaultPadding / 2,
                      ),
                      child: Row(
                        children: [
                          TextButton(
                            onPressed: () async {
                              if (wId != null) {
                                context
                                    .read<NotificatonsProvider>()
                                    .tapped(id, index);

                                await context
                                    .read<WebinarProvider>()
                                    .getWebinarDetails(webinarId: wId);

                                if (!mounted) return;
                                if (context
                                        .read<WebinarProvider>()
                                        .webinarData !=
                                    null) {
                                  push(
                                    context,
                                    WebinarDetail(
                                      webinarId: wId,
                                      webinarData: context
                                          .read<WebinarProvider>()
                                          .webinarData!,
                                    ),
                                  );
                                }
                              }
                            },
                            style:
                                TextButton.styleFrom(padding: EdgeInsets.zero),
                            child: const Text(
                              'SEE DETAILS',
                              style: TextStyle(fontWeight: FontWeight.w600),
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

        default:
          {
            return const SizedBox();
          }
      }
    }
    return const SizedBox();
  }
}

class _NotificationDetails extends StatelessWidget {
  const _NotificationDetails({
    required this.image,
    required this.title,
    required this.about,
    required this.website,
  });

  final String image;
  final String title;
  final String about;
  final String website;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () async {
            pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
        title: Text(translate('noti_detail')),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(defaultPadding),
          child: Card(
            clipBehavior: Clip.hardEdge,
            child: Column(
              children: [
                AspectRatio(
                  aspectRatio: 2 / 1,
                  child: Container(
                    clipBehavior: Clip.hardEdge,
                    /* constraints: const BoxConstraints(
                    maxWidth: 500,
                    maxHeight: 300,
                  ), */
                    /* width: double.maxFinite,
                  height: double.maxFinite, */
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: image != ''
                            ? NetworkImage(
                                image,
                              )
                            : const AssetImage(
                                    '/assets/images/cover_placeholder.png')
                                as ImageProvider,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ),
                /* Image.network(
                image,
                fit: BoxFit.fitWidth,
                width: SizeConfig.width,
              ), */
                Padding(
                  padding: const EdgeInsets.all(defaultPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Visibility(
                        visible: about != '',
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: defaultPadding / 2),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'About',
                                style: TextStyle(
                                  color: grey,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                              const Gap(defaultPadding / 2),
                              HtmlWidget(
                                about,
                                textStyle: const TextStyle(),
                              ),
                            ],
                          ),
                        ),
                      ),
                      website != ''
                          ? Padding(
                              padding:
                                  const EdgeInsets.only(top: defaultPadding),
                              child: ElevatedButton(
                                onPressed: () async {
                                  // if (website.contains('kisan.io') ||
                                  //     website.contains('kisan.one')) {
                                  //   FlutterBranchSdk.handleDeepLink(website);
                                  // } else {
                                    if (!await launchUrl(
                                      Uri.parse(
                                        website,
                                      ),
                                      mode: LaunchMode.externalApplication,
                                    )) {
                                      throw Exception('Could not launch ');
                                    }
                                    launchUrl(
                                      Uri.parse(
                                        website,
                                      ),
                                      mode: LaunchMode.externalApplication,
                                    );
                                  // }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: green,
                                  fixedSize: Size(
                                    SizeConfig.width,
                                    65,
                                  ),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                          defaultBorderRadius - 5)),
                                ),
                                child: const WText('Know More'),
                              ),
                            )
                          : const SizedBox.shrink(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
