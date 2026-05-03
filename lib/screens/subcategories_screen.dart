import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
// import 'package:go_router/go_router.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/firebase/master_control_model.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:kisan_lite/model/category_details.dart';
import 'package:kisan_lite/model/top_adds.dart';
import 'package:kisan_lite/providers/categories_provider.dart';
import 'package:kisan_lite/screens/products_and_company_screen.dart';
import 'package:kisan_lite/widgets/app_shimmers.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';

import 'package:provider/provider.dart';

// import '../environments/deeplink_env.dart';
import '../helpers/multi_event/kisan_register/helper/slider_navigation.dart';
import '../helpers/search_suggestion.dart';

class SubcatagoriesScreen extends StatefulWidget {
  const SubcatagoriesScreen({
    super.key,
    required this.pavilionId,
    required this.title,
    // this.isFromDeeplink = false,
  });

  final int pavilionId;

  final String title;

  // final bool isFromDeeplink;

  @override
  State<SubcatagoriesScreen> createState() => _SubcatagoriesScreenState();
}

class _SubcatagoriesScreenState extends State<SubcatagoriesScreen> {
  late CategoryDetails details;
  late List<Records> subCategoryAds = [];
  bool isLoading = true;
  bool searchBarActivated = false;

  Widget _animatedWidget = const _SubCategoryShimmer();

  FocusNode autocompleteFocus = FocusNode();

  void requestAutocompletefocus() {
    Future.delayed(const Duration(milliseconds: 100)).then((value) {
      if (!mounted) return;
      FocusScope.of(context).requestFocus(autocompleteFocus);
    });
  }

  Future<void> _load() async {
    details = await context
        .read<CategoriesProvider>()
        .getCategoryDetails(widget.pavilionId);

    if (!mounted) return;
    subCategoryAds = await context
        .read<CategoriesProvider>()
        .getAdsForCategoryDetails(widget.pavilionId);

    await precacheImages(details.list!.map((e) => e.image!).toList());
    await precacheImages(subCategoryAds.map((e) => e.bigthumbUrl!).toList());

    setState(() {
      isLoading = false;

      _animatedWidget = SingleChildScrollView(
        primary: true,
        child: Column(
          children: [
            if (subCategoryAds.isNotEmpty) SubCategoriesSlider(subCategoryAds),
            Padding(
                padding: const EdgeInsets.all(defaultPadding),
                child: ListView.separated(
                    primary: false,
                    shrinkWrap: true,
                    itemCount: details.list!.length,
                    separatorBuilder: (_, _) {
                      return const SizedBox(height: defaultPadding);
                    },
                    itemBuilder: ((context, index) {
                      final sub = details.list![index];
                      return _SubCategoryTile(sub: sub);
                    }))),
          ],
        ),
      );
    });
  }

  Future<void> precacheImages(List<String> images) async {
    for (final i in images) {
      await precacheImage(NetworkImage(i), context);
    }
  }

  @override
  void initState() {
    // if (widget.isFromDeeplink == true) {
    //   DeeplinkEnv.deeplink = false;
    // }
    super.initState();
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // if (widget.isFromDeeplink) {
        //   popAll(context);
        //   context.go('/home');
        //   return false;
        // }
        return true;
      },
      child: Scaffold(
        backgroundColor: white,
        appBar: AppBar(
          backgroundColor: white,
          centerTitle: false,
          elevation: 0,
          leading: IconButton(
            onPressed: () {
              // if (widget.isFromDeeplink) {
              //   popAll(context);
              //   context.go('/home');
              // } else {
                pop(context);
              // }
            },
            icon: const Icon(
              Icons.arrow_back_ios_rounded,
              color: black,
            ),
          ),
          title: !searchBarActivated
              ? Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: defaultPadding,
                          ),
                          Text(
                            widget.title,
                            style: const TextStyle(color: black),
                          ),
                          if (!isLoading)
                            _AppbarSub(details: details)
                          else
                            const Text(
                              ' ',
                              style: TextStyle(fontSize: 10),
                            ),
                          const SizedBox(
                            height: defaultPadding,
                          )
                        ],
                      ),
                    ),
                    IconButton(
                        onPressed: () {
                          requestAutocompletefocus();
                          setState(() {
                            searchBarActivated = true;
                          });
                        },
                        icon: const Icon(
                          Icons.search,
                          color: black,
                        ))
                  ],
                )
              : Row(
                  children: [
                    Expanded(
                      // child: TextFormField(
                      //   autofocus: true,
                      //   decoration: InputDecoration(fillColor: green),
                      //   onFieldSubmitted: (val) {
                      //     // Search Screen
                      //     print('Search : $val');

                      //     if (val.isNotEmpty) {
                      //       push(
                      //           context,
                      //           ProductsCompaniesScreen(
                      //             categoryId: null,
                      //             categoryName: null,
                      //             searchString: val,
                      //           ));
                      //     }

                      //     // Search String
                      //   },
                      // ),

                      child: RawAutocomplete(
                        fieldViewBuilder: (BuildContext context,
                            TextEditingController textEditingController,
                            FocusNode focusNode,
                            VoidCallback onFieldSubmitted) {
                          autocompleteFocus = focusNode;
                          return TextFormField(
                            controller: textEditingController,
                            focusNode: focusNode,
                            decoration: InputDecoration(
                                hintText: 'search_bar_hint'.tr()),
                            onFieldSubmitted: (String value) {
                              onFieldSubmitted();
                            },
                          );
                        },
                        optionsViewBuilder: (BuildContext context,
                            AutocompleteOnSelected<String> onSelected,
                            Iterable<String> options) {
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
                                      child: ListTile(
                                        title: Text(option),
                                      ),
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
                            searchBarActivated = false;
                          });
                          if (val.isNotEmpty) {
                            SearchSuggestions.addSuggestion(val);
                            push(
                                context,
                                ProductsCompaniesScreen(
                                  categoryId: null,
                                  categoryName: null,
                                  searchString: val,
                                ));
                          }
                        },
                      ),
                    ),
                    IconButton(
                        onPressed: () {
                          setState(() {
                            searchBarActivated = false;
                          });
                        },
                        icon: const Icon(
                          Icons.close,
                          color: black,
                        ))
                  ],
                ),
        ),

        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _animatedWidget,
        ),

        // body: AnimatedCrossFade(
        //   firstChild: const _SubCategoryShimmer(),
        //   secondChild: Padding(
        //     padding: const EdgeInsets.all(defaultPadding),
        //     child: ListView.separated(
        //         itemCount: details.list!.length,
        //         separatorBuilder: (_, __) {
        //           return const SizedBox(height: defaultPadding);
        //         },
        //         itemBuilder: ((context, index) {
        //           final sub = details.list![index];
        //           return _SubCategoryTile(sub: sub);
        //         })),
        //   ),
        //   crossFadeState:
        //       isLoading ? CrossFadeState.showFirst : CrossFadeState.showSecond,
        //   duration: Duration(milliseconds: 300),
        // ));

        // body: !isLoading
        //     ? Padding(
        //         padding: const EdgeInsets.all(defaultPadding),
        //         child: ListView.separated(
        //             itemCount: details.list!.length,
        //             separatorBuilder: (_, __) {
        //               return const SizedBox(height: defaultPadding);
        //             },
        //             itemBuilder: ((context, index) {
        //               final sub = details.list![index];
        //               return _SubCategoryTile(sub: sub);
        //             })),
        //       )
      ),
    ); //     : const _SubCategoryShimmer());
  }
}

class SubCategoriesSlider extends StatefulWidget {
  const SubCategoriesSlider(this.subCategoryAds, {super.key});

  final List<Records> subCategoryAds;

  @override
  State<SubCategoriesSlider> createState() => _SubCategoriesSliderState();
}

class _SubCategoriesSliderState extends State<SubCategoriesSlider> {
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
              items: widget.subCategoryAds.map(
                (e) {
                  return InkWell(
                    onTap: () async {
                      await sliderNAdsNavHelper(
                        e,
                        context,
                      );
                    },
                    child: Card(
                      clipBehavior: Clip.hardEdge,
                      elevation: 2.5,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(defaultBorderRadius),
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
                },
              ).toList(),
              options: CarouselOptions(
                // height: MediaQuery.of(context).size.width / 2,
                aspectRatio: 700 / (350 - defaultPadding),
                // enlargeCenterPage: true,
                viewportFraction: 1,
                autoPlay: widget.subCategoryAds.length > 1 ? true : false,
                autoPlayInterval: Duration(
                    seconds: masterControlModel.adSliderAutoPlayInterval!),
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
          visible: widget.subCategoryAds.length > 1,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: widget.subCategoryAds.asMap().entries.map(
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

class _SubCategoryShimmer extends StatelessWidget {
  const _SubCategoryShimmer();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const Gap(defaultPadding / 2),
          const AspectRatio(
            aspectRatio: 700 / (350 - defaultPadding),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: defaultPadding),
              child: ShimmerContainer(
                height: 0,
                width: double.maxFinite,
                borderRadius: defaultBorderRadius,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: ListView.separated(
                shrinkWrap: true,
                itemCount: 7,
                separatorBuilder: (_, _) {
                  return const SizedBox(height: defaultPadding);
                },
                itemBuilder: ((context, index) {
                  return const ShimmerContainer(
                    height: 60,
                    width: double.maxFinite,
                    borderRadius: defaultBorderRadius,
                  );
                })),
          ),
        ],
      ),
    );
  }
}

class _SubCategoryTile extends StatelessWidget {
  const _SubCategoryTile({
    required this.sub,
  });

  final Subcategory sub;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        push(
            context,
            ProductsCompaniesScreen(
              categoryId: sub.id!,
              categoryName: sub.name,
              searchString: null,
            ));
      },
      child: Container(
        decoration: BoxDecoration(
            color: const Color.fromARGB(255, 229, 252, 230),
            borderRadius: BorderRadius.circular(defaultBorderRadius)),
        child: Row(
          children: [
            const SizedBox(
              width: defaultPadding,
            ),
            Expanded(
                child: Text(
              sub.name!,
              style: const TextStyle(
                color: green,
                fontWeight: FontWeight.w900,
              ),
            )),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Image.network(
                  sub.image!,
                  height: 50,
                ),
              ),
            ),
            const SizedBox(
              width: defaultPadding,
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: green,
            ),
            const SizedBox(
              width: defaultPadding / 2,
            ),
          ],
        ),
      ),
    );
  }
}

class _AppbarSub extends StatelessWidget {
  const _AppbarSub({
    required this.details,
  });

  final CategoryDetails details;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: Text.rich(
        TextSpan(
          style: const TextStyle(
            fontSize: 10,
            color: Colors.grey,
            fontWeight: FontWeight.bold,
          ),
          children: [
            TextSpan(
              text: details.products!.toString(),
            ),
            const TextSpan(
              text: ' ',
            ),
            TextSpan(
              text: details.products! == 1 ? 'Product' : 'Products',
            ),
            const TextSpan(
              text: ' | ',
            ),
            TextSpan(
              text: details.companies!.toString(),
            ),
            const TextSpan(
              text: ' ',
            ),
            TextSpan(
              text: details.companies! == 1 ? 'Company' : 'Companies',
            ),
          ],
        ),
      ),
    );
  }
}
