import 'package:flutter/material.dart';
// import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/model/product.dart';
import 'package:kisan_lite/providers/shortlisted_provider.dart';
import 'package:kisan_lite/screens/product_details_screen.dart';
import 'package:kisan_lite/widgets/product_tile.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';

// import '../environments/deeplink_env.dart';
import '../localisation/languages.dart';
import '../model/company.dart';
import 'company_details_screen.dart';

class ShortlistedScreen extends StatefulWidget {
  const ShortlistedScreen({
    super.key,
    bool useRouter = false,
  });

  @override
  State<ShortlistedScreen> createState() => _ShortlistedScreenState();
}

class _ShortlistedScreenState extends State<ShortlistedScreen> {
  bool isLoading = true;

  Future<void> _init() async {
    context.read<ShortlistedProvider>().initPagingControllers();
    await context.read<ShortlistedProvider>().loadInitialData();

    // Branch.io Deeplinking for Shortlisted products & companies screen
    // if (DeeplinkEnv.deeplink) {
    //   final Map<dynamic, dynamic> lp =
    //       await FlutterBranchSdk.getLatestReferringParams();

    //   if (lp['\$deeplink_path'] == 'shortlisted_products') {
    //     if (!mounted) return;
    //     context.read<ShortlistedProvider>().changeType(ShortListType.product);
    //   }

    //   if (lp['\$deeplink_path'] == 'shortlisted_companies') {
    //     if (!mounted) return;
    //     context.read<ShortlistedProvider>().changeType(ShortListType.company);
    //   }
    //   DeeplinkEnv.deeplink = false;
    // } else {
      if (!mounted) return;
      context.read<ShortlistedProvider>().changeType(ShortListType.product);
    // }
  }

  @override
  void initState() {
    _init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<ShortlistedProvider>(
          builder: (context, state, _) {
            return Padding(
              padding: const EdgeInsets.only(bottom: defaultPadding / 2),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      top: defaultPadding,
                      left: defaultPadding,
                      right: defaultPadding,
                      bottom: defaultPadding / 2,
                    ),
                    child: selectorWidget(state),
                  ),
                  //const Gap(defaultPadding / 2),
                  Expanded(child: pageViewBody(state)),

                  /// Gap for bottom bar
                  // const Gap(70),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  double mainExtent(double width) {
    double withoutPadding = width - (defaultPadding * 3);
    double imgSize = withoutPadding / 2;

    const bottomSection = 72;

    return imgSize + bottomSection;
  }

  Widget pageViewBody(ShortlistedProvider state) {
    return PageView(
      controller: state.pageController,
      onPageChanged: state.changePageFromInt,
      children: [
        Scrollbar(
          thumbVisibility: false,
          radius: const Radius.circular(10),
          child: PagedGridView<int, Product>(
            shrinkWrap: true,
            padding: const EdgeInsets.only(
              top: defaultPadding / 2,
              left: defaultPadding,
              right: defaultPadding,
              bottom: defaultPadding,
            ),
            pagingController: state.productsPagingController,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: defaultPadding,
              crossAxisSpacing: defaultPadding,
              mainAxisExtent: mainExtent(MediaQuery.of(context).size.width),
            ),
            builderDelegate: PagedChildBuilderDelegate(
              noItemsFoundIndicatorBuilder: (context) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 100),
                    child: Text(
                      'product_shortlisted_desc'.tr(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xff606060),
                        fontSize: 20,
                      ),
                    ),
                  ),
                );
              },
              newPageProgressIndicatorBuilder: (context) => SizedBox(
                width: 100,
                height: 100,
                child: LoadingAnimationWidget.fourRotatingDots(
                  color: green,
                  size: 50,
                ),
              ),
              itemBuilder: (context, product, index) {
                return NewProductTile(
                  productName: product.titleEnglish!,
                  companyName: product.brandname!,
                  image: product.bigthumbUrl,
                  onTap: () {
                    push(context, ProductDetailsScreen(productId: product.id!));
                  },
                );
              },
            ),
          ),
        ),
        Scrollbar(
          thumbVisibility: false,
          radius: const Radius.circular(10),
          child: PagedListView.separated(
            pagingController: state.companiesPagingController,
            padding: const EdgeInsets.only(
              top: defaultPadding / 2,
              left: defaultPadding,
              right: defaultPadding,
              bottom: defaultPadding,
            ),
            shrinkWrap: true,
            builderDelegate: PagedChildBuilderDelegate<Company>(
              noItemsFoundIndicatorBuilder: (context) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 100),
                    child: Text(
                      'companies_shortlisted_desc'.tr(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xff606060),
                        fontSize: 20,
                      ),
                    ),
                  ),
                );
              },
              newPageProgressIndicatorBuilder: (context) => SizedBox(
                width: 100,
                height: 100,
                child: LoadingAnimationWidget.fourRotatingDots(
                  color: green,
                  size: 50,
                ),
              ),
              itemBuilder: (context, c, _) {
                return _CompnayTile(company: c);
              },
            ),
            separatorBuilder: (context, index) => const Gap(defaultPadding / 2),
          ),
        ),
      ],
    );
  }

  Widget selectorWidget(ShortlistedProvider state) {
    const activeBgColor = green;
    const activeFgColor = white;

    const inactiveBgColor = Color(0xffF5F5F5);
    const inactiveFgColor = Color(0xff606060);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        boxShadow: const [
          BoxShadow(
            blurRadius: 2,
            color: Colors.black38,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              highlightColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              splashColor: Colors.transparent,
              onTap: () {
                state.changeType(ShortListType.product);
              },
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.all(defaultPadding),
                decoration: BoxDecoration(
                  color: state.shortListType == ShortListType.product
                      ? activeBgColor
                      : inactiveBgColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(50),
                    bottomLeft: Radius.circular(50),
                  ),
                ),
                child: Text(
                  'Products',
                  style: TextStyle(
                    fontWeight: state.shortListType == ShortListType.product
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: state.shortListType == ShortListType.product
                        ? activeFgColor
                        : inactiveFgColor,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              highlightColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              splashColor: Colors.transparent,
              onTap: () {
                state.changeType(ShortListType.company);
              },
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.all(defaultPadding),
                decoration: BoxDecoration(
                  color: state.shortListType == ShortListType.company
                      ? activeBgColor
                      : inactiveBgColor,
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(50),
                    bottomRight: Radius.circular(50),
                  ),
                ),
                child: Text(
                  'Companies',
                  style: TextStyle(
                    fontWeight: state.shortListType == ShortListType.company
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: state.shortListType == ShortListType.company
                        ? activeFgColor
                        : inactiveFgColor,
                  ),
                ),
              ),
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

  final Company company;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        push(
          context,
          CompanyDetailsScreen(companyId: company.userId),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(
          left: 2,
          right: 2,
          bottom: defaultPadding / 2,
          top: 2,
        ),
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(defaultBorderRadius),
          boxShadow: const [
            BoxShadow(
              blurRadius: 1,
              color: Colors.black38,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(defaultBorderRadius),
          child: Row(
            children: [
              Image.network(
                company.imageBigthumbUrl,
                frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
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
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) {
                    return child;
                  }
                  return Image.asset(
                    'assets/images/defaultprofileorganization.jpg',
                    height: 100,
                    width: 100,
                  );
                },
                errorBuilder: (context, error, stackTrace) => Center(
                  child: Image.asset(
                    'assets/images/defaultprofileorganization.jpg',
                    height: 100,
                    width: 100,
                  ),
                ),
                height: 100,
                width: 100,
              ),
              const SizedBox(width: defaultPadding),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    (company.brandname),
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
                      Text(company.products.toString())
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
