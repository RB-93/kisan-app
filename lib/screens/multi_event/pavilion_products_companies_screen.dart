import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:kisan_lite/screens/multi_event/products_and_company_screen.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';

import '../../constants.dart';
import '../../helpers/device_size/size_config.dart';
import '../../helpers/kisan_register/model/pav_companies_response.dart';
import '../../helpers/kisan_register/model/pav_products_response.dart';
import '../../helpers/multi_event/kisan_register/helper/constants.dart';
import '../../helpers/navigation_helpers.dart';
import '../../helpers/search_suggestion.dart';
import '../../providers/pavillion_provider.dart';
import '../../widgets/central_progress_indicator.dart';
import '../../widgets/product_tile.dart';
import '../company_details_screen.dart';
import '../product_details_screen.dart';

class PavilionProductsCompaniesScreen extends StatefulWidget {
  const PavilionProductsCompaniesScreen({
    super.key,
    required this.pavilionCode,
    required this.pavilionId,
    required this.title,
  });

  final String pavilionCode;

  final int pavilionId;

  final String title;

  @override
  State<PavilionProductsCompaniesScreen> createState() =>
      _PavilionProductsCompaniesScreenState();
}

class _PavilionProductsCompaniesScreenState
    extends State<PavilionProductsCompaniesScreen> {
  bool isLoading = true;

  bool ploading = false;
  bool cloading = false;
  bool searchActivated = false;

  FocusNode autocompleteFocus = FocusNode();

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
    context.read<PavillionProvider>().initPagingControllers();
    await context.read<PavillionProvider>().loadData(
          widget.pavilionCode,
          '',
          widget.pavilionId,
        );

    if (!mounted) return;
    await precacheImages(context
        .read<PavillionProvider>()
        .catalogueAdsList
        .map((e) => e.bigthumbUrl!)
        .toList());

    if (!mounted) return;
    await precacheImages(context
        .read<PavillionProvider>()
        .products
        .map((e) => e.bigthumbUrl!)
        .toList());

    if (!mounted) return;
    await precacheImages(context
        .read<PavillionProvider>()
        .companies
        .map((e) => e.imageBigthumbUrl!)
        .toList());

    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    context.read<PavillionProvider>().disposePagingControllers();
    super.dispose();
  }

  double mainExtent(double width) {
    double withoutPadding = width - (defaultPadding * 3);
    double imgSize = withoutPadding / 2;

    const bottomSection = 72;

    return imgSize + bottomSection;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        centerTitle: false,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_rounded,
            color: black,
          ),
          onPressed: () {
            context.read<PavillionProvider>().initialize();
            pop(context);
          },
        ),
        title: !searchActivated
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
                          const _AppbarSub()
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
                        searchActivated = true;
                      });
                    },
                    icon: const Icon(
                      Icons.search,
                    ),
                  ),
                ],
              )
            : Row(
                children: [
                  Expanded(
                    child: RawAutocomplete(
                      //  optionsMaxHeight: 300,
                      fieldViewBuilder: (BuildContext context,
                          TextEditingController textEditingController,
                          FocusNode focusNode,
                          VoidCallback onFieldSubmitted) {
                        autocompleteFocus = focusNode;
                        return TextFormField(
                          controller: textEditingController,
                          focusNode: focusNode,
                          decoration:
                              InputDecoration(hintText: 'search_bar_hint'.tr()),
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
                                itemBuilder: (BuildContext context, int index) {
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
                          push(
                            context,
                            ProductsCompaniesScreen(
                              categoryId: null,
                              categoryName: null,
                              pavilionCode: widget.pavilionCode,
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
                    icon: const Icon(
                      Icons.close,
                    ),
                  ),
                ],
              ),
      ),
      body: !isLoading
          ? Consumer<PavillionProvider>(
              builder: (
                context,
                provider,
                _,
              ) {
                return Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: defaultPadding,
                          top: defaultPadding / 2,
                        ),
                        child: Text(
                          "${kEventDetailsResponse!.data!.eventDetails![0].title} > ${'catalog'.tr()} > ${widget.title}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.green,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    Expanded(
                      child: PageView(
                        controller:
                            context.read<PavillionProvider>().pageController,
                        onPageChanged: (val) {
                          provider.changePageIndex(val == 0
                              ? CatalogPage.products
                              : CatalogPage.companies);
                        },
                        children: [
                          CustomScrollView(
                            slivers: [
                              SliverToBoxAdapter(
                                child: context
                                        .read<PavillionProvider>()
                                        .catalogueAdsList
                                        .isNotEmpty
                                    ? ProductsCompanyScreenAdSlider(context
                                        .read<PavillionProvider>()
                                        .catalogueAdsList)
                                    : const SizedBox(),
                              ),
                              provider.products.isNotEmpty
                                  ? SliverPadding(
                                      padding:
                                          const EdgeInsets.all(defaultPadding),
                                      sliver: PagedSliverGrid<int, ProductList>(
                                        showNewPageProgressIndicatorAsGridChild:
                                            false,
                                        showNoMoreItemsIndicatorAsGridChild:
                                            false,
                                        showNewPageErrorIndicatorAsGridChild:
                                            false,
                                        pagingController:
                                            provider.productsPagingController,
                                        builderDelegate:
                                            PagedChildBuilderDelegate(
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
                                              productName:
                                                  item.titleEnglish ?? '',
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
                                          crossAxisCount:
                                              SizeConfig.isMobile ? 2 : 3,
                                          mainAxisSpacing: defaultPadding,
                                          crossAxisSpacing: defaultPadding,
                                          mainAxisExtent: mainExtent(
                                            MediaQuery.of(context).size.width,
                                          ),
                                        ),
                                      ),
                                    )
                                  : SliverToBoxAdapter(
                                      child: Center(
                                        child: Text(
                                          translate('no_product_found'),
                                        ),
                                      ),
                                    ),
                            ],
                          ),
                          CustomScrollView(
                            slivers: [
                              SliverToBoxAdapter(
                                child: context
                                        .read<PavillionProvider>()
                                        .catalogueAdsList
                                        .isNotEmpty
                                    ? ProductsCompanyScreenAdSlider(context
                                        .read<PavillionProvider>()
                                        .catalogueAdsList)
                                    : const SizedBox(),
                              ),
                              provider.companies.isNotEmpty
                                  ? SliverPadding(
                                      padding:
                                          const EdgeInsets.all(defaultPadding),
                                      sliver: PagedSliverList(
                                        pagingController:
                                            provider.companiesPagingController,
                                        builderDelegate:
                                            PagedChildBuilderDelegate<Company>(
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
                                        child:
                                            Text(translate('no_company_found')),
                                      ),
                                    ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            )
          : const CentralProgressIndicator(),
      bottomNavigationBar: !isLoading
          ? ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20.0),
                topRight: Radius.circular(20.0),
              ),
              child: BottomNavigationBar(
                currentIndex: context.watch<PavillionProvider>().selectedPage,
                backgroundColor: green,
                selectedItemColor: white,
                unselectedItemColor: white.withValues(alpha: 0.3),
                items: [
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      'assets/icons/products.svg',
                      width: 20,
                      height: 20,
                      colorFilter: ColorFilter.mode(
                        white.withValues(alpha: 0.3),
                        BlendMode.srcATop,
                      ),
                    ),
                    activeIcon: SvgPicture.asset(
                      'assets/icons/products.svg',
                      width: 20,
                      height: 20,
                      colorFilter: const ColorFilter.mode(
                        white,
                        BlendMode.srcATop,
                      ),
                    ),
                    label: translate('product'),
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      'assets/icons/companies.svg',
                      width: 20,
                      height: 20,
                      colorFilter: ColorFilter.mode(
                        white.withValues(alpha: 0.3),
                        BlendMode.srcATop,
                      ),
                    ),
                    activeIcon: SvgPicture.asset(
                      'assets/icons/companies.svg',
                      width: 20,
                      height: 20,
                      colorFilter: const ColorFilter.mode(
                        white,
                        BlendMode.srcATop,
                      ),
                    ),
                    label: translate('companies'),
                  ),
                ],
                onTap: (val) {
                  context.read<PavillionProvider>().changePage(
                        val == 0 ? CatalogPage.products : CatalogPage.companies,
                      );
                },
              ),
            )
          : null,
    );
  }

  Future<void> precacheImages(List<String> images) async {
    for (final i in images) {
      await precacheImage(NetworkImage(i), context);
    }
  }
}

class _CompnayTile extends StatelessWidget {
  const _CompnayTile({
    required this.company,
  });

  final Company company;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        push(
          context,
          CompanyDetailsScreen(companyId: company.userId!),
        );
      },
      child: Card(
        color: white,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        surfaceTintColor: white,
        child: Stack(
          children: [
            Row(
              children: [
                Image.network(
                  company.imageBigthumbUrl ?? '',
                  height: 100,
                  width: 100,
                ),
                const SizedBox(width: defaultPadding),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      (company.brandname ?? ''),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
                )
              ],
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: const BoxDecoration(
                  color: green,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(10)),
                ),
                child: Text.rich(
                  TextSpan(
                    style: const TextStyle(
                      color: white,
                      fontSize: 10,
                    ),
                    children: [
                      TextSpan(text: translate('stall_no')),
                      TextSpan(text: translate(' ')),
                      TextSpan(
                        text: company.standNumbers,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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

class _AppbarSub extends StatelessWidget {
  const _AppbarSub();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<PavillionProvider>();
    return Text.rich(
      TextSpan(
        style: const TextStyle(
          fontSize: 10,
          color: Colors.grey,
        ),
        children: [
          TextSpan(
            text: provider.noOfProducts.toString(),
          ),
          const TextSpan(
            text: ' ',
          ),
          TextSpan(
            text: provider.noOfProducts == 1 ? 'Product' : 'Products',
          ),
          const TextSpan(
            text: ' | ',
          ),
          TextSpan(
            text: provider.noOfCompanies.toString(),
          ),
          const TextSpan(
            text: ' ',
          ),
          TextSpan(
            text: provider.noOfCompanies == 1 ? 'Company' : 'Companies',
          ),
        ],
      ),
    );
  }
}
