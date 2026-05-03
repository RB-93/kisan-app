import 'dart:async';
import 'dart:developer';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:flutter/material.dart';
// import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/firebase/master_control_model.dart';
import 'package:kisan_lite/helpers/internet_connectivity/internet_connectivity.dart';
import 'package:kisan_lite/helpers/logger.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';

import 'package:kisan_lite/helpers/prefs_util.dart';
import 'package:kisan_lite/helpers/search_suggestion.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:kisan_lite/model/webinar.dart';
import 'package:kisan_lite/providers/ads_provider.dart';
import 'package:kisan_lite/providers/bottom_tabs_controller.dart';
import 'package:kisan_lite/providers/homescreen_provider.dart';
import 'package:kisan_lite/providers/login_info.dart';
import 'package:kisan_lite/providers/login_provider.dart';
import 'package:kisan_lite/providers/notifications_provider.dart';
import 'package:kisan_lite/routers/router.dart';
import 'package:kisan_lite/screens/categories_screen.dart';
import 'package:kisan_lite/screens/notification_screen.dart';

import 'package:kisan_lite/screens/user_profile_screen.dart';
import 'package:kisan_lite/screens/webinar/webinar_detail.dart';
import 'package:kisan_lite/screens/webinar/webinar_list_screen.dart';
import 'package:kisan_lite/services/push_notifications/push_notifications_service.dart';
import 'package:kisan_lite/widgets/ad_widget.dart';

import 'package:kisan_lite/widgets/app_drawer.dart';
import 'package:kisan_lite/widgets/app_shimmers.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';

import 'package:kisan_lite/widgets/product_tile.dart';

import 'package:provider/provider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shimmer/shimmer.dart';

// import '../environments/deeplink_env.dart';
import '../environments/environment.dart';
import '../helpers/color_helpers.dart';
import '../helpers/device_size/size_config.dart';
import '../helpers/multi_event/kisan_register/helper/constants.dart';
import '../helpers/multi_event/kisan_register/helper/slider_navigation.dart';
import '../helpers/multi_event/kisan_register/kisan_register.dart';
import '../services/remote_config_service/remote_config_service.dart';
import '../widgets/subtitle_text.dart';

import 'companies_screen.dart';
import 'company_details_screen.dart';

import 'product_details_screen.dart';
import 'products_and_company_screen.dart';
import 'products_screen.dart';

final testoptions = ['and', 'sd', 'sdv'];

class HomeScreen extends StatefulWidget {
  final Function(KTab) onNavigateToTab;
  final Function(bool) onDrawerStateChanged;

  const HomeScreen({
    super.key,
    bool useRouter = false,
    required this.onNavigateToTab,
    required this.onDrawerStateChanged,
  });

  static Page page({LocalKey? key}) => MaterialPage(
        child: HomeScreen(
          onNavigateToTab: (KTab tab) {},
          onDrawerStateChanged: (bool isOpen) {},
        ),
        key: key,
      );

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isLoading = true;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  bool searchActivated = false;

  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  FocusNode autocompleteFocus = FocusNode();

  StreamSubscription<Map>? streamSubscription;
  StreamController<String> controllerData = StreamController<String>();
  StreamController<String> controllerInitSession = StreamController<String>();

  void requestAutocompletefocus() {
    Future.delayed(const Duration(milliseconds: 100)).then((value) {
      if (!mounted) return;
      FocusScope.of(context).requestFocus(autocompleteFocus);
    });
  }

  @override
  void initState() {
    logger.i('=======homescreen called');
    super.initState();

    _init();
    // listenDynamicLinks();

    FirebaseMessaging.onMessageOpenedApp.listen((remoteMsg) {
      final notificationData = remoteMsg.data;

      logger.i('Notification : $notificationData');
    });
  }

  void listenDynamicLinks() {
    // streamSubscription = FlutterBranchSdk.listSession().listen((data) async {
    //   logger.i('listenDynamicLinks - DeepLink Data: $data');
    //   controllerData.sink.add((data.toString()));

    //   if (!mounted) return;

    //   // fills kPRofile here for Deeplink navigation
    //   // for data fields e.g., token, orderId, etc
    //   await KisanEvent.configure(
    //     bearer: 'Bearer ${loginInfo.token!}',
    //     clientId: clientId,
    //     clientSecrete: clientSecret,
    //     lang: context.read<LanguageProvider>().selectedLanguageKey,
    //     source: source,
    //     razorPayKey: razorpayID,
    //   );

    //   if (data.containsKey('+clicked_branch_link') &&
    //       data['+clicked_branch_link'] == true) {
    //     final lp = await FlutterBranchSdk.getLatestReferringParams();

    //     deeplinkUsingDeeplinkPath(lp['\$deeplink_path'], data);
    //   } else {
    //     if (data.isNotEmpty && data.containsKey('+non_branch_link')) {
    //       final link = data['+non_branch_link'];

    //       Uri uriLink = Uri.parse(link);

    //       deeplinkUsingNonBranchLink(uriLink);
    //     }
    //   }
    // }, onError: (error) {
    //   logger.e('InitSesseion error: ${error.toString()}');
    // });
  }

  // void deeplinkUsingDeeplinkPath(lp, Map data) async {
  //   if (lp.toString() == 'webinars') {
  //     context.read<BottomTabsController>().changePage(KTab.webinar);
  //   } else if (lp.toString() == 'mywebinars') {
  //     // DeeplinkEnv.deeplink = true;
  //     context.read<BottomTabsController>().changePage(KTab.webinar);
  //   } else if (lp.toString() == 'webinardetail') {
  //     await context
  //         .read<WebinarProvider>()
  //         .getWebinarDetails(webinarId: int.parse(data['id']));
  //     if (!mounted) return;
  //     push(
  //       context,
  //       WebinarDetail(
  //         webinarId: int.parse(data['id']),
  //         webinarData: context.read<WebinarProvider>().webinarData!,
  //       ),
  //     );
  //   } else if (lp.toString() == 'notifications') {
  //     push(context, const NotificationsScreen());
  //   } else if (lp.toString() == 'shortlisted_products') {
  //     // DeeplinkEnv.deeplink = true;
  //     context.read<BottomTabsController>().changePage(KTab.shortlisted);
  //   } else if (lp.toString() == 'shortlisted_companies') {
  //     // DeeplinkEnv.deeplink = true;
  //     context.read<BottomTabsController>().changePage(KTab.shortlisted);
  //   } else if (lp.toString() == 'categories') {
  //     push(context, const CategoriesScreen());
  //   } else if (lp.toString() == 'newly_added_product') {
  //     await context.read<HomeScreenProvider>().getNewlyAddedProducts();
  //     if (!mounted) return;
  //     push(
  //       context,
  //       const ProductsScreen(type: ProductsType.newlyAdded),
  //     );
  //   } else if (lp.toString() == 'newly_added_companies') {
  //     push(context, const CompaniesScreen(newlyAdded: true));
  //   } else if (lp.toString() == 'featured_brand') {
  //     push(
  //       context,
  //       const CompaniesScreen(featured: true),
  //     );
  //   } else if (lp.toString() == 'login') {
  //     push(
  //       context,
  //       const LoginScreen(),
  //     );
  //   } else if (lp.toString() == 'homepage') {
  //     push(
  //       context,
  //       HomeScreen(
  //         onNavigateToTab: (p0) {},
  //         onDrawerStateChanged: (p0) {},
  //       ),
  //     );
  //   } else if (lp.toString() == 'edit_profile') {
  //     // Get user profile data
  //     await context.read<HomeScreenProvider>().profileCreated();

  //     if (!mounted) return;
  //     push(
  //       context,
  //       const UserProfileScreen(
  //         userProfileType: UserProfileType.edit,
  //         // isFromDeeplink: true,
  //       ),
  //     );
  //   } else if (lp.toString() == 'product_detail') {
  //     push(
  //       context,
  //       ProductDetailsScreen(productId: int.parse(data['id'])),
  //     );
  //   } else if (lp.toString() == 'company_detail') {
  //     push(
  //       context,
  //       CompanyDetailsScreen(companyId: int.parse(data['id'])),
  //     );
  //   } else if (lp.toString() == 'buy_ticket') {
  //     if (kEventDetailsInfoResponse == null ||
  //         kEventDetailsInfoResponse != null) {
  //       await KisanEvent.setEventId(int.parse(data['e']));
  //     }
  //     if (!mounted) return;
  //     push(
  //       context,
  //       const BuyTicketsScreen(),
  //     );
  //   } else if (lp.toString() == 'pending_invites') {
  //     push(
  //       context,
  //       const PendingInviteList(),
  //     );
  //   } else if (lp.toString() == 'subcategories') {
  //     push(
  //       context,
  //       SubcatagoriesScreen(
  //         pavilionId: int.parse(data['id']),
  //         title: data['title'],
  //       ),
  //     );
  //   } else if (lp.toString() == 'event_details') {
  //     isFromHomescreen = true;
  //     push(
  //       context,
  //       EventScreen(eventId: int.parse(data['id'])),
  //     );
  //   } else if (lp.toString() == 'product_company') {
  //     push(
  //       context,
  //       ProductsCompaniesScreen(
  //         categoryId: int.parse(data['id']),
  //         categoryName: data['title'],
  //         searchString: null,
  //       ),
  //     );
  //   } else if (lp.toString() == 'change_language') {
  //     push(
  //       context,
  //       const SelectLanguageScreen(isInitialScreen: false),
  //     );
  //   } else {
  //     push(context, const PageNotFound());
  //   }
  // }

  // void deeplinkUsingNonBranchLink(Uri uriLink) async {
  //   if (uriLink.pathSegments[0].contains('webinardetail')) {
  //     if (uriLink.queryParameters.containsKey('wid')) {
  //       await context.read<WebinarProvider>().getWebinarDetails(
  //             webinarId: int.parse(uriLink.queryParameters.values.first),
  //           );
  //       if (!mounted) return;
  //       push(
  //         context,
  //         WebinarDetail(
  //           webinarId: int.parse(uriLink.queryParameters.values.first),
  //           webinarData: context.read<WebinarProvider>().webinarData!,
  //         ),
  //       );
  //     }
  //   } else if (uriLink.pathSegments[0].contains('subcategories')) {
  //     if (uriLink.queryParameters.containsKey('id') &&
  //         (uriLink.queryParameters.containsKey('title'))) {
  //       push(
  //         context,
  //         SubcatagoriesScreen(
  //           pavilionId: int.parse(uriLink.queryParameters.values.first),
  //           title: uriLink.queryParameters.values.last,
  //         ),
  //       );
  //     }
  //   } else if (uriLink.pathSegments[0].contains('product_company')) {
  //     if (uriLink.queryParameters.containsKey('id') &&
  //         (uriLink.queryParameters.containsKey('title'))) {
  //       push(
  //         context,
  //         ProductsCompaniesScreen(
  //           categoryId: int.parse(uriLink.queryParameters.values.first),
  //           categoryName: uriLink.queryParameters.values.last,
  //           searchString: null,
  //         ),
  //       );
  //     }
  //   } else if (uriLink.pathSegments[0].contains('event_details')) {
  //     isFromHomescreen = true;
  //     if (uriLink.queryParameters.containsKey('id')) {
  //       push(
  //         context,
  //         EventScreen(eventId: int.parse(uriLink.queryParameters.values.first)),
  //       );
  //     }
  //   } else if (uriLink.queryParameters.keys.contains('e')) {
  //     if (kEventDetailsInfoResponse == null ||
  //         kEventDetailsInfoResponse != null) {
  //       await KisanEvent.setEventId(
  //           int.parse(uriLink.queryParameters.values.first));
  //     }
  //     if (!mounted) return;
  //     push(
  //       context,
  //       const BuyTicketsScreen(/* isFromDeeplink: true */),
  //     );
  //   } else if (uriLink.pathSegments[0].contains('product_detail')) {
  //     if (uriLink.queryParameters.containsKey('id')) {
  //       push(
  //         context,
  //         ProductDetailsScreen(
  //           productId: int.parse(uriLink.queryParameters.values.first),
  //         ),
  //       );
  //     }
  //   } else if (uriLink.pathSegments[0].contains('company_detail')) {
  //     if (uriLink.queryParameters.containsKey('id')) {
  //       push(
  //         context,
  //         CompanyDetailsScreen(
  //           companyId: int.parse(uriLink.queryParameters.values.first),
  //         ),
  //       );
  //     }
  //   } else {
  //     push(context, const PageNotFound());
  //   }
  // }

  Future<void> _init() async {
    if (!mounted) {
      return;
    }
    await _getPrefs();
    if (!mounted) {
      return;
    }

    context.read<LoginState>().checkLoginStatus();

    if (!mounted) {
      return;
    }

    if (context.read<LoginState>().isLoggedIn ?? false) {
      final isOnline = await InternerConnectivity().check();

      if (!isOnline) {
        if (!mounted) return;
        context.replace('/offline');
        return;
      }
    }

    if (!mounted) return;
    if (context.read<LoginState>().isLoggedIn ?? false) {
      final profileCreated =
          await context.read<HomeScreenProvider>().profileCreated();

      if (!mounted) return;
      bool profileIncomplete = context.read<MyProvider>().profileIncomplete;

      if (!mounted) return;
      if (context.read<HomeScreenProvider>().profileIncomplete()) {
        profileIncomplete = true;
      }

      if (profileIncomplete) {
        await push(
          context,
          const UserProfileScreen(
            forceEdit: true,
            userProfileType: UserProfileType.edit,
          ),
        );
      }

      if (!profileCreated) {
        if (!mounted) {
          return;
        }
        await replace(
          context,
          const UserProfileScreen(userProfileType: UserProfileType.create),
        );
      } else {
        if (!mounted) {
          return;
        }

        await KisanEvent.configure(
          bearer: 'Bearer ${loginInfo.token!}',
          clientId: clientId,
          clientSecrete: clientSecret,
          lang: context.read<LanguageProvider>().selectedLanguageKey,
          source: source,
          razorPayKey: razorpayID,
        );

        if (!mounted) return;

        /// Condition to check & update language in user profile, iff different
        if (kProfile.language != null &&
            !kProfile.language!.contains(
                context.read<LanguageProvider>().selectedLanguage.name)) {
          await context.read<HomeScreenProvider>().updateProfile(
                firstName: kProfile.firstName,
                lastName: kProfile.lastName,
                state: kProfile.state,
                city: kProfile.city,
                optInWhatsapp: kProfile.whatsAppOpted!,
                email: kProfile.email,
                emailSource: kProfile.emailSource,
                imageUrl: kProfile.image,
              );
        }

        log('Token : ${loginInfo.token!}');

        if (!mounted) return;
        context
            .read<PushNotificationService>()
            .performNotificationActions(context);

        await _loadHomeSceenItems();
        await _loadAds();
        if (!mounted) {
          return;
        }

        context.read<NotificatonsProvider>().getNotifications(1);
      }
    }

    setState(() {
      isLoading = false;
    });
  }

  Future _loadHomeSceenItems() async {
    if (!await InternerConnectivity().check()) {
      if (!mounted) return;
      context.replace('/offline');
      return;
    }
    if (!mounted) return;
    await context.read<HomeScreenProvider>().loadAllHomeScreen(
        context.read<LanguageProvider>().selectedLanguageKey);
  }

  Future _loadAds() async {
    /// Event Slider
    await context.read<AdsProvider>().getTopAdds();

    if (!mounted) return;

    /// Advertisements
    await context.read<AdsProvider>().getMiddleAds();
  }

  Future<void> _getPrefs() async {
    await PrefsUtil.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.initialise(context);

    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        key: _scaffoldKey,
        endDrawer: KisanAppDrawer(
          onItemTap: widget.onNavigateToTab,
          onDrawerStateChanged: widget.onDrawerStateChanged,
        ),
        backgroundColor: white,
        // onEndDrawerChanged: context.read<BottomTabsController>().drawerChanged,
        onEndDrawerChanged: (isOpen) {
          widget.onDrawerStateChanged(isOpen);
        },
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: AppBar(
            backgroundColor: white,
            toolbarHeight: 70,
            centerTitle: false,
            automaticallyImplyLeading: false,
            actions: !searchActivated
                ? [
                    IconButton(
                      icon: const Icon(
                        Icons.search,
                        color: black,
                      ),
                      onPressed: !isLoading
                          ? () {
                              requestAutocompletefocus();
                              setState(() {
                                searchActivated = true;
                              });
                            }
                          : null,
                    ),
                    IconButton(
                      icon: Stack(
                        children: [
                          const Icon(
                            Icons.notifications,
                            color: black,
                          ),
                          Positioned(
                            // draw a red marble
                            top: 0.0,
                            right: 0.0,
                            child: Consumer<NotificatonsProvider>(
                              builder: (context, provider, _) {
                                if (provider.allNotifications.isNotEmpty) {
                                  return Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: red,
                                      shape: BoxShape.circle,
                                    ),
                                  );
                                } else {
                                  return const SizedBox();
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      onPressed: !isLoading
                          ? () {
                              push(
                                context,
                                const NotificationsScreen(),
                              );
                            }
                          : null,
                    ),
                    IconButton(
                      onPressed: !isLoading
                          ? () {
                              _scaffoldKey.currentState!.openEndDrawer();

                              widget.onDrawerStateChanged(true);
                            }
                          : null,
                      icon: SvgPicture.asset(
                        'assets/icons/menu.svg',
                        height: 15,
                      ),
                      // tooltip: MaterialLocalizations.of(context)
                      //     .openAppDrawerTooltip,
                    ),
                    const SizedBox(width: defaultPadding / 2),
                  ]
                : [const SizedBox()],
            title: !searchActivated
                ? Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: SvgPicture.asset(
                          'assets/icons/logo_green.svg',
                          height: AppBar().preferredSize.height - 20,
                          colorFilter: const ColorFilter.mode(
                            green,
                            BlendMode.srcATop,
                          ),
                        ),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      Expanded(
                        child: RawAutocomplete(
                          // optionsMaxHeight: 300,
                          fieldViewBuilder: (
                            BuildContext context,
                            TextEditingController textEditingController,
                            FocusNode focusNode,
                            VoidCallback onFieldSubmitted,
                          ) {
                            autocompleteFocus = focusNode;
                            return TextFormField(
                              controller: textEditingController,
                              focusNode: autocompleteFocus,
                              decoration: InputDecoration(
                                  hintText: 'search_bar_hint'.tr()),
                              onFieldSubmitted: (String value) {
                                onFieldSubmitted();
                              },
                            );
                          },
                          optionsViewBuilder: (
                            BuildContext context,
                            AutocompleteOnSelected<String> onSelected,
                            Iterable<String> options,
                          ) {
                            return Align(
                              alignment: Alignment.topLeft,
                              child: Material(
                                elevation: 4.0,
                                child: SizedBox(
                                  child: ListView.builder(
                                    padding: const EdgeInsets.all(8.0),
                                    itemCount: options.length,
                                    shrinkWrap: true,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      final String option =
                                          options.elementAt(index);
                                      return GestureDetector(
                                        onTap: () {
                                          onSelected(option);
                                        },
                                        child: ListTile(title: Text(option)),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            );
                          },

                          optionsBuilder: (textEditingValue) {
                            if (textEditingValue.text.isNotEmpty) {
                              return [
                                textEditingValue.text,
                                ...SearchSuggestions.getSuggestons()
                              ];
                            } else {
                              return SearchSuggestions.getSuggestons();
                            }
                          },
                          onSelected: (String val) {
                            setState(() {
                              searchActivated = false;
                            });
                            if (val.isNotEmpty) {
                              SearchSuggestions.addSuggestion(val);
                              push(
                                context,
                                ProductsCompaniesScreen(
                                  categoryId: null,
                                  categoryName: null,
                                  searchString: val,
                                ),
                              );
                            }
                          },
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.close,
                          color: black,
                        ),
                        onPressed: () {
                          setState(() {
                            searchActivated = false;
                          });
                        },
                      ),
                    ],
                  ),
          ),
        ),
        body: !isLoading
            ? Consumer<MasterControlModel>(
                builder: (context, masterControlModel, _) {
                  return SmartRefresher(
                    controller: _refreshController,
                    onRefresh: _refresh,
                    child: Padding(
                      padding: const EdgeInsets.only(
                          bottom: kBottomNavigationBarHeight +
                              defaultPadding * 1.5),
                      child: SingleChildScrollView(
                        child: Center(
                          child: Column(
                            children: [
                              // masterControlModel.showTicketTileOnHomeScreen ==
                              //         true
                              //     ? _EventTicketTiles()
                              //     : const SizedBox(),
                              if (context.read<AdsProvider>().ads.isNotEmpty)
                                const EventsSlider(),

                              const ProductHubWidget(),

                              context
                                      .read<HomeScreenProvider>()
                                      .featuredBrands
                                      .isNotEmpty
                                  ? const FeaturedBrandsSlider()
                                  : const SizedBox(height: 1),
                              AdWidget(
                                record:
                                    context.read<AdsProvider>().addSequence.top,
                              ),
                              context
                                      .read<HomeScreenProvider>()
                                      .newlyAddedProducts
                                      .isNotEmpty
                                  ? const NewlyAddedProductsSlider()
                                  : const SizedBox(height: 1),
                              const SizedBox(height: defaultPadding),
                              AdWidget(
                                  record: context
                                      .read<AdsProvider>()
                                      .addSequence
                                      .middle),
                              // const NewlyAddedBrandsSlider(),
                              AdWidget(
                                  record: context
                                      .read<AdsProvider>()
                                      .addSequence
                                      .bottom),
                              const Gap(defaultPadding),

                              // UpcomingWebinarsSlider(),
                              context
                                      .read<HomeScreenProvider>()
                                      .upcomingWebinars
                                      .isNotEmpty
                                  ? UpcomingWebinarsSlider(context
                                      .read<HomeScreenProvider>()
                                      .upcomingWebinars)
                                  : const SizedBox.shrink(),

                              // FeaturedWebinarsSlider(),
                              context
                                      .read<HomeScreenProvider>()
                                      .featuredWebinars
                                      .isNotEmpty
                                  ? FeaturedWebinarsSlider(context
                                      .read<HomeScreenProvider>()
                                      .featuredWebinars)
                                  : const SizedBox.shrink(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              )
            : const _HomeScreenShimmer(),
      ),
    );
  }

  Future<void> _refresh() async {
    setState(() {
      isLoading = true;
    });
    await _loadHomeSceenItems();
    await _loadAds();
    await RemoteCofigService.fetch();
    setState(() {
      isLoading = false;
    });

    _refreshController.refreshCompleted();
  }

  @override
  void dispose() {
    super.dispose();

    controllerData.close();
    controllerInitSession.close();
    streamSubscription?.cancel();
  }
}

class UpcomingWebinarsSlider extends StatefulWidget {
  const UpcomingWebinarsSlider(this.upcomingWebinars, {super.key});

  final List<Webinar> upcomingWebinars;

  @override
  State<UpcomingWebinarsSlider> createState() => _UpcomingWebinarsSliderState();
}

class _UpcomingWebinarsSliderState extends State<UpcomingWebinarsSlider> {
  int current = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          onTap: () =>
              context.read<BottomTabsController>().changePage(KTab.webinar),
          selected: true,
          selectedTileColor: faintGreen,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: defaultPadding),
          title: SubtitleText(translate('upcoming_webinars')),
          trailing: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedOpacity(
                opacity: current == widget.upcomingWebinars.length - 1 &&
                        context
                                .watch<HomeScreenProvider>()
                                .upcomingWebinarCount >
                            10
                    ? 1
                    : 0,
                duration: const Duration(milliseconds: 500),
                /* opacity: , */
                child: Text(
                  translate('view_all'),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded),
            ],
          ),
        ),
        Container(
          color: faintGreen,
          padding: const EdgeInsets.only(
            left: defaultPadding - 5,
            bottom: defaultPadding,
          ),
          child: CarouselSlider.builder(
            itemCount: widget.upcomingWebinars.length,
            itemBuilder: (context, index, realIndex) {
              final webinar = widget.upcomingWebinars[index];
              return Card(
                clipBehavior: Clip.hardEdge,
                elevation: 2.5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(defaultBorderRadius),
                ),
                child: InkWell(
                  onTap: () async {
                    push(
                      context,
                      WebinarDetail(
                        webinarId: webinar.id!,
                        webinarData: webinar,
                      ),
                    );
                  },
                  child: WebinarTile(
                    webinarImage: webinar.imagePathMedium,
                    showLiveTag: webinar.isLiveWebinar,
                    webinarOrgImage: webinar.imageBigthumbUrl,
                    webinarOrgName: webinar.organisationName,
                    webinarDate: webinar.getDate,
                    webinarMonth: webinar.getMonth,
                    webinarTitle: webinar.title,
                    webinarDayTime: webinar.getDayAndTime,
                    webinarLanguage: webinar.language,
                  ),
                ),
              );
            },
            options: CarouselOptions(
              height: 283,
              viewportFraction: 0.95,
              padEnds: false,
              onPageChanged: (index, reason) {
                setState(() {
                  current = index;
                });
              },
            ),
          ),
        ),
      ],
    );
  }
}

class FeaturedWebinarsSlider extends StatefulWidget {
  const FeaturedWebinarsSlider(this.featuredWebinars, {super.key});

  final List<Webinar> featuredWebinars;

  @override
  State<FeaturedWebinarsSlider> createState() => _FeaturedWebinarsSliderState();
}

class _FeaturedWebinarsSliderState extends State<FeaturedWebinarsSlider> {
  int current = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          onTap: () =>
              context.read<BottomTabsController>().changePage(KTab.webinar),
          selected: true,
          selectedTileColor: faintGreen,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: defaultPadding),
          title: SubtitleText(translate('featured_webinars')),
          trailing: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedOpacity(
                opacity: current == widget.featuredWebinars.length - 1 &&
                        context
                                .watch<HomeScreenProvider>()
                                .featuredWebinarCount >
                            10
                    ? 1
                    : 0,
                duration: const Duration(milliseconds: 500),
                /* opacity: , */
                child: Text(
                  translate('view_all'),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded),
            ],
          ),
        ),
        Container(
          color: faintGreen,
          padding: const EdgeInsets.only(
            left: defaultPadding - 5,
            bottom: defaultPadding,
          ),
          child: CarouselSlider.builder(
            itemCount: widget.featuredWebinars.length,
            itemBuilder: (context, index, realIndex) {
              final webinar = widget.featuredWebinars[index];
              return Card(
                clipBehavior: Clip.hardEdge,
                elevation: 2.5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(defaultBorderRadius),
                ),
                child: InkWell(
                  onTap: () async {
                    push(
                      context,
                      WebinarDetail(
                        webinarId: webinar.id!,
                        webinarData: webinar,
                      ),
                    );
                  },
                  child: FeaturedWebinarTile(webinar: webinar),
                ),
              );
            },
            options: CarouselOptions(
              aspectRatio: 700 / (350 - defaultPadding),
              viewportFraction: 0.95,
              padEnds: false,
              onPageChanged: (index, reason) {
                setState(() {
                  current = index;
                });
              },
            ),
          ),
        ),
      ],
    );
  }
}

class FeaturedWebinarTile extends StatelessWidget {
  const FeaturedWebinarTile({super.key, required this.webinar});

  final Webinar webinar;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.network(
          webinar.imagePathMedium!,
          width: SizeConfig.width,
          height: SizeConfig.height,
          fit: BoxFit.fill,
          frameBuilder: (
            BuildContext context,
            Widget child,
            int? frame,
            bool wasSynchronouslyLoaded,
          ) {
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
              fit: BoxFit.fill,
            );
          },
        ),
        Positioned(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  white.withValues(alpha: 0),
                  black.withValues(alpha: 0.7),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.3, 0.95],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: defaultPadding,
          left: defaultPadding / 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CompanyName(
                webinarOrgImage: webinar.imageBigthumbUrl,
                webinarOrgName: webinar.organisationName,
              ),
              const Gap(defaultPadding / 2),
              Text(
                webinar.title /*  ?? '-' */,
                style: const TextStyle(
                  color: white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Shimmer.fromColors(
                period: const Duration(seconds: 3),
                baseColor: green,
                highlightColor: white.withValues(alpha: 0.8),
                child: Container(
                  height: 40,
                  padding: const EdgeInsets.all(defaultPadding),
                  decoration: const BoxDecoration(
                    color: green,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(defaultBorderRadius),
                      bottomRight: Radius.circular(defaultBorderRadius),
                    ),
                  ),
                  child: Text(
                    '${webinar.getDate} ${webinar.getMonth}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: colorAccordingToBg(green),
                    ),
                  ),
                ),
              ),
              Text(
                '${webinar.getDate} ${webinar.getMonth}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: colorAccordingToBg(green),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// class _EventTicketTiles extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Visibility(
//       visible: context.watch<HomeScreenProvider>().noOfUnassignedTickets > 0 ||
//           context.watch<HomeScreenProvider>().noOfPendingInvitation > 0,
//       child: Container(
//         margin: const EdgeInsets.only(
//           left: defaultPadding,
//           right: defaultPadding,
//           top: defaultPadding,
//           bottom: defaultPadding / 2,
//         ),
//         decoration: BoxDecoration(
//           color: lightGreen,
//           borderRadius: BorderRadius.circular(defaultBorderRadius / 3),
//           border: Border.all(color: lightGreen, width: 3),
//         ),
//         child: Column(
//           children: [
//             Visibility(
//               visible:
//                   context.watch<HomeScreenProvider>().noOfUnassignedTickets > 0,
//               child: EventFancyTile(
//                 onTap: () async {
//                   logger.i('unassignede');
//                   await push(context, const me.MyTicketsScreen());
//                 },
//                 leadingIconWidget: Container(
//                   width: 45,
//                   height: 45,
//                   decoration: const BoxDecoration(
//                     color: white,
//                     shape: BoxShape.circle,
//                   ),
//                   child: SvgPicture.asset(
//                     'assets/icons/Bulk-Ticket-2.svg',
//                     fit: BoxFit.scaleDown,
//                     //color: green,
//                   ),
//                 ),
//                 tktCntText:
//                     '${context.watch<HomeScreenProvider>().noOfUnassignedTickets} unassigned tickets',
//                 eventCntText:
//                     'for ${context.watch<HomeScreenProvider>().noOfEventsWithUnassignedTickets} events',
//                 trailingWidgetText: 'Assign Now',
//               ),
//             ),
//             const Gap(3),
//             Visibility(
//               visible:
//                   context.watch<HomeScreenProvider>().noOfPendingInvitation > 0,
//               child: EventFancyTile(
//                 onTap: () {
//                   logger.i('invite');
//                   push(context, const PendingInviteList());
//                 },
//                 leadingIconWidget: Container(
//                   width: 45,
//                   height: 45,
//                   decoration: const BoxDecoration(
//                     color: white,
//                     shape: BoxShape.circle,
//                   ),
//                   child: SvgPicture.asset(
//                     'assets/icons/Bulk-Message.svg',
//                     fit: BoxFit.scaleDown,
//                     //color: green,
//                   ),
//                 ),
//                 tktCntText:
//                     '${context.watch<HomeScreenProvider>().noOfPendingInvitation} invitations pending',
//                 eventCntText:
//                     'for ${context.watch<HomeScreenProvider>().noOfEventsWithPendingInvitations} events',
//                 trailingWidgetText: translate('open'),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class _HomeScreenShimmer extends StatelessWidget {
  const _HomeScreenShimmer();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ShimmerContainer(
              height: 200,
              width: double.infinity,
            ),
            const SizedBox(height: defaultPadding),
            const ShimmerContainer(
              height: 20,
              width: 100,
            ),
            const SizedBox(height: defaultPadding),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.filled(
                  3,
                  const Row(
                    children: [
                      ShimmerContainer(
                        height: 100,
                        width: 100,
                      ),
                      SizedBox(width: defaultPadding),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: defaultPadding),
            const ShimmerContainer(
              height: 20,
              width: 150,
            ),
            const SizedBox(height: defaultPadding),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.filled(
                  3,
                  const Row(
                    children: [
                      ShimmerContainer(
                        height: 120,
                        width: 120,
                      ),
                      SizedBox(width: defaultPadding),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NewlyAddedProductsSlider extends StatelessWidget {
  const NewlyAddedProductsSlider({super.key});
  double mainExtent(double width) {
    double withoutPadding = width - (defaultPadding * 3);
    double imgSize = withoutPadding / 2;

    const bottomSection = 72;

    return imgSize + bottomSection;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: defaultPadding,
            vertical: defaultPadding / 2,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SubtitleText(translate('newly_added_products')),
              InkWell(
                onTap: () {
                  push(
                    context,
                    const ProductsScreen(type: ProductsType.newlyAdded),
                  );
                },
                child: const Icon(Icons.arrow_forward_ios_rounded),
              ),
            ],
          ),
        ),
        SizedBox(
          height: mainExtent(MediaQuery.of(context).size.width),
          child: ListView.separated(
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
            itemBuilder: (_, index) {
              final product =
                  context.read<HomeScreenProvider>().newlyAddedProducts[index];

              return ProductTile(
                productName: product.titleEnglish!,
                companyName: product.brandname!,
                image: product.bigthumbUrl,
                tileWidth: (MediaQuery.of(context).size.width / 2) -
                    (defaultPadding * 2),
                onTap: () {
                  push(
                    context,
                    ProductDetailsScreen(productId: product.id!),
                  );
                },
              );
            },
            separatorBuilder: (_, _) {
              return const SizedBox(width: defaultPadding);
            },
            itemCount:
                context.read<HomeScreenProvider>().newlyAddedProducts.length,
            scrollDirection: Axis.horizontal,
          ),
        ),
      ],
    );
  }
}

class FeaturedProductsSlider extends StatelessWidget {
  FeaturedProductsSlider({super.key});

  final _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
        top: defaultPadding,
        bottom: defaultPadding / 2,
      ),
      color: faintGreen,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SubtitleText(translate('featured_products')),
                IconButton(
                  onPressed: () {
                    push(
                      context,
                      const ProductsScreen(type: ProductsType.featured),
                    );
                  },
                  icon: const Icon(Icons.arrow_forward_ios),
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            physics: const ClampingScrollPhysics(),
            child: Row(
              children: [
                ...context.read<HomeScreenProvider>().featuredProducts.map(
                      (e) => ProductTile(
                        productName: e.titleEnglish!,
                        companyName: e.brandname!,
                        image: e.bigthumbUrl ?? '',
                        tileWidth: (MediaQuery.of(context).size.width / 2) -
                            defaultPadding,
                        onTap: () {
                          push(
                            context,
                            ProductDetailsScreen(productId: e.id!),
                          );
                        },
                      ),
                    ),
                TextButton(
                  child: Text(translate('view_all')),
                  onPressed: () {
                    push(
                      context,
                      const ProductsScreen(type: ProductsType.featured),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FeaturedBrandsSlider extends StatelessWidget {
  const FeaturedBrandsSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: defaultPadding),
      color: faintGreen,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: defaultPadding,
              vertical: defaultPadding / 2,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Featured Brands
                SubtitleText(translate('featured_brands')),
                InkWell(
                  onTap: () {
                    push(context, const CompaniesScreen(featured: true));
                  },
                  child: const Icon(Icons.arrow_forward_ios_rounded),
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                const SizedBox(width: defaultPadding),
                ...context.read<HomeScreenProvider>().featuredBrands.map(
                      (e) => InkWell(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(
                                right: defaultPadding / 2,
                              ),
                              decoration: BoxDecoration(
                                color: white,
                                borderRadius:
                                    BorderRadius.circular(defaultBorderRadius),
                                boxShadow: const [
                                  BoxShadow(
                                    blurRadius: 1,
                                    color: Colors.black26,
                                  ),
                                ],
                              ),
                              child: Container(
                                height: 100,
                                width: 100,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                      defaultBorderRadius),
                                  image: DecorationImage(
                                    image: NetworkImage(e.imageBigthumbUrl),
                                    fit: BoxFit.fitWidth,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: defaultPadding / 4),
                            Text(
                              e.brandname,
                              style: const TextStyle(fontSize: 10),
                            ),
                          ],
                        ),
                        onTap: () {
                          push(
                            context,
                            CompanyDetailsScreen(companyId: e.userId),
                          );
                        },
                      ),
                    ),
                TextButton(
                  onPressed: () {
                    push(
                      context,
                      const CompaniesScreen(featured: true),
                    );
                  },
                  child: Text(translate('view_all')),
                ),
                const SizedBox(width: defaultPadding),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NewlyAddedBrandsSlider extends StatelessWidget {
  const NewlyAddedBrandsSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
        bottom: defaultPadding,
        top: defaultPadding / 2,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Featured Brands
                SubtitleText(translate('newly_added_brands')),
                IconButton(
                  onPressed: () {
                    push(
                      context,
                      const CompaniesScreen(newlyAdded: true),
                    );
                  },
                  icon: const Icon(Icons.arrow_forward_ios),
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ...context.read<HomeScreenProvider>().newlyAddedCompanies.map(
                      (e) => InkWell(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Card(
                              surfaceTintColor: white,
                              color: white,
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                    horizontal: defaultPadding / 2),
                                height: 100,
                                width: 100,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: NetworkImage(e.imageBigthumbUrl),
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: defaultPadding),
                            Text(
                              e.brandname,
                              style: const TextStyle(fontSize: 10),
                            ),
                          ],
                        ),
                        onTap: () {
                          push(
                            context,
                            CompanyDetailsScreen(companyId: e.userId),
                          );
                        },
                      ),
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EventsSlider extends StatefulWidget {
  const EventsSlider({super.key});

  @override
  State<EventsSlider> createState() => _EventsSliderState();
}

class _EventsSliderState extends State<EventsSlider> {
  final CarouselSliderController controller = CarouselSliderController();

  int current = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Gap(defaultPadding / 2),
        Consumer<MasterControlModel>(
          builder: (context, masterControlModel, _) {
            return CarouselSlider(
              carouselController: controller,
              items: context.read<AdsProvider>().ads.map((e) {
                precacheImage(
                  NetworkImage(e.bigthumbUrl!),
                  context,
                );

                return InkWell(
                  onTap: () async {
                    await sliderNAdsNavHelper(
                      e,
                      context,
                      masterControlModel.autoLoginMyTicketLink,
                    );
                  },
                  child: Card(
                    clipBehavior: Clip.hardEdge,
                    elevation: 2.5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(defaultBorderRadius),
                    ),
                    child: Image.network(
                      e.bigthumbUrl!,
                      fit: BoxFit.fill,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;

                        return const CentralProgressIndicator();
                      },
                    ),
                  ),
                );
              }).toList(),
              options: CarouselOptions(
                // height: MediaQuery.of(context).size.width / 2,
                aspectRatio: 700 / (350 - defaultPadding),
                // enlargeCenterPage: true,
                viewportFraction: 1,
                autoPlay:
                    context.read<AdsProvider>().ads.length > 1 ? true : false,
                autoPlayInterval: Duration(
                    seconds: masterControlModel.adSliderAutoPlayInterval ?? 4),
                onPageChanged: (index, _) {
                  setState(() {
                    current = index;
                  });
                },
              ),
            );
          },
        ),
        Visibility(
          visible: context.read<AdsProvider>().ads.length > 1,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: context.read<AdsProvider>().ads.asMap().entries.map(
              (entry) {
                return Container(
                  width: 5.0,
                  height: 5.0,
                  margin: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 4.0,
                  ),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: current == entry.key
                        ? green.withValues(alpha: 0.9)
                        : green.withValues(alpha: 0.4),
                  ),
                );
              },
            ).toList(),
          ),
        ),
      ],
    );
  }
}

class ProductHubWidget extends StatelessWidget {
  const ProductHubWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        push(context, const CategoriesScreen());
      },
      child: Container(
        margin: EdgeInsets.only(
          bottom: defaultPadding,
          left: defaultPadding,
          right: defaultPadding,
          top: context.read<AdsProvider>().ads.length > 1
              ? defaultPadding / 2
              : defaultPadding,
        ),
        padding: const EdgeInsets.symmetric(
          vertical: defaultPadding,
          horizontal: defaultPadding,
        ),
        decoration: BoxDecoration(
          color: Colors.orange,
          borderRadius: BorderRadius.circular(defaultPadding),
          gradient: const LinearGradient(
            colors: [Colors.orange, Colors.deepOrange],
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.category,
              color: white,
            ),
            const Gap(defaultPadding),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'product_hub'.tr(),
                    style: const TextStyle(
                      color: white,
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
                  ),
                  Text(
                    'explore_now'.tr(),
                    style: const TextStyle(
                      color: white,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: white,
            ),
          ],
        ),
      ),
    );
  }
}
