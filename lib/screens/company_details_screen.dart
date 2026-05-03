import 'dart:developer';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kisan_lite/apis/apis.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/firebase/master_control_model.dart';
import 'package:kisan_lite/helpers/color_helpers.dart';
import 'package:kisan_lite/helpers/device_size/size_config.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/helper/master_buy_btn_controller.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/kisan_register.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/helpers/pop_ups.dart';
import 'package:kisan_lite/screens/multi_event/buy_tickets_screen.dart';
import 'package:kisan_lite/screens/multi_event/my_tickets_screen.dart';
import 'package:kisan_lite/screens/pdf_viewer.dart';

import 'package:kisan_lite/widgets/central_progress_indicator.dart';
import 'package:kisan_lite/widgets/subtitle_text.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'package:sn_progress_dialog/progress_dialog.dart';
import 'package:url_launcher/url_launcher.dart';

import '../helpers/basic_helpers.dart';
import '../helpers/logger.dart';
import '../helpers/multi_event/kisan_register/helper/constants.dart';
import '../helpers/multi_event/kisan_register/providers/event_details_provider.dart';
import '../helpers/prefs_util.dart';
import '../localisation/languages.dart';
import '../model/company_details_response.dart';
import '../providers/call_history_provider.dart';
import '../providers/companies_provider.dart';
import '../providers/homescreen_provider.dart';
import '../providers/shortlisted_provider.dart';
import '../routers/router.dart';
import '../widgets/collapsed_pannel.dart';
import '../widgets/product_tile.dart';
import '../widgets/representative_online_widget.dart';

import 'image_view_screen.dart';
import 'multi_event/free_ticket_form.dart';
import 'multi_event/invite_detail_screen.dart';
import 'multi_event/meeting_invitation.dart';
import 'multi_event/pending_invite_list.dart';
import 'multi_event/ticket_detail_screen.dart';
import 'multi_event/ticket_form.dart';
import 'product_details_screen.dart';

class CompanyDetailsScreen extends StatefulWidget {
  const CompanyDetailsScreen({
    super.key,
    required this.companyId,
  });

  final int companyId;

  static Page page({LocalKey? key, required int cId}) =>
      MaterialPage(child: CompanyDetailsScreen(companyId: cId), key: key);

  @override
  State<CompanyDetailsScreen> createState() => _CompanyDetailsScreenState();
}

class _CompanyDetailsScreenState extends State<CompanyDetailsScreen>
    with SingleTickerProviderStateMixin {
  bool isLoading = true;

  bool? showMeetingForm;

  bool _isChecked = false;

  bool isShowMeetingPopup = false;

  CompanyDetails get selectedCompany {
    return context.read<CompaniesProvider>().selectedCompany!;
  }

  late TabController _tabController;

  late ScrollController _scrollController;

  final PanelController _panelController = PanelController();

  bool liked = false;

  Future<void> likeButtonClicked() async {
    setState(() {
      liked = !liked;
    });
    final likedOperation = await context
        .read<CompaniesProvider>()
        .likeDislikeCompany(
            context.read<HomeScreenProvider>().profile!.userProfile!.user!);
    if (!likedOperation) {
      if (!mounted) return;
      snak(context, 'Something went wrong');
    } else {
      if (!mounted) return;
      context.read<ShortlistedProvider>().refreshCompanies();
    }
  }

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    _scrollController = ScrollController();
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
    try {
      await context
          .read<CompaniesProvider>()
          .getCompanyDetails(widget.companyId);
    } catch (e, s) {
      setState(() {
        isLoading = false;
      });
      logger.e(
        '[company_details_screen.dart > _get()] Get company details failed $e\n$s',
      );
    }

    kCompanyId = widget.companyId;

    if (!mounted) return;
    try {
      await context
          .read<CompaniesProvider>()
          .getRepresentatives(widget.companyId);
    } catch (e, s) {
      setState(() {
        isLoading = false;
      });
      logger.e(
          '[company_details_screen.dart > _get()] Get representatives failed $e\n$s');
    }
    try {
      await companyVisited();
    } catch (e, s) {
      setState(() {
        isLoading = false;
      });
      logger.e(
          '[company_details_screen.dart > _get()] Company visited failed $e\n$s');
    }

    liked = selectedCompany.liked ?? false;

    setState(() {
      isLoading = false;
    });
  }

  Future<void> companyVisited() async {
    try {
      await context.read<CompaniesProvider>().companyVisited(
            companyId: widget.companyId,
            userId:
                context.read<HomeScreenProvider>().profile!.userProfile!.user!,
          );
    } catch (e) {
      log('Company visted Error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: !isLoading ? colorAccordingToBg(companyColor) : white,
          ),
          onPressed: () {
            pop(context);
          },
        ),
        title: Text('Company Details',
            style: TextStyle(
              color: !isLoading ? colorAccordingToBg(companyColor) : white,
            )),
        backgroundColor: !isLoading ? companyColor : null,
      ),
      body: !isLoading
          ? SafeArea(
              child: SlidingUpPanel(
                backdropEnabled: true,
                backdropOpacity: 0.7,
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30)),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 1,
                    color: Colors.black26,
                  ),
                ],
                controller: _panelController,
                panel: RepresetativesOnlineWIdget(
                  companyId: widget.companyId,
                  productName: null,
                  companyname: selectedCompany.brandname ?? '',
                  productId: null,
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
                body: NestedScrollView(
                  controller: _scrollController,
                  floatHeaderSlivers: true,
                  headerSliverBuilder:
                      (BuildContext context, bool innerBoxIsScrolled) {
                    return [
                      SliverToBoxAdapter(
                        child: Container(
                          constraints: const BoxConstraints(maxHeight: 300),
                          child: selectedCompany.bigthumbUrl != null &&
                                  selectedCompany.bigthumbUrl != 'null' &&
                                  selectedCompany.bigthumbUrl!.isNotEmpty
                              ? Image.network(
                                  selectedCompany.bigthumbUrl!,
                                  fit: BoxFit.cover,
                                )
                              : assetList().isNotEmpty
                                  ? CarouselSlider(
                                      items: assetList(),
                                      options: CarouselOptions(
                                        viewportFraction: 1,
                                        autoPlay: true,
                                      ))
                                  : Image.asset(
                                      'assets/images/cover_placeholder.png',
                                      fit: BoxFit.cover,
                                    ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Container(
                          padding: const EdgeInsets.all(defaultPadding),
                          color: companyColor,
                          width: double.infinity,
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius:
                                    BorderRadius.circular(defaultBorderRadius),
                                child: Container(
                                  height: 100,
                                  width: 100,
                                  decoration: const BoxDecoration(color: white),
                                  child: selectedCompany.imageBigthumbUrl !=
                                              null &&
                                          selectedCompany.imageBigthumbUrl !=
                                              'null' &&
                                          selectedCompany
                                              .imageBigthumbUrl!.isNotEmpty
                                      ? Image.network(
                                          selectedCompany.imageBigthumbUrl!,
                                          frameBuilder: (context, child, frame,
                                              wasSynchronouslyLoaded) {
                                            if (wasSynchronouslyLoaded) {
                                              return child;
                                            }
                                            return AnimatedOpacity(
                                              opacity: frame == null ? 0 : 1,
                                              duration:
                                                  const Duration(seconds: 1),
                                              curve: Curves.easeOut,
                                              child: child,
                                            );
                                          },
                                          loadingBuilder: (context, child,
                                              loadingProgress) {
                                            if (loadingProgress == null) {
                                              return child;
                                            }
                                            return Center(
                                              child: Image.asset(
                                                'assets/images/defaultprofileorganization.jpg',
                                                fit: BoxFit.fitWidth,
                                              ),
                                            );
                                          },
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Image.asset(
                                            'assets/images/defaultprofileorganization.jpg',
                                            fit: BoxFit.fitWidth,
                                          ),
                                        )
                                      : Image.asset(
                                          'assets/images/defaultprofileorganization.jpg',
                                          fit: BoxFit.fitWidth,
                                        ),
                                ),
                              ),
                              const SizedBox(width: defaultPadding),
                              Expanded(
                                child: Text(
                                  selectedCompany.organisationName ??
                                      (selectedCompany.brandname ?? ''),
                                  style: TextStyle(
                                    color: colorAccordingToBg(companyColor),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Container(
                          color: companyColor,
                          child: TabBar(
                              controller: _tabController,
                              labelStyle: GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold),
                              unselectedLabelStyle: GoogleFonts.poppins(
                                  fontWeight: FontWeight.normal),
                              unselectedLabelColor:
                                  colorAccordingToBg(companyColor)
                                      .withValues(alpha: 0.5),
                              labelColor: colorAccordingToBg(companyColor),
                              indicatorColor: colorAccordingToBg(companyColor),
                              tabs: [
                                Tab(text: "about".tr()),
                                Tab(text: "products".tr()),
                                Tab(text: "videos".tr()),
                              ]),
                        ),
                      ),
                    ];
                  },
                  body: Container(
                    padding: const EdgeInsets.all(defaultPadding),

                    //Add this to give height
                    // height: MediaQuery.of(context).size.height,
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _aboutBody(),
                        _productsBody(),
                        _videosBody(),
                      ],
                    ),
                  ),
                ),
              ),
            )
          : const CentralProgressIndicator(),
    );
  }

  Future<void> _callbackRequestClicked() async {
    _panelController.close();
    final sent = await context.read<CompaniesProvider>().sendCallbackRequest(
        companyId: widget.companyId,
        productId: null,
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

    for (final asset in selectedCompany.assets ?? <Assets>[]) {
      late Widget w;

      if (asset.mediaType == 'youtubevideo') {
        w = InkWell(
          onTap: () async {
            if (asset.mediaUrl != null) {
              if (!await launchUrl(Uri.parse(asset.mediaUrl!),
                  mode: LaunchMode.externalApplication)) {
                throw Exception('Could not launch ');
              }
              // launchUrl(Uri.parse(asset.mediaUrl!));
            }
          },
          child: SizedBox(
            width: double.maxFinite,
            child: FittedBox(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  asset.bigthumbUrl != null &&
                          asset.bigthumbUrl != 'null' &&
                          asset.bigthumbUrl!.isNotEmpty
                      ? Image.network(
                          asset.bigthumbUrl!,
                          fit: BoxFit.contain,
                        )
                      : Image.asset(
                          'assets/images/defaultprofileorganization.jpg',
                          fit: BoxFit.contain,
                        ),
                  Icon(
                    Icons.play_circle,
                    size: 50,
                    color: white.withValues(alpha: 0.5),
                  ),
                ],
              ),
            ),
          ),
        );
      } else {
        w = InkWell(
          onTap: () {
            push(
                context,
                ImageViewScreen(
                  imageUrl: asset.mediaUrl ?? '',
                ));
          },
          child: asset.bigthumbUrl != null &&
                  asset.bigthumbUrl != 'null' &&
                  asset.bigthumbUrl!.isNotEmpty
              ? Image.network(
                  asset.bigthumbUrl!,
                  fit: BoxFit.contain,
                )
              : Image.asset(
                  'assets/images/defaultprofileorganization.jpg',
                  fit: BoxFit.contain,
                ),
        );
      }

      assetsList.add(w);
    }

    return assetsList;
  }

  // ignore: unused_element
  Widget _tabSection(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            color: companyColor,
            child: TabBar(
                unselectedLabelColor: white.withValues(alpha: 0.5),
                labelColor: white,
                indicatorColor: white,
                tabs: const [
                  Tab(text: "About"),
                  Tab(text: "Products"),
                  Tab(text: "Videos"),
                ]),
          ),
          Container(
            padding: const EdgeInsets.all(defaultPadding),
            //Add this to give height
            // height: MediaQuery.of(context).size.height,
            child: TabBarView(
              children: [
                _aboutBody(),
                _productsBody(),
                _videosBody(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _aboutBody() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if ((selectedCompany.allowMeetingRequest ?? false) &&
              ((selectedCompany.eventMeetingRequestStatus == 1006 ||
                  selectedCompany.eventMeetingRequestStatus == 1004)))
            Visibility(
              visible: isEventDetailsJourney && !isFromHomescreen,
              child: Consumer<MasterControlModel>(
                builder: (context, masterControlModel, _) {
                  return InkWell(
                    onTap: () => _sendMeetingRequestClicked(
                        masterControlModel.showMeetingRequestForm),
                    child: SizedBox(
                      height: 150,
                      child: Image.asset(
                          'assets/images/meeting_request/send_meet_request.gif'),
                    ),
                  );
                },
              ),
            ),
          if ((selectedCompany.allowMeetingRequest ?? false) &&
              (selectedCompany.eventMeetingRequestStatus == 1005))
            Visibility(
              visible: isEventDetailsJourney && !isFromHomescreen,
              child: Container(
                decoration: BoxDecoration(
                    color: const Color(0xffFC8A44),
                    borderRadius: BorderRadius.circular(11),
                    image: const DecorationImage(
                      image: AssetImage(
                          'assets/images/meeting_request/orange_rect.png'),
                      alignment: Alignment.centerRight,
                    )),
                child: Padding(
                  padding: const EdgeInsets.all(defaultPadding),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Meeting Request Sent",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                      const Gap(defaultPadding),
                      SvgPicture.asset(
                        'assets/images/meeting_request/check_circle.svg',
                        height: 30,
                        width: 30,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          HtmlWidget(selectedCompany.about ?? ''),
          if (assetList().isNotEmpty) const Gap(defaultPadding),
          if (assetList().isNotEmpty)
            Padding(
                padding: const EdgeInsets.only(bottom: defaultPadding / 2),
                child: SubtitleText.grey('media'.tr())),
          if (assetList().isNotEmpty)
            SizedBox(
              height: 100,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index) {
                  final asset = assetList()[index];
                  return Container(
                    margin: const EdgeInsets.all(1),
                    decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(defaultBorderRadius),
                        boxShadow: const [
                          BoxShadow(color: Colors.black26, blurRadius: 1),
                        ]),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(defaultBorderRadius),
                      child: Container(
                        height: 100,
                        width: 100,
                        color: white,
                        child: asset,
                      ),
                    ),
                  );
                },
                itemCount: assetList().length,
                separatorBuilder: (BuildContext context, int index) {
                  return const SizedBox(width: defaultPadding);
                },
              ),
            ),
          if (assetList().isNotEmpty)
            const SizedBox(
              height: defaultPadding,
            ),
          if ((selectedCompany.brouchers ?? []).isNotEmpty)
            SubtitleText.grey('Broucher'.tr()),
          if ((selectedCompany.brouchers ?? []).isNotEmpty)
            Column(
              children: (selectedCompany.brouchers ?? <Assets>[])
                  .map((e) => _BrocureContainer(
                        asset: e,
                      ))
                  .toList(),
            ),
          if ((selectedCompany.brouchers ?? []).isNotEmpty)
            const SizedBox(height: 150)
        ],
      ),
    );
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

  int get _cCount {
    if (SizeConfig.isMobile) {
      return 1;
    } else if (SizeConfig.isTablet) {
      return 2;
    } else {
      return 3;
    }
  }

  double mainExtent(double width) {
    double withoutPadding = width - (defaultPadding * 3);
    double imgSize = withoutPadding / 2;

    const bottomSection = 72;

    return imgSize + bottomSection;
  }

  Widget _productsBody() {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 200),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _pCount,
        mainAxisSpacing: defaultPadding,
        crossAxisSpacing: defaultPadding,
        mainAxisExtent: mainExtent(MediaQuery.of(context).size.width),
      ),
      itemCount: (selectedCompany.products ?? []).length,
      itemBuilder: (cont, index) {
        final p = (selectedCompany.products ?? [])[index];

        return NewProductTile(
          productName: p.titleEnglish ?? '',
          companyName: p.brandname ?? '',
          image: p.bigthumbUrl ?? '',
          onTap: () {
            push(context, ProductDetailsScreen(productId: p.id!));
          },
        );
      },
    );
  }

  Widget _videosBody() {
    if ((selectedCompany.video ?? []).isEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const Gap(defaultPadding * 3),
          Text(
            'no_company_videos'.tr(),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: companyColor,
              fontWeight: FontWeight.bold,
              fontSize: 30,
            ),
          ),
        ],
      );
    } else {
      return GridView.count(
        crossAxisCount: _cCount,
        childAspectRatio: 16 / 9,
        mainAxisSpacing: defaultPadding,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 200),
        shrinkWrap: true,
        children: (selectedCompany.video ?? [])
            .map(
              (e) => InkWell(
                onTap: () async {
                  if (e.mediaUrl != null) {
                    if (!await launchUrl(Uri.parse(e.mediaUrl!),
                        mode: LaunchMode.externalApplication)) {
                      throw Exception('Could not launch ');
                    }
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(defaultBorderRadius),
                      boxShadow: const [
                        BoxShadow(blurRadius: 2, color: Colors.black26)
                      ]),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(defaultBorderRadius),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        if (e.bigthumbUrl != null)
                          SizedBox.expand(
                            child: Image.network(
                              e.bigthumbUrl!,
                              fit: BoxFit.fitWidth,
                            ),
                          ),
                        Icon(
                          Icons.play_circle,
                          size: 50,
                          color: white.withValues(alpha: 0.5),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      );
    }
  }

  Color get companyColor {
    if ((selectedCompany.imageMaxColor ?? '').isEmpty) {
      return green;
    }
    try {
      final color = int.parse(
          '0xFF${selectedCompany.imageMaxColor!.replaceAll('#', '')}');

      return Color(color);
    } catch (e) {
      return green;
    }
  }

  Future<void> meetingFlowFunc(
      bool? showMeetingRequestForm, ProgressDialog pd) async {
    await context.read<EventDetailsProvider>().getEventMyTickets(kEventId);

    if (!mounted) return;
    // If has invite tickets
    if (context.read<EventDetailsProvider>().noOfPendingInvitation > 0) {
      pd.close();
      if (await KisanEvent.hasAcceptedInvite()) {
        await _initMeetingRequest(showMeetingRequestForm);
      } else {
        if (!mounted) return;
        // Not accepted invite but if has tickets purchased or assigned to self
        if (context.read<EventDetailsProvider>().noOfTicketsBoughtByMe > 0 ||
            context.read<EventDetailsProvider>().noOfTicketAssignedForMe > 0) {
          if (context.read<EventDetailsProvider>().noOfTicketAssignedForMe >
              0) {
            // meetingFlowFuncResult = true;
            await _initMeetingRequest(showMeetingRequestForm);
            return;
          }
          // Not accepted invite
          await showTypedDialog(DialogType.invite) ?? false;
          return;
        }
        // Not accepted invite
        await showTypedDialog(DialogType.invite) ?? false;
      }
      // No invites but has purchased tickets or assgined to self
    } else if (context.read<EventDetailsProvider>().noOfTicketsBoughtByMe > 0 ||
        context.read<EventDetailsProvider>().noOfTicketAssignedForMe > 0) {
      pd.close();
      if (context.read<EventDetailsProvider>().noOfTicketAssignedForMe > 0) {
        // meetingFlowFuncResult = true;
        await _initMeetingRequest(showMeetingRequestForm);
      } else {
        // if purchased & unassigned tickets
        if (context.read<EventDetailsProvider>().noOfUnassignedTickets > 0) {
          /* meetingFlowFuncResult = */
          await showTypedDialog(DialogType.assign) ?? false;
        } else {
          // if no tickets purchased
          await showTypedDialog(DialogType.buy) ?? false;
        }
      }
      // has no purchased & assigned tickets
    } else {
      pd.close();
      await showTypedDialog(DialogType.buy) ?? false;
    }
  }

  Future<void> _sendMeetingRequestClicked(bool? showMeetingRequestForm) async {
    ProgressDialog pd = ProgressDialog(context: context);

    pd.show(msg: 'Loading...');

    try {
      await meetingFlowFunc(
        showMeetingRequestForm,
        pd,
      );
      pd.close();
    } catch (e, s) {
      if (!mounted) return;
      snak(context, translate('something_went_wrong'));
      pd.close();
      logger.e(
        'Meeting request api error',
        error: e,
        stackTrace: s,
      );
    }
  }

  Future<void> _initMeetingRequest(bool? showMeetingRequestForm) async {
    showMeetingForm = showMeetingRequestForm!;

    if (showMeetingForm == null) {
      snak(context, 'error');
    } else {
      bool? reload;

      isShowMeetingPopup =
          PrefsUtil.prefs.getBool('showCustomMeetingPopupFromPrefs') ??
              !_isChecked;

      if (showMeetingForm ?? false) {
        reload = await push(
            context, SendMeetingInvitation(companyId: widget.companyId));

        if (reload ?? false) {
          setState(() {
            isLoading = true;
          });

          _init();
        }
      } else {
        if (isShowMeetingPopup) {
          reload = await showMeetingPopup();
        } else {
          reload = true;
        }

        if (reload ?? false) {
          if (!mounted) return;
          final msg =
              await context.read<CompaniesProvider>().sendMeetingRequest(
                    companyId: widget.companyId,
                    productId: widget.companyId,
                    userId: context
                        .read<HomeScreenProvider>()
                        .profile!
                        .userProfile!
                        .user!,
                  );
          if (msg == null) {
            if (!mounted) return;
            snak(context, 'Failed to send Meeting Request');
          } else {
            if (msg == 'User Activity added') {
              if (!mounted) return;
              snak(context, msg);

              setState(() {
                isLoading = true;
              });

              _init();
            } else {
              if (!mounted) return;
              snak(context, msg);
            }
          }
        }
      }
    }
  }

  Future<bool?> showMeetingPopup() async {
    return await showDialog<bool?>(
      context: context,
      builder: (builderContext) {
        return StatefulBuilder(
          builder: (ctx, setState) {
            return SimpleDialog(
              alignment: Alignment.center,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(defaultBorderRadius)),
              children: [
                Stack(
                  children: [
                    Container(
                      width: SizeConfig.width,
                      padding: const EdgeInsets.symmetric(
                        vertical: defaultPadding,
                        horizontal: defaultPadding / 2,
                      ),
                      child: Column(
                        children: [
                          const Gap(defaultPadding / 2),
                          Text(
                            translate('contactPopUpInfo'),
                            textAlign: TextAlign.center,
                            style: const TextStyle(),
                          ),
                          const Gap(defaultPadding),
                          Text(
                            selectedCompany.organisationName ??
                                selectedCompany.brandname ??
                                '',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const Gap(defaultPadding),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              TextButton(
                                onPressed: () {
                                  pop(ctx);
                                },
                                style: TextButton.styleFrom(
                                  foregroundColor: grey,
                                ),
                                child: Text(
                                  translate('cancel'),
                                  style: const TextStyle(
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () async {
                                  isShowMeetingPopup = await PrefsUtil.prefs
                                      .setBool(
                                          'showCustomMeetingPopupFromPrefs',
                                          !_isChecked);

                                  if (!mounted) return;
                                  pop(context, true);
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: green,
                                      borderRadius: BorderRadius.circular(20)),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: defaultPadding / 2,
                                      vertical: defaultPadding / 2),
                                  child: Text(
                                    translate('continue'),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Gap(defaultPadding),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Checkbox(
                                value: _isChecked,
                                onChanged: (value) async {
                                  setState(() {
                                    _isChecked = value!;
                                  });
                                },
                              ),
                              Text(
                                translate('do_not_show_this_message_again'),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 5,
                      child: InkWell(
                        onTap: () {
                          pop(ctx);
                        },
                        child: const Padding(
                          padding: EdgeInsets.all(defaultPadding / 4),
                          child: Icon(
                            Icons.cancel_rounded,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
    ).then((value) {
      _isChecked = false;
      return false;
    });
  }

  Future<bool?> showTypedDialog(DialogType dialogType) async {
    return await showDialog<bool?>(
      context: context,
      builder: (BuildContext context) {
        return dialogType == DialogType.invite
            ? inviteDialogFlow()
            : dialogType == DialogType.assign
                ? assignDialogFlow()
                : dialogType == DialogType.buy
                    ? buyDialogFlow()
                    : const SizedBox();
      },
    );
  }

  Widget inviteDialogFlow() {
    return SimpleDialog(
      contentPadding: const EdgeInsets.only(
        bottom: defaultPadding * 2,
      ),
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: defaultPadding,
                right: defaultPadding,
                top: defaultPadding * 2,
              ),
              child: Column(
                children: [
                  Text(
                    translate('unaccepted_invite_dialog'),
                    textAlign: TextAlign.center,
                  ),
                  const Gap(defaultPadding * 2),
                  FilledButton(
                    onPressed: () async {
                      pop(context);

                      if (context
                              .read<EventDetailsProvider>()
                              .noOfPendingInvitation >
                          1) {
                        push(context, const PendingInviteList());
                      } else {
                        final t = await KisanEvent.getEventPendingInvitations();

                        if (!mounted) return;
                        push(
                            context,
                            InviteDetailScreen(
                              inviteTicket: t.first.invites[0],
                              eventDetails: t.first.eventDetails,
                            ));
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      fixedSize: Size.fromWidth(SizeConfig.width / 2),
                    ),
                    child: Text(
                      context
                                  .read<EventDetailsProvider>()
                                  .noOfPendingInvitation >
                              1
                          ? translate('open')
                          : translate('view'),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 5,
              right: 5,
              child: InkWell(
                onTap: () {
                  pop(context, false);
                },
                child: const Padding(
                  padding: EdgeInsets.all(defaultPadding / 4),
                  child: Icon(
                    Icons.cancel_rounded,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget assignDialogFlow() {
    return SimpleDialog(
      contentPadding: const EdgeInsets.only(
        bottom: defaultPadding * 2,
      ),
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: defaultPadding,
                right: defaultPadding,
                top: defaultPadding * 2,
              ),
              child: Column(
                children: [
                  Text(
                    translate('unassigned_ticket_dialog'),
                    textAlign: TextAlign.center,
                  ),
                  const Gap(defaultPadding * 2),
                  FilledButton(
                    onPressed: () async {
                      pop(context);

                      if (context
                              .read<HomeScreenProvider>()
                              .noOfUnassignedTickets >
                          1) {
                        push(context, const MyTicketsScreen());
                      } else {
                        final t = await KisanEvent.getAllUnassignedMyTickets();

                        if (!mounted) return;
                        push(
                          context,
                          TicketForm(
                            ticketList: t!.first.tickets!,
                            currentTicket: t.first.tickets![0],
                            currentTicketIndex: t.first.tickets!.indexOf(
                              t.first.tickets![0],
                            ),
                          ),
                        );
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      fixedSize: Size.fromWidth(SizeConfig.width / 2),
                    ),
                    child: Text(translate('assign_btn_text')),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 5,
              right: 5,
              child: InkWell(
                onTap: () {
                  pop(context, false);
                },
                child: const Padding(
                  padding: EdgeInsets.all(defaultPadding / 4),
                  child: Icon(
                    Icons.cancel_rounded,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget buyDialogFlow() {
    return SimpleDialog(
      contentPadding: const EdgeInsets.only(
        bottom: defaultPadding * 2,
      ),
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: defaultPadding,
                right: defaultPadding,
                top: defaultPadding * 2,
              ),
              child: Column(
                children: [
                  Text(
                    BuyButtonMasterController.showBuyButton
                        ? translate('buy_ticket_dialog')
                        : BuyButtonMasterController.showRegisterFreeButton
                            ? 'To send meeting request at you must be registered for the event.\nRegister below to send meeting request'
                            : '',
                    textAlign: TextAlign.center,
                  ),
                  const Gap(defaultPadding * 2),
                  FilledButton(
                    onPressed: () async {
                      pop(context);

                      if (BuyButtonMasterController.showBuyButton) {
                        push(context, const BuyTicketsScreen());
                      } else if (BuyButtonMasterController
                          .showRegisterFreeButton) {
                        if (KisanEvent.registrationFieldList.isNotEmpty) {
                          final colorPrimary = strToColor(
                              KisanEvent.eventDetails.eventPrimaryColor!);
                          final colorSecondary = strToColor(
                              KisanEvent.eventDetails.eventSecondaryColor!);

                          push(
                              context,
                              FreeTicketForm(
                                darkColor: colorPrimary,
                                lightColor: colorSecondary,
                              ));
                        } else {
                          ProgressDialog pd = ProgressDialog(context: context);

                          pd.show(msg: 'Generating ticket...');

                          try {
                            final ticket = await KisanEvent.getFreeTicket();

                            if (!mounted) return;
                            context.read<HomeScreenProvider>().getAppStart();

                            pd.close();

                            push(
                                context,
                                TicketDetailScreen.single(
                                  ticket: ticket,
                                  showConfettie: true,
                                ));
                          } catch (e, s) {
                            snak(context, translate('something_went_wrong'));
                            pd.close();
                            logger.e(
                              'Free ticket error',
                              error: e,
                              stackTrace: s,
                            );
                          }
                        }
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      fixedSize: Size.fromWidth(SizeConfig.width / 2),
                    ),
                    child: BuyButtonMasterController.showBuyButton
                        ? Text(translate('buy'))
                        : BuyButtonMasterController.showRegisterFreeButton
                            ? const Text('Register Now')
                            : const Text(''),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 5,
              right: 5,
              child: InkWell(
                onTap: () {
                  pop(context, false);
                },
                child: const Padding(
                  padding: EdgeInsets.all(defaultPadding / 4),
                  child: Icon(
                    Icons.cancel_rounded,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

enum DialogType {
  buy,
  assign,
  invite,
}

enum EventType {
  free,
  paid,
}

class _BrocureContainer extends StatelessWidget {
  const _BrocureContainer({
    required this.asset,
  });

  final Assets asset;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        if (asset.mediaUrl != null) {
          if (kIsWeb) {
            if (asset.mediaUrl != null) {
              if (!await launchUrl(Uri.parse(asset.mediaUrl!),
                  mode: LaunchMode.externalApplication)) {
                throw Exception('Could not launch ');
              }
            }
          } else {
            push(
              context,
              PdfViewer(url: asset.mediaUrl!),
            );
          }
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(
            vertical: defaultPadding / 2, horizontal: 1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(defaultBorderRadius),
          boxShadow: const [
            BoxShadow(
              blurRadius: 1,
              color: Colors.black26,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(defaultBorderRadius),
          child: Container(
            color: white,
            width: double.maxFinite,
            // constraints: BoxConstraints(maxWidth: Tablet.maxWidth),
            child: Row(
              children: [
                if (asset.bigthumbUrl != null)
                  Image.network(
                    asset.bigthumbUrl!,
                    height: 100,
                    width: 100,
                    fit: BoxFit.cover,
                  ),
                const SizedBox(width: defaultPadding / 2),
                Expanded(
                    child: Text(
                  asset.title ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12),
                )),
                IconButton(
                  icon: const Icon(
                    Icons.picture_as_pdf,
                  ),
                  onPressed: () async {
                    if (kIsWeb) {
                      if (asset.mediaUrl != null) {
                        if (!await launchUrl(Uri.parse(asset.mediaUrl!),
                            mode: LaunchMode.externalApplication)) {
                          throw Exception('Could not launch ');
                        }
                      }
                    } else {
                      push(context, PdfViewer(url: asset.mediaUrl!));
                    }
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.download),
                  onPressed: () async {
                    if (!kIsWeb &&
                        defaultTargetPlatform != TargetPlatform.iOS) {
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
                      if (!await launchUrl(Uri.parse(asset.mediaUrl!),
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
