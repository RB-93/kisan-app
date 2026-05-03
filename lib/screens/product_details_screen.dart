import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:gap/gap.dart';
import 'package:http/http.dart' as http;

import 'dart:developer';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/device_size/size_config.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/helpers/pop_ups.dart';
import 'package:kisan_lite/model/shuffled_products_response.dart';

import 'package:kisan_lite/providers/homescreen_provider.dart';
import 'package:kisan_lite/providers/products_provider.dart';
import 'package:kisan_lite/providers/shortlisted_provider.dart';
import 'package:kisan_lite/screens/image_view_screen.dart';
import 'package:kisan_lite/screens/pdf_viewer.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';
import 'package:kisan_lite/widgets/product_tile.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'package:url_launcher/url_launcher.dart';

import '../apis/apis.dart';
import '../helpers/logger.dart';
import '../helpers/prefs_util.dart';
import '../localisation/languages.dart';
import '../model/product_details_response.dart';
import '../providers/call_history_provider.dart';
import '../providers/companies_provider.dart';
import '../routers/router.dart';
import '../widgets/collapsed_pannel.dart';
import '../widgets/representative_online_widget.dart';
import 'company_details_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.productId});

  final int productId;

  static Page page({LocalKey? key, required int pId}) =>
      MaterialPage(child: ProductDetailsScreen(productId: pId), key: key);

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetailsScreen> {
  bool isLoading = true;
  final PanelController _panelController = PanelController();

  SharePlus sharePlus = SharePlus.instance;

  @override
  void initState() {
    logger.d('PID : ${widget.productId}');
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

  late bool liked;

  ProductDetails get selectedProduct {
    return context.read<ProductProvider>().selectedProduct!;
  }

  List<Plist> get moreProducts {
    return context.read<ProductProvider>().moreProductsFromSameCompany;
  }

  List<Plist> get similarProducts {
    return context.read<ProductProvider>().similarProducts;
  }

  Color get productColor {
    try {
      final color = int.parse(
          '0xFF${selectedProduct.imageMaxColor!.replaceAll('#', '')}');

      return Color(color);
    } catch (e) {
      return green;
    }
  }

  Future<void> _get() async {
    await context.read<ProductProvider>().getProductDetails(widget.productId);

    liked = selectedProduct.liked ?? false;

    if (!mounted) return;
    await context
        .read<CompaniesProvider>()
        .getRepresentatives(selectedProduct.userId!);

    productVisited();

    setState(() {
      isLoading = false;
    });
  }

  Future<void> productVisited() async {
    try {
      await context.read<ProductProvider>().productVisited(
            productId: widget.productId,
            companyId: selectedProduct.userId!,
            userId:
                context.read<HomeScreenProvider>().profile!.userProfile!.user!,
          );
    } catch (e) {
      log('Product visted Error');
    }
  }

  Color get companyColor {
    try {
      final color = int.parse(
          '0xFF${selectedProduct.imageMaxColor!.replaceAll('#', '')}');

      return Color(color);
    } catch (e) {
      return green;
    }
  }

  Future<void> likeButtonClicked() async {
    setState(() {
      liked = !liked;
    });
    final likedOperation = await context.read<ProductProvider>().likeDislike(
        context.read<HomeScreenProvider>().profile!.userProfile!.user!);

    if (!likedOperation) {
      if (!mounted) return;
      snak(context, 'Something went wrong');
    } else {
      if (!mounted) return;
      context.read<ShortlistedProvider>().refreshProducts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: !isLoading
            ? Stack(
                children: [
                  CustomScrollView(
                    slivers: [
                      SliverAppBar(
                        pinned: true,
                        expandedHeight: SizeConfig.width * 1,
                        backgroundColor: companyColor.withValues(alpha: 0.5),
                        toolbarHeight: kTextTabBarHeight + defaultPadding * 2,
                        leadingWidth: kToolbarHeight + defaultPadding,
                        leading: Padding(
                          padding: EdgeInsets.only(
                            left: defaultPadding,
                            top: defaultPadding / 1.2,
                            bottom: defaultPadding / 1.2,
                          ),
                          child: IconButton(
                            onPressed: () => pop(context),
                            style: IconButton.styleFrom(
                              // surfaceTintColor: white,
                              foregroundColor: white,
                              backgroundColor: grey.withValues(alpha: 0.5),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(defaultBorderRadius),
                              ),
                              side: const BorderSide(color: Color(0xFFE0E0E0)),
                              fixedSize: Size(
                                55,
                                55,
                              ),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                            ),
                            icon: const Icon(
                              Icons.arrow_back_ios,
                            ),
                          ),
                        ),
                        flexibleSpace: FlexibleSpaceBar(
                          background: CarouselSlider(
                            items: assetList(),
                            options: CarouselOptions(
                              aspectRatio: 1,
                              viewportFraction: 1,
                              autoPlay: true,
                            ),
                          ),
                        ),
                        actions: [
                          Padding(
                            padding: const EdgeInsets.only(
                              left: defaultPadding,
                              right: defaultPadding,
                              top: defaultPadding / 1.2,
                              bottom: defaultPadding / 1.2,
                            ),
                            child: IconButton(
                              onPressed: () async {
                                final RenderBox? box =
                                    context.findRenderObject() as RenderBox?;

                                var response = await http.get(
                                    Uri.parse(selectedProduct.bigthumbUrl!));
                                final String documentDirectory;
                                File imgFile;
                                XFile? imgXFile;

                                try {
                                  documentDirectory = Platform.isAndroid
                                      ? (await getExternalStorageDirectory())!
                                          .path
                                      : (await getDownloadsDirectory())!.path;
                                  imgFile = File(
                                      '$documentDirectory/${selectedProduct.titleLanguage!}.png');
                                  imgFile.writeAsBytesSync(response.bodyBytes);
                                  imgXFile = XFile(imgFile.path);
                                } catch (e, s) {
                                  logger.e(
                                      'Error in Image file processing! $e\n$s');
                                }

                                ShareResult? shareResult;

                                ShareParams shareParams = Platform.isIOS
                                    ? ShareParams(
                                        text:
                                            'Hi, Check out this product ${selectedProduct.titleLanguage ?? ""} on the KISAN App.',
                                        subject:
                                            (selectedProduct.bigthumbUrl ?? ''),
                                        sharePositionOrigin:
                                            box!.localToGlobal(Offset.zero) &
                                                box.size,
                                      )
                                    : ShareParams(
                                      subject: selectedProduct.titleLanguage ?? '',
                                        files: [imgXFile!],
                                        text:
                                            'Hi, Check out this product ${selectedProduct.titleLanguage ?? ""} on the KISAN App.',
                                      );

                                shareResult = await sharePlus.share(
                                        shareParams);

                                if (shareResult.status ==
                                    ShareResultStatus.success) {
                                  if (!context.mounted) return;
                                  snak(context, 'Product shared!');
                                } else {
                                  if (!context.mounted) return;
                                  snak(context, 'Product not shared!');
                                }
                              },
                              style: IconButton.styleFrom(
                                foregroundColor: white,
                                backgroundColor: grey.withValues(alpha: 0.5),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                      defaultBorderRadius),
                                ),
                                side:
                                    const BorderSide(color: Color(0xFFE0E0E0)),
                                fixedSize: Size(
                                  55,
                                  55,
                                ),
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                              ),
                              icon: const Icon(
                                Icons.share,
                              ),
                            ),
                          ),
                        ],
                      ),
                      // SliverToBoxAdapter(
                      //   child: Padding(
                      //     padding: const EdgeInsets.symmetric(
                      //         horizontal: defaultPadding),
                      //     child: Column(
                      //       crossAxisAlignment: CrossAxisAlignment.start,
                      //       children: [
                      //         const SizedBox(height: defaultPadding),
                      //         Text(
                      //           (selectedProduct.titleEnglish ?? ''),
                      //           style: TextStyle(
                      //             fontSize: 30,
                      //             color: productColor,
                      //             fontWeight: FontWeight.bold,
                      //           ),
                      //         ),
                      //         const SizedBox(height: defaultPadding),
                      //         _ProductPrice(selectedProduct: selectedProduct),
                      //         HtmlWidget(selectedProduct.descEnglish ?? ''),
                      //         const SizedBox(height: defaultPadding),
                      //         _CompanyTile(
                      //             selectedProduct: selectedProduct,
                      //             productColor: productColor),
                      //         const SizedBox(height: defaultPadding),
                      //         if (selectedProduct.brouchers != null &&
                      //             selectedProduct.brouchers!.isNotEmpty)
                      //           _ProductBrouchers(
                      //               selectedProduct: selectedProduct),
                      //         if (moreProducts.isNotEmpty)
                      //           _MoreProductsSlider(
                      //             moreProducts: moreProducts,
                      //             companyName: selectedProduct.brandname ?? '',
                      //           ),
                      //         if (similarProducts.isEmpty) const Gap(150),
                      //         if (similarProducts.isNotEmpty)
                      //           _SimilarProductsGrid(
                      //               similarProducts: similarProducts),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      SliverList(
                        delegate: SliverChildListDelegate(
                          [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: defaultPadding,
                                    left: defaultPadding,
                                    right: defaultPadding,
                                  ),
                                  child: Text(
                                    (selectedProduct.titleEnglish ?? ''),
                                    style: TextStyle(
                                      fontSize: 30,
                                      color: productColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: defaultPadding),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: defaultPadding),
                                  child: _ProductPrice(
                                      selectedProduct: selectedProduct),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: defaultPadding),
                                  child: HtmlWidget(
                                      selectedProduct.descEnglish ?? ''),
                                ),
                                const SizedBox(height: defaultPadding),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: defaultPadding),
                                  child: _CompanyTile(
                                      selectedProduct: selectedProduct,
                                      productColor: productColor),
                                ),
                                const SizedBox(height: defaultPadding),
                                if (selectedProduct.brouchers != null &&
                                    selectedProduct.brouchers!.isNotEmpty)
                                  _ProductBrouchers(
                                      selectedProduct: selectedProduct),
                                if (moreProducts.isNotEmpty)
                                  _MoreProductsSlider(
                                    moreProducts: moreProducts,
                                    companyName:
                                        selectedProduct.brandname ?? '',
                                  ),
                                if (similarProducts.isEmpty) const Gap(150),
                                if (similarProducts.isNotEmpty)
                                  _SimilarProductsGrid(
                                      similarProducts: similarProducts),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SlidingUpPanel(
                    backdropEnabled: true,
                    backdropOpacity: 0.7,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 1,
                        color: Colors.black26,
                      ),
                    ],
                    controller: _panelController,
                    panel: RepresetativesOnlineWIdget(
                      companyId: selectedProduct.userId!,
                      productId: widget.productId,
                      productName: selectedProduct.titleEnglish,
                      companyname: selectedProduct.brandname ?? '',
                      onCallbackRequestClicked: _callbackRequestClicked,
                      companyColor: companyColor,
                    ),
                    collapsed: CollapsedPanel(
                      companyColor: companyColor,
                      onTap: () {
                        _panelController.open();
                      },
                      liked: liked,
                      onLikeClicked: likeButtonClicked,
                    ),
                  ),
                ],
              )
            : const CentralProgressIndicator(),
      ),
    );
    // Scaffold(
    //   backgroundColor: white,
    //   body: !isLoading
    //       ? SafeArea(
    //           child: Stack(
    //             children: [
    //               SlidingUpPanel(
    //                 backdropEnabled: true,
    //                 backdropOpacity: 0.7,
    //                 borderRadius: const BorderRadius.only(
    //                   topLeft: Radius.circular(30),
    //                   topRight: Radius.circular(30),
    //                 ),
    //                 boxShadow: const [
    //                   BoxShadow(
    //                     blurRadius: 1,
    //                     color: Colors.black26,
    //                   ),
    //                 ],
    //                 controller: _panelController,
    //                 panel: RepresetativesOnlineWIdget(
    //                   companyId: selectedProduct.userId!,
    //                   productId: widget.productId,
    //                   productName: selectedProduct.titleEnglish,
    //                   companyname: selectedProduct.brandname ?? '',
    //                   onCallbackRequestClicked: _callbackRequestClicked,
    //                   companyColor: companyColor,
    //                 ),
    //                 collapsed: CollapsedPanel(
    //                   companyColor: companyColor,
    //                   onTap: () {
    //                     _panelController.open();
    //                   },
    //                   liked: liked,
    //                   onLikeClicked: likeButtonClicked,
    //                 ),
    //                 body: SafeArea(
    //                   child: SingleChildScrollView(
    //                     child: Column(
    //                       children: [
    //                         if (assetList().isNotEmpty)
    //                           Container(
    //                             decoration: const BoxDecoration(
    //                               color: white,
    //                               boxShadow: [
    //                                 BoxShadow(
    //                                   blurRadius: 2,
    //                                   color: Colors.black26,
    //                                 ),
    //                               ],
    //                             ),
    //                             child: CarouselSlider(
    //                               items: assetList(),
    //                               options: CarouselOptions(
    //                                 aspectRatio: 1,
    //                                 viewportFraction: 1,
    //                                 autoPlay: true,
    //                               ),
    //                             ),
    //                           ),
    //                         Padding(
    //                           padding: const EdgeInsets.symmetric(
    //                               horizontal: defaultPadding),
    //                           child: Column(
    //                             crossAxisAlignment: CrossAxisAlignment.start,
    //                             children: [
    //                               const SizedBox(height: defaultPadding),
    //                               Text(
    //                                 (selectedProduct.titleEnglish ?? ''),
    //                                 style: TextStyle(
    //                                   fontSize: 30,
    //                                   color: productColor,
    //                                   fontWeight: FontWeight.bold,
    //                                 ),
    //                               ),
    //                               const SizedBox(height: defaultPadding),
    //                               _ProductPrice(
    //                                   selectedProduct: selectedProduct),
    //                               HtmlWidget(selectedProduct.descEnglish ?? ''),
    //                               const SizedBox(height: defaultPadding),
    //                               _CompanyTile(
    //                                   selectedProduct: selectedProduct,
    //                                   productColor: productColor),
    //                               const SizedBox(height: defaultPadding),
    //                               if (selectedProduct.brouchers != null &&
    //                                   selectedProduct.brouchers!.isNotEmpty)
    //                                 _ProductBrouchers(
    //                                     selectedProduct: selectedProduct),
    //                               if (moreProducts.isNotEmpty)
    //                                 _MoreProductsSlider(
    //                                   moreProducts: moreProducts,
    //                                   companyName:
    //                                       selectedProduct.brandname ?? '',
    //                                 ),
    //                               if (similarProducts.isEmpty) const Gap(150),
    //                               if (similarProducts.isNotEmpty)
    //                                 _SimilarProductsGrid(
    //                                     similarProducts: similarProducts),
    //                             ],
    //                           ),
    //                         ),
    //                       ],
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //               Row(
    //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //                 children: [
    //                   Padding(
    //                     padding: const EdgeInsets.all(8.0),
    //                     child: ElevatedButton(
    //                       onPressed: () => pop(context),
    //                       style: ElevatedButton.styleFrom(
    //                         surfaceTintColor: Colors.white,
    //                         foregroundColor: Colors.white,
    //                         shape: RoundedRectangleBorder(
    //                             borderRadius:
    //                                 BorderRadius.circular(defaultBorderRadius)),
    //                         backgroundColor:
    //                             Colors.white.withValues(alpha: 0.8),
    //                         minimumSize: const Size(50, 50),
    //                       ),
    //                       child: const Icon(
    //                         Icons.arrow_back_ios_new_rounded,
    //                         color: black,
    //                       ),
    //                     ),
    //                   ),
    //                   Padding(
    //                     padding: const EdgeInsets.all(8.0),
    //                     child: ElevatedButton(
    //                       onPressed: () async {
    //                         final RenderBox? box =
    //                             context.findRenderObject() as RenderBox?;

    //                         var response = await http
    //                             .get(Uri.parse(selectedProduct.bigthumbUrl!));
    //                         final String documentDirectory;
    //                         File imgFile;
    //                         XFile? imgXFile;

    //                         try {
    //                           documentDirectory = Platform.isAndroid
    //                               ? (await getExternalStorageDirectory())!.path
    //                               : (await getDownloadsDirectory())!.path;
    //                           imgFile = File(
    //                               '$documentDirectory/${selectedProduct.titleLanguage!}.png');
    //                           imgFile.writeAsBytesSync(response.bodyBytes);
    //                           imgXFile = XFile(imgFile.path);
    //                         } catch (e, s) {
    //                           logger
    //                               .e('Error in Image file processing! $e\n$s');
    //                         }

    //                         ShareResult? shareResult;
    //                         Platform.isIOS
    //                             ? await Share.share(
    //                                 'Hi, Check out this product ${selectedProduct.titleLanguage ?? ""} on the KISAN App.',
    //                                 subject:
    //                                     (selectedProduct.bigthumbUrl ?? ""),
    //                                 sharePositionOrigin:
    //                                     box!.localToGlobal(Offset.zero) &
    //                                         box.size,
    //                               )
    //                             : shareResult = await Share.shareXFiles(
    //                                 [imgXFile!],
    //                                 text:
    //                                     'Hi, Check out this product ${selectedProduct.titleLanguage ?? ""} on the KISAN App.',
    //                               );

    //                         if (shareResult!.status ==
    //                             ShareResultStatus.success) {
    //                           if (!context.mounted) return;
    //                           snak(context, 'Product shared!');
    //                         } else {
    //                           if (!context.mounted) return;
    //                           snak(context, 'Product not shared!');
    //                         }
    //                       },
    //                       style: ElevatedButton.styleFrom(
    //                         surfaceTintColor: Colors.white,
    //                         foregroundColor: Colors.white,
    //                         backgroundColor:
    //                             Colors.white.withValues(alpha: 0.8),
    //                         shape: RoundedRectangleBorder(
    //                             borderRadius:
    //                                 BorderRadius.circular(defaultBorderRadius)),
    //                         minimumSize: const Size(
    //                           50,
    //                           50,
    //                         ),
    //                       ),
    //                       child: const Icon(
    //                         Icons.share,
    //                         color: black,
    //                       ),
    //                     ),
    //                   ),
    //                 ],
    //               ),
    //             ],
    //           ),
    //         )
    //       : const CentralProgressIndicator(),
    // );
  }

  Future<void> _callbackRequestClicked() async {
    _panelController.close();
    final sent = await context.read<CompaniesProvider>().sendCallbackRequest(
        companyId: context.read<ProductProvider>().selectedProduct!.userId!,
        productId: widget.productId,
        userId: context.read<HomeScreenProvider>().profile!.userProfile!.user!);

    if (sent) {
      if (!mounted) return;
      snak(context, 'Callback Request Sent');
      context.read<CallHistoryProvider>().getCallHistory();
    } else {
      if (!mounted) return;
      snak(context, 'Something went wrong');
    }
  }

  List<Widget> assetList() {
    final assetsList = <Widget>[];

    for (final asset in selectedProduct.assets ?? <Assets>[]) {
      late Widget w;

      if (asset.mediaType == 'youtubevideo') {
        w = InkWell(
          onTap: () {
            if (asset.mediaUrl != null) {
              launchUrl(Uri.parse(asset.mediaUrl!));
            }
          },
          child: Stack(
            fit: StackFit.expand,
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(defaultBorderRadius),
                child: Image.network(
                  asset.bigthumbUrl ?? '',
                  fit: BoxFit.fitWidth,
                  frameBuilder:
                      (context, child, frame, wasSynchronouslyLoaded) {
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
                    return Center(
                      child: Image.asset(
                        'assets/images/cover_placeholder.png',
                        fit: BoxFit.fitWidth,
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) => Image.asset(
                    'assets/images/cover_placeholder.png',
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),
              Icon(
                Icons.play_circle,
                size: 50,
                color: white.withValues(alpha: 0.5),
              ),
            ],
          ),
        );
      } else {
        w = InkWell(
          onTap: () {
            push(context, ImageViewScreen(imageUrl: asset.mediaUrl ?? ''));
          },
          child: Image.network(
            asset.bigthumbUrl ?? '',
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
              return Center(
                child: Image.asset(
                  'assets/images/cover_placeholder.png',
                  fit: BoxFit.fitWidth,
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) => Image.asset(
              'assets/images/cover_placeholder.png',
              fit: BoxFit.fitWidth,
            ),
            fit: BoxFit.contain,
          ),
        );
      }

      assetsList.add(w);
    }

    return assetsList;
  }
}

class _SimilarProductsGrid extends StatelessWidget {
  const _SimilarProductsGrid({
    required this.similarProducts,
  });

  final List<Plist> similarProducts;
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
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: defaultPadding),
        Padding(
          padding: const EdgeInsets.only(left: defaultPadding),
          child: SubText(translate('simmilar_prod')),
        ),
        const SizedBox(height: defaultPadding / 2),
        GridView.builder(
          itemCount: similarProducts.length,
          padding: EdgeInsets.symmetric(horizontal: defaultPadding),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: defaultPadding,
            crossAxisSpacing: defaultPadding,
            mainAxisExtent: mainExtent(MediaQuery.of(context).size.width),
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (conte, index) {
            final p = similarProducts[index];
            return NewProductTile(
              onTap: () {
                replace(context, ProductDetailsScreen(productId: p.id!));
              },
              companyName: p.brandname!,
              image: p.bigthumbUrl ?? '',
              productName: p.titleEnglish ?? '',
            );
          },
        ),
        const SizedBox(height: 250)
      ],
    );
  }
}

class _MoreProductsSlider extends StatelessWidget {
  const _MoreProductsSlider({
    required this.moreProducts,
    required this.companyName,
  });

  final List<Plist> moreProducts;
  final String companyName;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: defaultPadding),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
          child: SubText('More Products from $companyName'),
        ),
        const SizedBox(height: defaultPadding / 2),
        _MoreProductsFromCompany(moreProducts: moreProducts),
      ],
    );
  }
}

class _MoreProductsFromCompany extends StatelessWidget {
  const _MoreProductsFromCompany({
    required this.moreProducts,
  });

  final List<Plist> moreProducts;
  double mainExtent(double width) {
    double withoutPadding = width - (defaultPadding * 3);
    double imgSize = withoutPadding / 2;

    const bottomSection = 72;

    return imgSize + bottomSection;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: mainExtent(MediaQuery.of(context).size.width),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
        itemCount: moreProducts.length,
        itemBuilder: (context, index) {
          final p = moreProducts[index];
          return ProductTile(
            productName: p.titleEnglish!,
            companyName: p.brandname!,
            image: p.bigthumbUrl,
            tileWidth:
                (MediaQuery.of(context).size.width / 2) - (defaultPadding * 2),
            onTap: () {
              replace(context, ProductDetailsScreen(productId: p.id!));
            },
          );
        },
        separatorBuilder: (context, index) =>
            const SizedBox(width: defaultPadding),
      ),
    );
  }
}

class _ProductBrouchers extends StatelessWidget {
  const _ProductBrouchers({
    required this.selectedProduct,
  });

  final ProductDetails selectedProduct;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: defaultPadding),
          SubText('Broucher'.tr()),
          ...brouchers,
        ],
      ),
    );
  }

  List<Widget> get brouchers {
    final blist = <Widget>[];

    for (final b in selectedProduct.brouchers!) {
      blist.add(_BrocureContainer(asset: b));
    }

    return blist;
  }
}

class SubText extends StatelessWidget {
  const SubText(
    this.text, {
    super.key,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.black54,
        fontSize: 20,
      ),
    );
  }
}

class _CompanyTile extends StatelessWidget {
  const _CompanyTile({
    required this.selectedProduct,
    required this.productColor,
  });

  final ProductDetails selectedProduct;
  final Color productColor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () => replace(
        context,
        CompanyDetailsScreen(companyId: selectedProduct.userId!),
      ),
      contentPadding: EdgeInsets.zero,
      minVerticalPadding: defaultPadding,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(defaultBorderRadius - 5),
      ),
      leading: Container(
        width: 55,
        height: 55,
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(defaultBorderRadius - 5),
          color: white,
          boxShadow: const [
            BoxShadow(
              color: grey,
              offset: Offset(0, 1),
              blurRadius: 2,
            ),
          ],
        ),
        child: FadeInImage(
          placeholder:
              AssetImage('assets/images/defaultprofileorganization.jpg'),
          image: NetworkImage(selectedProduct.imageBigthumbUrl!),
          //fit: BoxFit.fitWidth,
          imageErrorBuilder: (context, error, stackTrace) {
            return Image.asset(
              'assets/images/defaultprofileorganization.jpg',
              fit: BoxFit.cover,
            );
          },
        ),
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              selectedProduct.brandname ?? 'null',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: productColor,
              ),
            ),
          ),
        ],
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios_rounded,
        size: 15,
      ),
    );
  }
}

class _ProductPrice extends StatelessWidget {
  const _ProductPrice({
    required this.selectedProduct,
  });

  final ProductDetails selectedProduct;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (selectedProduct.price != null)
          Text.rich(
            TextSpan(
              style: const TextStyle(fontSize: 20),
              children: [
                const TextSpan(text: '₹ '),
                TextSpan(
                  text: selectedProduct.price!
                      .toInt()
                      .toString()
                      .replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                          (Match m) => '${m[1]},'),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const TextSpan(text: ' onwards'),
              ],
            ),
          ),
        const SizedBox(height: defaultPadding),
      ],
    );
  }
}

class _BrocureContainer extends StatelessWidget {
  const _BrocureContainer({
    required this.asset,
  });

  final Assets asset;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (asset.mediaUrl != null) {
          push(
            context,
            PdfViewer(url: asset.mediaUrl!),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: defaultPadding / 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(defaultBorderRadius),
          boxShadow: [
            BoxShadow(
              blurRadius: 2,
              offset: const Offset(0, 2),
              color: const Color(0xff000000).withValues(alpha: 0.1),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(defaultBorderRadius),
          child: Container(
            color: white,
            width: double.maxFinite,
            constraints: BoxConstraints(maxWidth: Tablet.maxWidth),
            child: Row(
              children: [
                if (asset.bigthumbUrl != null)
                  Image.network(
                    asset.bigthumbUrl!,
                    height: 100,
                    width: 100,
                    fit: BoxFit.cover,
                    frameBuilder:
                        (context, child, frame, wasSynchronouslyLoaded) {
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
                      return Center(
                          child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes! /
                            loadingProgress.cumulativeBytesLoaded,
                      ));
                    },
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.error,
                      size: 100,
                    ),
                  ),
                const SizedBox(width: defaultPadding / 4),
                Expanded(
                    child: Text(
                  asset.title ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                )),
                IconButton(
                  icon: const Icon(
                    Icons.picture_as_pdf,
                  ),
                  onPressed: () {
                    push(context, PdfViewer(url: asset.mediaUrl!));
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.download),
                  onPressed: () async {
                    if (defaultTargetPlatform != TargetPlatform.iOS) {
                      final downloadPath =
                          await _pickFolder(asset.title ?? 'unnamed');

                      if (asset.mediaUrl != null && downloadPath != null) {
                        if (!context.mounted) return;
                        snak(context, 'Downloading');
                        final downloaded = await ApiService().download(
                            downloadUrl: asset.mediaUrl!,
                            downloadPath: downloadPath);

                        if (downloaded) {
                          if (!context.mounted) return;
                          snak(context, 'Brochure Downloaded');
                        } else {
                          if (!context.mounted) return;
                          snak(context, 'Brochure Download Failed!');
                        }
                      } else {
                        if (!context.mounted) return;
                        snak(context, 'Download location not selected!');
                      }
                    } else {
                      if (!await launchUrl(
                          Uri.parse(
                            asset.mediaUrl!,
                          ),
                          mode: LaunchMode.externalApplication)) {
                        throw Exception('Could not launch ');
                      }
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<String?> _pickFolder(String fileName) async {
    final deviceInfo = await DeviceInfoPlugin().androidInfo;

    if (deviceInfo.version.sdkInt >= 33) {
      final path = await FilePicker.platform
          .getDirectoryPath(dialogTitle: 'Pick Download Location');

      if (path != null) {
        final downloadPath = '$path/$fileName';

        return downloadPath;
      }

      return null;
    } else {
      if (await Permission.storage.request().isGranted) {
        final path = await FilePicker.platform
            .getDirectoryPath(dialogTitle: 'Pick Download Location');

        if (path != null) {
          final downloadPath = '$path/$fileName';

          return downloadPath;
        }
      }
    }

    return null;
  }
}
