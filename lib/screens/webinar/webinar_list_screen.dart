import 'dart:async';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:kisan_lite/constants.dart';
// import 'package:kisan_lite/environments/deeplink_env.dart';
import 'package:kisan_lite/firebase/master_control_model.dart';
import 'package:kisan_lite/helpers/color_helpers.dart';
import 'package:kisan_lite/helpers/device_size/size_config.dart';

import 'package:kisan_lite/localisation/languages.dart';
import 'package:kisan_lite/screens/webinar/webinar_filter_screen.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../../helpers/navigation_helpers.dart';

import '../../model/webinar.dart';
import '../../providers/webinar_provider.dart';
import 'webinar_detail.dart';

class WebinarListScreen extends StatefulWidget {
  const WebinarListScreen({
    super.key,
    bool useRouter = false,
  });

  @override
  State<WebinarListScreen> createState() => _WebinarListScreenState();
}

class _WebinarListScreenState extends State<WebinarListScreen> {
  bool isMyWebinarView = false;

  bool isSearchActive = false;

  bool isFilterApplied = false;

  Map<String, dynamic> filtersObj = {};

  TextEditingController searchController = TextEditingController();

  FocusNode searchFocus = FocusNode();

  bool isLoading = true;

  @override
  void initState() {
    _init();
    super.initState();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> _init() async {
    imageCache.clear();
    imageCache.clearLiveImages();
    !isFilterApplied
        ? context.read<WebinarProvider>().initWebinarsPagingController()
        : context.read<WebinarProvider>().initWebinarsPagingController(
              minScheduledDate: filtersObj['min_scheduled_date'],
              maxScheduledDate: filtersObj['max_scheduled_date'],
              language: filtersObj['language'],
              category: filtersObj['category'],
              filterapplied: isFilterApplied,
            );

    !isFilterApplied
        ? await context.read<WebinarProvider>().getWebinar()
        : await context.read<WebinarProvider>().getWebinar(
              minScheduledDate: filtersObj['min_scheduled_date'],
              maxScheduledDate: filtersObj['max_scheduled_date'],
              language: filtersObj['language'],
              category: filtersObj['category'],
              filterapplied: isFilterApplied,
            );

    if (!mounted) return;
    await context.read<WebinarProvider>().featuredMyWebinarList();

    // Branch.io Deeplinking for My Webinars list
    // if (DeeplinkEnv.deeplink) {
    //   final Map<dynamic, dynamic> lp =
    //       await FlutterBranchSdk.getLatestReferringParams();

    //   if (lp['\$deeplink_path'] == 'mywebinars') {
    //     isMyWebinarView = true;
    //     DeeplinkEnv.deeplink = false;
    //   }
    // }

    if (isMyWebinarView) {
      if (!mounted) return;
      await context.read<WebinarProvider>().myWebinar();
    }

    setState(() {
      isLoading = false;
    });
  }

  void _initSearch() {
    context.read<WebinarProvider>().initWebinarsSearchPagingController();
    context.read<WebinarProvider>().resetSearchCounters();
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: !isSearchActive
          ? AppBar(
              automaticallyImplyLeading: false,
              titleSpacing: defaultPadding,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    !isMyWebinarView
                        ? translate('webinars')
                        : translate('my_webinars'),
                  ),
                  Consumer<WebinarProvider>(
                    builder:
                        (BuildContext context, WebinarProvider provider, _) {
                      return Text(
                        !isLoading
                            ? !isFilterApplied
                                ? !isMyWebinarView
                                    ? provider.noOfWebinars > 1
                                        ? '${provider.noOfWebinars} Sessions'
                                        : '${provider.noOfWebinars} Session'
                                    : provider.noOfMyWebinars > 1
                                        ? '${provider.noOfMyWebinars} Sessions'
                                        : '${provider.noOfMyWebinars} Session'
                                : provider.noOfFilteredWebinars > 1
                                    ? '${provider.noOfFilteredWebinars} Sessions'
                                    : '${provider.noOfFilteredWebinars} Session'
                            : '0 Session',
                        style: const TextStyle(
                          color: grey,
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      );
                    },
                  ),
                ],
              ),
              actions: [
                Stack(
                  children: [
                    IconButton(
                      onPressed: () async {
                        if (!isLoading) {
                          setState(() {
                            if (isMyWebinarView) {
                              isMyWebinarView = false;
                            }
                          });
                          filtersObj =
                              await push(context, const WebinarFilterScreen());

                          if (filtersObj.isNotEmpty) {
                            setState(() {
                              isFilterApplied = filtersObj['is_filter_applied'];
                            });

                            setState(() {
                              isLoading = true;
                            });
                            _init();
                          }
                        } else {
                          null;
                        }
                      },
                      tooltip: translate('filters'),
                      icon: Icon(
                        Icons.filter_alt_outlined,
                        color: !isLoading ? grey : grey.withValues(alpha: 0.2),
                      ),
                    ),
                    isFilterApplied
                        ? Positioned(
                            right: 10,
                            top: 10,
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  isFilterApplied = !isFilterApplied;
                                });

                                if (!isFilterApplied) {
                                  setState(() {
                                    isLoading = true;
                                  });
                                  _init();
                                }
                              },
                              child: const FaIcon(
                                FontAwesomeIcons.solidCircleXmark,
                                size: 14,
                                color: green,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                    color: !isMyWebinarView
                        ? Colors.transparent
                        : green.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(defaultBorderRadius),
                  ),
                  child: IconButton(
                    onPressed: () async {
                      if (!isLoading) {
                        setState(() {
                          isMyWebinarView = !isMyWebinarView;
                          if (isFilterApplied) {
                            isFilterApplied = false;
                          }
                        });
                        if (isMyWebinarView) {
                          setState(() {
                            isLoading = true;
                          });
                          _init();
                        }
                      } else {
                        null;
                      }
                    },
                    tooltip: translate('my_webinars'),
                    icon: Icon(
                      Icons.calendar_month_outlined,
                      color: !isLoading
                          ? !isMyWebinarView
                              ? grey
                              : green
                          : grey.withValues(alpha: 0.2),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: defaultPadding / 2),
                  child: IconButton(
                    onPressed: () {
                      if (!isLoading) {
                        setState(() {
                          isSearchActive = !isSearchActive;
                          if (isFilterApplied) {
                            isFilterApplied = false;
                          }
                        });
                        if (isSearchActive) {
                          setState(() {
                            isLoading = true;
                          });
                          _initSearch();
                        }
                      } else {
                        null;
                      }
                    },
                    tooltip: translate('search'),
                    icon: Icon(
                      Icons.search_rounded,
                      color: !isLoading ? grey : grey.withValues(alpha: 0.2),
                    ),
                  ),
                ),
              ],
            )
          : AppBar(
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(defaultPadding * 3),
                child: Container(
                  width: SizeConfig.width,
                  padding: const EdgeInsets.symmetric(
                    horizontal: defaultPadding,
                    vertical: defaultPadding,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.search,
                        size: 30,
                        color: black.withValues(alpha: 0.6),
                      ),
                      const Gap(defaultPadding),
                      Text(
                        isMyWebinarView
                            ? context
                                        .watch<WebinarProvider>()
                                        .noOfSearchMyWebinars >
                                    1
                                ? '${context.watch<WebinarProvider>().noOfSearchMyWebinars} webinars'
                                : '${context.watch<WebinarProvider>().noOfSearchMyWebinars} webinar'
                            : context
                                        .watch<WebinarProvider>()
                                        .noOfSearchWebinars >
                                    1
                                ? '${context.watch<WebinarProvider>().noOfSearchWebinars} webinars'
                                : '${context.watch<WebinarProvider>().noOfSearchWebinars} webinar',
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                              color: black.withValues(alpha: 0.6),
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              leading: IconButton(
                onPressed: () async {
                  searchController.clear();
                  setState(() {
                    isSearchActive = !isSearchActive;
                  });
                },
                icon: const Icon(Icons.arrow_back_ios_rounded),
              ),
              title: TextFormField(
                autofocus: true,
                focusNode: searchFocus,
                controller: searchController,
                textInputAction: TextInputAction.search,
                onChanged: (value) async {
                  if (value.isEmpty) {
                    setState(() {
                      isLoading = true;
                    });
                    _initSearch();
                    return;
                  }
                },
                onEditingComplete: () async {
                  if (searchController.text.isNotEmpty) {
                    await callSearch(searchController.text);
                  }
                },
                onFieldSubmitted: (value) {
                  if (value.isEmpty) {
                    return;
                  }

                  searchFocus.unfocus();
                },
                decoration: InputDecoration(
                  hintText: 'search_bar_hint_for_webinars'.tr(),
                  suffixIcon: IconButton(
                    onPressed: () async {
                      searchController.clear();
                      setState(() {
                        isLoading = true;
                      });

                      _initSearch();
                    },
                    icon: const Icon(Icons.close_rounded),
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
      body: Consumer2<WebinarProvider, MasterControlModel>(
        builder: (BuildContext context, WebinarProvider provider,
            MasterControlModel masterControlModel, _) {
          return CustomScrollView(
            shrinkWrap: true,
            primary: true,
            slivers: [
              SliverToBoxAdapter(
                child: !isMyWebinarView && !isSearchActive && !isFilterApplied
                    ? !isLoading
                        ? provider.featuredWebinarList.isNotEmpty
                            ? FeaturedWebinarSlider(
                                provider, masterControlModel, reload: (value) {
                                if (value) {
                                  setState(() {
                                    isLoading = true;
                                  });
                                  _init();
                                }
                              })
                            : const SizedBox.shrink()
                        : const AspectRatio(
                            aspectRatio: 700 / (350 - defaultPadding),
                            child: Center(child: CentralProgressIndicator()),
                          )
                    : const SizedBox.shrink(),
              ),
              SliverPadding(
                padding: const EdgeInsets.only(
                  left: defaultPadding,
                  right: defaultPadding,
                  top: defaultPadding,
                  bottom: kBottomNavigationBarHeight * 1.5,
                ),
                sliver: !isFilterApplied
                    ? !isMyWebinarView
                        ? PagedSliverList<int, Webinar>.separated(
                            pagingController: !isSearchActive
                                ? provider.webinarPagingController
                                : provider.webinarSearchPagingController,
                            builderDelegate: PagedChildBuilderDelegate<Webinar>(
                              animateTransitions: true,
                              newPageProgressIndicatorBuilder: (context) =>
                                  SizedBox(
                                width: 100,
                                height: 100,
                                child: LoadingAnimationWidget.fourRotatingDots(
                                    color: green, size: 50),
                              ),
                              noItemsFoundIndicatorBuilder: (context) {
                                return const Text('No Webinars found!');
                              },
                              itemBuilder: (context, webinar, index) {
                                final webinarObj = webinar;
                                return Card(
                                  clipBehavior: Clip.hardEdge,
                                  elevation: 4,
                                  shadowColor: grey.withValues(alpha: 0.5),
                                  child: InkWell(
                                    onTap: () async {
                                      await push(
                                        context,
                                        WebinarDetail(
                                          webinarId: webinarObj.id!,
                                          webinarData: webinarObj,
                                        ),
                                      );

                                      setState(() {
                                        isLoading = true;
                                      });
                                      _init();
                                    },
                                    child: WebinarTile(
                                      webinarImage: webinarObj.imagePathMedium,
                                      showLiveTag: webinarObj.isLiveWebinar,
                                      webinarOrgImage:
                                          webinarObj.imageBigthumbUrl,
                                      webinarOrgName:
                                          webinarObj.organisationName,
                                      webinarDate: webinarObj.getDate,
                                      webinarMonth: webinarObj.getMonth,
                                      webinarTitle: webinarObj.title,
                                      webinarDayTime: webinarObj.getDayAndTime,
                                      webinarLanguage: webinarObj.language,
                                    ),
                                  ),
                                );
                              },
                            ),
                            separatorBuilder: (context, index) {
                              return const Gap(defaultPadding / 2);
                            },
                          )
                        : PagedSliverList<int, Webinar>.separated(
                            pagingController: !isSearchActive
                                ? provider.myWebinarPagingController
                                : provider.myWebinarSearchPagingController,
                            builderDelegate: PagedChildBuilderDelegate(
                              animateTransitions: true,
                              newPageProgressIndicatorBuilder: (context) =>
                                  SizedBox(
                                width: 100,
                                height: 100,
                                child: LoadingAnimationWidget.fourRotatingDots(
                                    color: green, size: 50),
                              ),
                              noItemsFoundIndicatorBuilder: (context) {
                                return const Text('No Webinars found!');
                              },
                              itemBuilder: (context, webinar, index) {
                                final webinarObj = webinar;
                                return Card(
                                  clipBehavior: Clip.hardEdge,
                                  elevation: 4,
                                  shadowColor: grey.withValues(alpha: 0.5),
                                  child: InkWell(
                                    onTap: () async {
                                      await push(
                                        context,
                                        WebinarDetail(
                                          webinarId: webinarObj.id!,
                                          webinarData: webinarObj,
                                        ),
                                      );
                                      setState(() {
                                        isLoading = true;
                                      });
                                      _init();
                                    },
                                    child: WebinarTile(
                                      webinarImage: webinarObj.imagePathMedium,
                                      showLiveTag: webinarObj.isLiveWebinar,
                                      webinarOrgImage:
                                          webinarObj.imageBigthumbUrl,
                                      webinarOrgName:
                                          webinarObj.organisationName,
                                      webinarDate: webinarObj.getDate,
                                      webinarMonth: webinarObj.getMonth,
                                      webinarTitle: webinarObj.title,
                                      webinarDayTime: webinarObj.getDayAndTime,
                                      webinarLanguage: webinarObj.language,
                                    ),
                                  ),
                                );
                              },
                            ),
                            separatorBuilder: (context, index) {
                              return const Gap(defaultPadding / 2);
                            },
                          )
                    : PagedSliverList<int, Webinar>.separated(
                        pagingController:
                            provider.filteredWebinarPagingController,
                        builderDelegate: PagedChildBuilderDelegate(
                          animateTransitions: true,
                          newPageProgressIndicatorBuilder: (context) =>
                              SizedBox(
                            width: 100,
                            height: 100,
                            child: LoadingAnimationWidget.fourRotatingDots(
                                color: green, size: 50),
                          ),
                          noItemsFoundIndicatorBuilder: (context) {
                            return const Text('No Webinars found!');
                          },
                          itemBuilder: (context, webinar, index) {
                            final webinarObj = webinar;
                            return Card(
                              clipBehavior: Clip.hardEdge,
                              elevation: 4,
                              shadowColor: grey.withValues(alpha: 0.5),
                              child: InkWell(
                                onTap: () async {
                                  await push(
                                    context,
                                    WebinarDetail(
                                      webinarId: webinarObj.id!,
                                      webinarData: webinarObj,
                                    ),
                                  );

                                  setState(() {
                                    isLoading = true;
                                  });
                                  _init();
                                },
                                child: WebinarTile(
                                  webinarImage: webinarObj.imagePathMedium,
                                  showLiveTag: webinarObj.isLiveWebinar,
                                  webinarOrgImage: webinarObj.imageBigthumbUrl,
                                  webinarOrgName: webinarObj.organisationName,
                                  webinarDate: webinarObj.getDate,
                                  webinarMonth: webinarObj.getMonth,
                                  webinarTitle: webinarObj.title,
                                  webinarDayTime: webinarObj.getDayAndTime,
                                  webinarLanguage: webinarObj.language,
                                ),
                              ),
                            );
                          },
                        ),
                        separatorBuilder: (context, index) {
                          return const Gap(defaultPadding / 2);
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future callSearch(String value) async {
    setState(() {
      isLoading = true;
    });

    _initSearch();

    await context.read<WebinarProvider>().searchWebinars(
          searchString: value,
          isMyWebinar: isMyWebinarView,
        );
  }
}

class FeaturedWebinarSlider extends StatefulWidget {
  const FeaturedWebinarSlider(
    this.provider,
    this.masterControlModel, {
    required this.reload,
    super.key,
  });

  final WebinarProvider provider;

  final MasterControlModel masterControlModel;

  final Function(bool) reload;

  @override
  State<FeaturedWebinarSlider> createState() => _FeaturedWebinarSliderState();
}

class _FeaturedWebinarSliderState extends State<FeaturedWebinarSlider> {
  final CarouselSliderController controller = CarouselSliderController();

  int current = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          carouselController: controller,
          items: widget.provider.featuredWebinarList.map(
            (e) {
              return Card(
                clipBehavior: Clip.hardEdge,
                elevation: 2.5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(defaultBorderRadius),
                ),
                child: InkWell(
                  onTap: () async {
                    await push(
                      context,
                      WebinarDetail(
                        webinarId: e.id!,
                        webinarData: e,
                      ),
                    );

                    widget.reload(true);
                  },
                  child: Stack(
                    children: [
                      Image.network(
                        e.imagePathMedium!,
                        fit: BoxFit.fill,
                        //width: SizeConfig.width,
                        height: SizeConfig.height,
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
                            fit: BoxFit.fill,
                          );
                        },
                      ),
                      Positioned(
                        bottom: defaultPadding,
                        left: defaultPadding / 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CompanyName(
                              webinarOrgImage: e.imageBigthumbUrl,
                              webinarOrgName: e.organisationName,
                            ),
                            const Gap(defaultPadding / 2),
                            Text(
                              e.title,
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
                                    topLeft:
                                        Radius.circular(defaultBorderRadius),
                                    bottomRight:
                                        Radius.circular(defaultBorderRadius),
                                  ),
                                ),
                                child: Text(
                                  '${e.getDate} ${e.getMonth}',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: colorAccordingToBg(green),
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              '${e.getDate} ${e.getMonth}',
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
                  ),
                ),
              );
            },
          ).toList(),
          options: CarouselOptions(
            aspectRatio: 700 / (350 - defaultPadding),
            viewportFraction: 1,
            autoPlay:
                widget.provider.featuredWebinarList.length > 1 ? true : false,
            autoPlayInterval: Duration(
                seconds: widget.masterControlModel.adSliderAutoPlayInterval!),
            onPageChanged: (index, _) {
              setState(() {
                current = index;
              });
            },
          ),
        ),
        Visibility(
          visible: widget.provider.featuredWebinarList.length > 1,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: widget.provider.featuredWebinarList.asMap().entries.map(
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
                    color: green.withValues(
                        alpha: current == entry.key ? 0.9 : 0.4),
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

class WebinarTile extends StatelessWidget {
  const WebinarTile({
    super.key,
    required this.webinarImage,
    required this.webinarDate,
    required this.webinarMonth,
    required this.webinarTitle,
    required this.webinarDayTime,
    required this.webinarLanguage,
    required this.showLiveTag,
    required this.webinarOrgImage,
    required this.webinarOrgName,
  });

  final String? webinarImage,
      webinarOrgImage,
      webinarOrgName,
      webinarDate,
      webinarMonth,
      webinarTitle,
      webinarDayTime,
      webinarLanguage;
  final bool showLiveTag;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            webinarImage != null && webinarImage != ''
                ? Image.network(
                    webinarImage!,
                    fit: BoxFit.fill,
                    width: SizeConfig.width,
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
                        fit: BoxFit.fill,
                      );
                    },
                  )
                : Image.asset(
                    'assets/images/cover_placeholder.png',
                    width: SizeConfig.width,
                    fit: BoxFit.fill,
                  ),
            showLiveTag
                ? const Positioned(
                    top: defaultPadding / 2,
                    left: defaultPadding / 2,
                    child: ShowLiveTag(),
                  )
                : const SizedBox.shrink(),
            Positioned(
              bottom: defaultPadding / 2,
              left: defaultPadding / 2,
              child: CompanyName(
                webinarOrgImage: webinarOrgImage,
                webinarOrgName: webinarOrgName,
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: defaultPadding / 2,
            vertical: defaultPadding / 2,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: faintYellow,
                  borderRadius: BorderRadius.circular(defaultBorderRadius - 5),
                ),
                child: Column(
                  children: [
                    Text(
                      webinarDate ?? '-',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      webinarMonth ?? '-',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(defaultPadding / 2),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: SizeConfig.width / 2.25,
                    child: Text(
                      webinarTitle ?? '-',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                  const Gap(defaultPadding / 2),
                  Text(
                    webinarDayTime ?? '-',
                    style: const TextStyle(
                      color: grey,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                ],
              ),
              const Gap(defaultPadding / 2),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(defaultBorderRadius / 3),
                  image: DecorationImage(
                    image:
                        AssetImage('assets/images/filter/$webinarLanguage.png'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class CompanyName extends StatelessWidget {
  const CompanyName({
    super.key,
    required this.webinarOrgImage,
    required this.webinarOrgName,
  });

  final String? webinarOrgImage;
  final String? webinarOrgName;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(defaultBorderRadius / 3),
            image: DecorationImage(
              image: webinarOrgImage != null && webinarOrgImage != ''
                  ? NetworkImage(webinarOrgImage!)
                  : const AssetImage(
                      'assets/images/defaultprofileorganization.jpg',
                    ) as ImageProvider<Object>,
              fit: BoxFit.fill,
            ),
            boxShadow: [
              BoxShadow(
                color: grey.withValues(alpha: 0.3),
                blurRadius: 2,
                spreadRadius: 1,
              )
            ],
          ),
        ),
        const Gap(defaultPadding / 2),
        Text(
          webinarOrgName ?? '-',
          style: const TextStyle(color: white),
        ),
      ],
    );
  }
}

class ShowLiveTag extends StatefulWidget {
  const ShowLiveTag({
    super.key,
  });

  @override
  State<ShowLiveTag> createState() => _ShowLiveTagState();
}

class _ShowLiveTagState extends State<ShowLiveTag>
    with TickerProviderStateMixin {
  late final AnimationController _animationController = AnimationController(
    duration: const Duration(milliseconds: 1000),
    vsync: this,
  )..repeat(
      reverse: true,
      period: const Duration(milliseconds: 1000),
    );
  late final Animation<double> _animation = CurvedAnimation(
    parent: _animationController,
    curve: Curves.easeIn,
  );

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: defaultPadding / 2,
          vertical: defaultPadding / 4,
        ),
        decoration: BoxDecoration(
          color: red,
          borderRadius: BorderRadius.circular(defaultBorderRadius / 4),
          boxShadow: [
            BoxShadow(
              color: grey.withValues(alpha: 0.6),
              offset: const Offset(0, 3),
              blurRadius: 6,
            ),
          ],
        ),
        child: const Row(
          children: [
            FaIcon(
              FontAwesomeIcons.circleDot,
              color: white,
              size: 12,
            ),
            Gap(defaultPadding / 3),
            Text(
              'LIVE',
              style: TextStyle(
                color: white,
                fontWeight: FontWeight.bold,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
