import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/firebase/master_control_model.dart';
import 'package:kisan_lite/helpers/basic_helpers.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/helper/slider_navigation.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:kisan_lite/model/top_adds.dart';
import 'package:kisan_lite/screens/multi_event/pavilion_products_companies_screen.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';
import 'package:provider/provider.dart';

import '../../helpers/device_size/size_config.dart';
import '../../helpers/multi_event/kisan_register/helper/constants.dart';
import '../../helpers/multi_event/kisan_register/kisan_register.dart';
import '../../helpers/multi_event/kisan_register/model/get_pavilions_response.dart';
import '../../helpers/navigation_helpers.dart';
import '../pdf_viewer.dart';

class EventPavilionsScreen extends StatefulWidget {
  const EventPavilionsScreen({super.key});

  @override
  State<EventPavilionsScreen> createState() => _EventPavilionsScreenState();
}

class _EventPavilionsScreenState extends State<EventPavilionsScreen> {
  bool isLoading = true;

  List<PavilionsList> _pavilions = [];

  List<Records> _catalogueAds = [];

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    _pavilions = await KisanEvent.getPavilions();

    _catalogueAds = await KisanEvent.getAdsForExhCatalogue();

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () async {
            pop(context);
          },
        ),
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              translate('catalog'),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 17,
              ),
            ),
            pavilionProductCount != null && pavilionCompanyCount != null
                ? Text(
                    '$pavilionProductCount Products | $pavilionCompanyCount Companies',
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                    ),
                  )
                : const SizedBox(),
          ],
        ),
        actions: [
          layoutlink != null && layoutlink != ""
              ? Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: GestureDetector(
                    onTap: () {
                      push(
                        context,
                        PdfViewer(url: layoutlink!),
                      );
                    },
                    child: const Icon(
                      Icons.map_outlined,
                      color: Colors.grey,
                      size: 30,
                    ),
                  ),
                )
              : const SizedBox(
                  height: 1,
                )
        ],
        centerTitle: false,
        elevation: 0,
        foregroundColor: black,
      ),
      body: !isLoading
          ? Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: defaultPadding,
                      top: defaultPadding / 2,
                    ),
                    child: Text(
                      "${kEventDetailsResponse!.data!.eventDetails![0].title} > ${'catalog'.tr()}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ),
                _catalogueAds.isNotEmpty
                    ? CatalogueAdSlider(_catalogueAds)
                    : const SizedBox(),
                const Gap(defaultPadding / 2),
                Expanded(
                  child: Container(
                    color: faintGreen,
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: defaultPadding,
                              top: defaultPadding / 2,
                            ),
                            child: Text(
                              translate('select_a_pavilion'),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[700],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GridView.count(
                            crossAxisCount: _pCount,
                            mainAxisSpacing: defaultPadding / 2,
                            crossAxisSpacing: defaultPadding / 2,
                            padding: const EdgeInsets.all(defaultPadding),
                            children: _pavilions
                                .map((e) => _PavTile(pav: e))
                                .toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            )
          : const CentralProgressIndicator(),
    );
  }
}

class CatalogueAdSlider extends StatefulWidget {
  const CatalogueAdSlider(
    this.catalogueAds, {
    super.key,
  });

  final List<Records> catalogueAds;

  @override
  State<CatalogueAdSlider> createState() => _CatalogueAdSliderState();
}

class _CatalogueAdSliderState extends State<CatalogueAdSlider> {
  final CarouselSliderController controller = CarouselSliderController();

  int current = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Gap(defaultPadding / 2),
        Consumer<MasterControlModel>(
          builder: (context, value, child) {
            return CarouselSlider(
              carouselController: controller,
              items: widget.catalogueAds.map(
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
                viewportFraction: 1,
                autoPlay: true,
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
          visible: widget.catalogueAds.length > 1,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: widget.catalogueAds.asMap().entries.map(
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

int get _pCount {
  if (SizeConfig.isMobile) {
    return 2;
  } else if (SizeConfig.isTablet) {
    return 3;
  } else {
    return 4;
  }
}

class _PavTile extends StatelessWidget {
  const _PavTile({
    required this.pav,
  });

  final PavilionsList pav;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        push(
          context,
          PavilionProductsCompaniesScreen(
            pavilionCode: pav.code!,
            pavilionId: pav.id!,
            title: pav.name!,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(defaultBorderRadius),
          boxShadow: const [
            BoxShadow(
              color: Colors.black38,
              blurRadius: 2,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(defaultBorderRadius),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  alignment: Alignment.center,
                  color: white,
                  child: Image.network(pav.imageUrl!),
                ),
              ),
              Container(
                width: double.maxFinite,
                alignment: Alignment.center,
                color: strToColor(pav.themeColor!),
                child: Text(
                  pav.name!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: white,
                    fontWeight: FontWeight.bold,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
