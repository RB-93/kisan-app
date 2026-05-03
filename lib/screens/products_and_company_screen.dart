import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/firebase/master_control_model.dart';
import 'package:kisan_lite/helpers/device_size/size_config.dart';
import 'package:kisan_lite/helpers/logger.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/helper/slider_navigation.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:kisan_lite/model/shuffled_companies_response.dart';
import 'package:kisan_lite/model/shuffled_products_response.dart';
import 'package:kisan_lite/model/top_adds.dart';
import 'package:kisan_lite/providers/categories_provider.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';

import '../helpers/search_suggestion.dart';
import '../providers/products_provider.dart';
import '../widgets/central_progress_indicator.dart';
import '../widgets/product_tile.dart';
import 'company_details_screen.dart';
import 'product_details_screen.dart';

class ProductsCompaniesScreen extends StatefulWidget {
  const ProductsCompaniesScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
    required this.searchString,
  });

  final int? categoryId;
  final String? categoryName;

  final String? searchString;

  @override
  State<ProductsCompaniesScreen> createState() =>
      _ProductsCompaniesScreenState();
}

class _ProductsCompaniesScreenState extends State<ProductsCompaniesScreen> {
  bool isLoading = true;
  bool searchActivated = false;

  bool loadingProducts = false;
  bool loadingCompanies = false;

  FocusNode autocompleteFocus = FocusNode();

  late List<Records> subCategoryProductCompanyAds = [];

  void requestAutocompletefocus() {
    Future.delayed(const Duration(milliseconds: 100)).then((value) {
      if (!mounted) return;
      FocusScope.of(context).requestFocus(autocompleteFocus);
    });
  }

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    context.read<ProductProvider>().initPagingControllers();
    if (widget.categoryId != null) {
      await context
          .read<ProductProvider>()
          .getProductsAndCompaniesBySubCategory(widget.categoryId!);

      try {
        if (!mounted) return;
        subCategoryProductCompanyAds = await context
            .read<ProductProvider>()
            .getAdsForCategoryDetails(
                context.read<CategoriesProvider>().pavilionId);
      } catch (e) {
        logger.e('Error in getting CategoryAds\n$e');
      }

      if (!mounted) return;
      await precacheImages(context
          .read<ProductProvider>()
          .products
          .map((e) => e.bigthumbUrl!)
          .toList());

      if (!mounted) return;
      await precacheImages(context
          .read<ProductProvider>()
          .companies
          .map((e) => e.imageBigthumbUrl!)
          .toList());

      await precacheImages(
          subCategoryProductCompanyAds.map((e) => e.bigthumbUrl!).toList());
    } else {
      await context
          .read<ProductProvider>()
          .getProductsAndCompaniesBySearch(widget.searchString!);
    }

    setState(() {
      isLoading = false;
    });
  }

  double mainExtent(double width) {
    double withoutPadding = width - (defaultPadding * 3);
    double imgSize = withoutPadding / 2;

    const bottomSection = 72;

    return imgSize + bottomSection;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) =>
          context.read<ProductProvider>().disposeValues(),
      child: Scaffold(
        backgroundColor: white,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
            ),
            onPressed: () {
              context.read<ProductProvider>().disposeValues();
              pop(context);
            },
          ),
          title: !searchActivated
              ? Row(
                  children: [
                    Expanded(
                      child: Text(widget.categoryName != null
                          ? widget.categoryName!
                          : '"${widget.searchString}"'),
                    ),
                    IconButton(
                      onPressed: () {
                        requestAutocompletefocus();
                        setState(() {
                          searchActivated = true;
                        });
                      },
                      icon: const Icon(Icons.search),
                    )
                  ],
                )
              : Row(
                  children: [
                    Expanded(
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
                            searchActivated = false;
                          });
                          if (val.isNotEmpty) {
                            SearchSuggestions.addSuggestion(val);
                            replace(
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
                      onPressed: () {
                        setState(() {
                          searchActivated = false;
                        });
                      },
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
        ),
        body: !isLoading
            ? Consumer<ProductProvider>(builder: (
                context,
                provider,
                _,
              ) {
                return PageView(
                  controller: context.read<ProductProvider>().pageController,
                  onPageChanged: (val) {
                    context.read<ProductProvider>().changePageIndex(
                        val == 0 ? PCPage.products : PCPage.companies);
                  },
                  children: [
                    CustomScrollView(
                      slivers: [
                        SliverToBoxAdapter(
                          child: context
                                  .read<ProductProvider>()
                                  .subCategoryProductsCompanyAdsList
                                  .isNotEmpty
                              ? ProductsCompanyScreenAdSlider(context
                                  .read<ProductProvider>()
                                  .subCategoryProductsCompanyAdsList)
                              : const SizedBox(),
                        ),
                        provider.products.isNotEmpty
                            ? SliverPadding(
                                padding: const EdgeInsets.all(defaultPadding),
                                sliver: PagedSliverGrid<int, Plist>(
                                  showNewPageProgressIndicatorAsGridChild:
                                      false,
                                  showNoMoreItemsIndicatorAsGridChild: false,
                                  showNewPageErrorIndicatorAsGridChild: false,
                                  pagingController:
                                      provider.productsPagingController,
                                  builderDelegate: PagedChildBuilderDelegate(
                                    newPageProgressIndicatorBuilder:
                                        (context) => SizedBox(
                                      width: 100,
                                      height: 100,
                                      child: LoadingAnimationWidget
                                          .fourRotatingDots(
                                        color: green,
                                        size: 50,
                                      ),
                                    ),
                                    itemBuilder: (context, item, index) {
                                      return NewProductTile(
                                        productName: item.titleEnglish ?? '',
                                        companyName: item.brandname ?? '',
                                        image: item.bigthumbUrl ?? '',
                                        onTap: () {
                                          push(
                                            context,
                                            ProductDetailsScreen(
                                                productId: item.id!),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: SizeConfig.isMobile ? 2 : 3,
                                    mainAxisSpacing: defaultPadding,
                                    crossAxisSpacing: defaultPadding,
                                    mainAxisExtent: mainExtent(
                                        MediaQuery.of(context).size.width),
                                  ),
                                ),
                              )
                            : SliverToBoxAdapter(
                                child: Center(
                                  child: Text(translate('no_product_found')),
                                ),
                              ),
                      ],
                    ),
                    CustomScrollView(
                      slivers: [
                        SliverToBoxAdapter(
                          child: context
                                  .read<ProductProvider>()
                                  .subCategoryProductsCompanyAdsList
                                  .isNotEmpty
                              ? ProductsCompanyScreenAdSlider(context
                                  .read<ProductProvider>()
                                  .subCategoryProductsCompanyAdsList)
                              : const SizedBox(),
                        ),
                        provider.companies.isNotEmpty
                            ? SliverPadding(
                                padding: const EdgeInsets.all(defaultPadding),
                                sliver: PagedSliverList<int, Clist>(
                                  pagingController:
                                      provider.companiesPagingController,
                                  builderDelegate:
                                      PagedChildBuilderDelegate<Clist>(
                                    newPageProgressIndicatorBuilder:
                                        (context) => SizedBox(
                                      width: 100,
                                      height: 100,
                                      child: LoadingAnimationWidget
                                          .fourRotatingDots(
                                        color: green,
                                        size: 50,
                                      ),
                                    ),
                                    itemBuilder: (context, e, _) {
                                      return _CompnayTile(company: e);
                                    },
                                  ),
                                ),
                              )
                            : SliverToBoxAdapter(
                                child: Center(
                                  child: Text(translate('no_company_found')),
                                ),
                              ),
                      ],
                    ),
                  ],
                );
              })
            : const CentralProgressIndicator(),
        bottomNavigationBar: !isLoading
            ? ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20.0),
                  topRight: Radius.circular(20.0),
                ),
                child: Container(
                  color: green,
                  height: 80,
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: BottomItem(
                          isActive:
                              context.watch<ProductProvider>().selectedPage ==
                                  0,
                          title: 'products'.tr(),
                          svgPath: 'assets/icons/products.svg',
                          onTap: () {
                            context
                                .read<ProductProvider>()
                                .changePage(PCPage.products);
                          },
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: BottomItem(
                          isActive:
                              context.watch<ProductProvider>().selectedPage ==
                                  1,
                          title: 'companies'.tr(),
                          svgPath: 'assets/icons/companies.svg',
                          onTap: () {
                            context
                                .read<ProductProvider>()
                                .changePage(PCPage.companies);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : null,
      ),
    );
  }

  Future<void> precacheImages(List<String> images) async {
    for (final i in images) {
      await precacheImage(NetworkImage(i), context);
    }
  }
}

class ProductsCompanyScreenAdSlider extends StatefulWidget {
  const ProductsCompanyScreenAdSlider(this.subCategoryProductsCompanyAdsList,
      {super.key});

  final List<Records> subCategoryProductsCompanyAdsList;

  @override
  State<ProductsCompanyScreenAdSlider> createState() =>
      _ProductsCompanyScreenAdSlider();
}

class _ProductsCompanyScreenAdSlider
    extends State<ProductsCompanyScreenAdSlider> {
  final CarouselSliderController controller = CarouselSliderController();

  int current = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: defaultPadding / 2),
      child: Column(
        children: [
          const Gap(defaultPadding / 2),
          Consumer<MasterControlModel>(
            builder: (context, masterControlModel, _) {
              return CarouselSlider(
                carouselController: controller,
                items: widget.subCategoryProductsCompanyAdsList.map(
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
                  aspectRatio: 700 / (350 - defaultPadding),
                  // enlargeCenterPage: true,
                  viewportFraction: 1,
                  autoPlay: widget.subCategoryProductsCompanyAdsList.length > 1
                      ? true
                      : false,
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
            visible: widget.subCategoryProductsCompanyAdsList.length > 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children:
                  widget.subCategoryProductsCompanyAdsList.asMap().entries.map(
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
      ),
    );
  }
}

class BottomItem extends StatelessWidget {
  const BottomItem({
    super.key,
    required this.title,
    required this.svgPath,
    required this.isActive,
    required this.onTap,
  });

  final bool isActive;
  final String svgPath;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            svgPath,
            width: 20,
            height: 20,
            colorFilter: isActive
                ? const ColorFilter.mode(
                    white,
                    BlendMode.dstIn,
                  )
                : ColorFilter.mode(
                    white.withValues(alpha: 0.3),
                    BlendMode.dstIn,
                  ),
          ),
          const Gap(defaultPadding / 2),
          Text(
            title,
            style: TextStyle(
              color: isActive ? white : white.withValues(alpha: 0.3),
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

class _CompnayTile extends StatelessWidget {
  const _CompnayTile({
    required this.company,
  });

  final Clist company;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        push(
          context,
          CompanyDetailsScreen(companyId: company.userId!),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(
          vertical: defaultPadding / 4,
          horizontal: 1,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(defaultPadding),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 1,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(defaultPadding),
          child: Container(
            decoration: const BoxDecoration(
              color: white,
            ),
            child: Row(
              children: [
                Image.network(
                  company.imageBigthumbUrl ?? '',
                  height: 100,
                  width: 100,
                ),
                const SizedBox(width: defaultPadding),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        (company.brandname ?? ''),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                      ),
                      // Text.rich(TextSpan(children: [
                      //   TextSpan(text: company.products.toString()),
                      //   TextSpan(text: ' '),
                      //   if ((company.products ?? 0) == 1)
                      //     TextSpan(text: 'Product')
                      //   else
                      //     TextSpan(text: 'Products')
                      // ])),
                      Row(
                        children: [
                          SvgPicture.asset(
                            'assets/icons/products.svg',
                            width: 15,
                            height: 15,
                            colorFilter: const ColorFilter.mode(
                              grey,
                              BlendMode.srcATop,
                            ),
                          ),
                          const Gap(defaultPadding / 4),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(text: company.products.toString()),
                                const TextSpan(text: ' '),
                                if ((company.products ?? 0) == 1)
                                  const TextSpan(text: 'Product')
                                else
                                  const TextSpan(text: 'Products')
                              ],
                            ),
                          ),
                        ],
                      ),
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
