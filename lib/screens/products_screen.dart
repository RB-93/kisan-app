import 'package:flutter/material.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/helpers/prefs_util.dart';
import 'package:kisan_lite/model/product.dart';
import 'package:kisan_lite/providers/homescreen_provider.dart';
import 'package:kisan_lite/providers/products_provider.dart';
import 'package:kisan_lite/routers/router.dart';
import 'package:kisan_lite/screens/product_details_screen.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../helpers/device_size/size_config.dart';
import '../localisation/languages.dart';
import '../widgets/product_tile.dart';

enum ProductsType {
  newlyAdded,
  featured,
  normal,
}

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({
    super.key,
    required this.type,
  });

  final ProductsType type;

  static Page page({
    LocalKey? key,
    required ProductsType type,
  }) =>
      MaterialPage(
          child: ProductsScreen(
        key: key,
        type: type,
      ));

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    if (loginInfo.token == null) {
      PrefsUtil.instanceStream.listen((event) {
        if (event == PrefStatus.done) {
          if (isLoading) {
            _get();
          }
        }
      });
    } else {
      _get();
    }
  }

  Future<void> _get() async {
    if (widget.type == ProductsType.normal) {
      await context.read<ProductProvider>().getAllProducts();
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
    return Consumer<HomeScreenProvider>(builder: (context, provider, _) {
      final List<Product> products;

      if (widget.type == ProductsType.newlyAdded) {
        products = provider.newlyAddedProducts;
      } else if (widget.type == ProductsType.featured) {
        products = provider.featuredProducts;
      } else {
        products = context.read<ProductProvider>().allProducts;
      }

      // provider.featuredProducts;
      return Scaffold(
        appBar: AppBar(
          title: Text(appTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () {
              pop(context);
            },
          ),
        ),
        body: !isLoading
            ? GridView.builder(
                itemCount: products.length,
                padding: const EdgeInsets.all(defaultPadding),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return NewProductTile(
                    productName: product.titleEnglish!,
                    companyName: product.brandname!,
                    image: product.imageBigthumbUrl,
                    onTap: () {
                      push(
                          context, ProductDetailsScreen(productId: product.id!));
                    },
                    // tileWidth: (MediaQuery.of(context).size.width / 2) -
                    //     (defaultPadding * 2),
                  );
                },
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    mainAxisSpacing: defaultPadding,
                    crossAxisSpacing: defaultPadding,
                    crossAxisCount: SizeConfig.isMobile
                        ? 2
                        : SizeConfig.isTablet
                            ? 3
                            : 4,
                    mainAxisExtent:
                        mainExtent(MediaQuery.of(context).size.width)),
              )
            : const CentralProgressIndicator(),
      );
    });
  }

  String get appTitle {
    switch (widget.type) {
      case ProductsType.newlyAdded:
        return translate('newly_added_products');
      case ProductsType.featured:
        return translate('featured_products');
      case ProductsType.normal:
        return 'Products';
    }
  }
}