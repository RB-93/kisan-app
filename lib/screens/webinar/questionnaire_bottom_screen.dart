import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/device_size/size_config.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/model/webinar.dart';
import 'package:kisan_lite/providers/webinar_provider.dart';
import 'package:kisan_lite/screens/webinar/questionnaire_widget.dart';
import 'package:provider/provider.dart';

import '../../helpers/pop_ups.dart';
import '../../providers/homescreen_provider.dart';
import '../../widgets/white_text.dart';

class QuestionnairesBottomSheet extends StatefulWidget {
  const QuestionnairesBottomSheet({
    super.key,
    required this.webinarData,
  });

  final Webinar webinarData;

  @override
  State<QuestionnairesBottomSheet> createState() =>
      _QuestionnairesBottomSheetState();
}

class _QuestionnairesBottomSheetState extends State<QuestionnairesBottomSheet>
    with TickerProviderStateMixin {
  late AnimationController progressAnimationController;

  bool? loadAllCheckList = false;
  bool isLoading = true;
  List<Answer> optionsWithAnswers = [];
  bool allRequiredQues = false;

  bool registeredClicked = false;

  bool isEnabled = false;

  @override
  void initState() {
    progressAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )
      ..addListener(() {
        setState(() {});
      })
      ..repeat();

    progressAnimationController.forward();
    _get();
    super.initState();
  }

  @override
  void dispose() {
    progressAnimationController.dispose();
    super.dispose();
  }

  Future<void> _get() async {
    await context
        .read<WebinarProvider>()
        .getQueList(webinarId: widget.webinarData.id!);

    setState(() {
      isLoading = false;
    });

    if (!mounted) return;
    if (context.read<WebinarProvider>().queList.isNotEmpty) {
      isEnabled = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.96,
      builder: (context, scrollController) {
        return Stack(
          children: [
            Container(
              color: white,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: defaultPadding,
                      right: defaultPadding,
                      top: defaultPadding * 1.5,
                    ),
                    child: Column(
                      children: [
                        profileShareLabel(context),
                        const Gap(defaultPadding),
                        avtarWidget(context),
                        const Gap(defaultPadding),
                        const Divider(),
                        const Gap(defaultPadding),
                        isEnabled ? queListHeader() : const SizedBox.shrink(),
                        const Gap(defaultPadding),
                      ],
                    ),
                  ),
                  Expanded(
                    child: !isEnabled
                        ? const SizedBox.shrink()
                        : context.watch<WebinarProvider>().queList.isNotEmpty
                            ? Scrollbar(
                                radius: const Radius.circular(5),
                                thickness: 5,
                                child: ListView(
                                  primary: true,
                                  padding: const EdgeInsets.only(
                                    top: defaultPadding * 1.5,
                                    bottom: kToolbarHeight * 2.2,
                                  ),
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  children: [
                                    QuestionnaireWidget(
                                      questions: context
                                          .read<WebinarProvider>()
                                          .questions,
                                      answers: (value) {
                                        optionsWithAnswers = value;
                                      },
                                      validated: (val) {
                                        allRequiredQues = val;
                                      },
                                      registeredClicked: registeredClicked,
                                    ),
                                  ],
                                ),
                              )
                            : Center(
                                child: Text(
                                  'No Questionnaires found',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium,
                                ),
                              ),
                  ),
                ],
              ),
            ),
            Positioned(child: loaderWidget()),
            Positioned(
              right: 0,
              child: IconButton(
                onPressed: () => pop(context),
                icon: const Icon(Icons.close_rounded),
              ),
            ),
            Positioned(
              bottom: 0,
              child: BottomBar(
                onTap: () async {
                  if (isEnabled) {
                    if (allRequiredQues == false) {
                      snak(context, 'All required questions not answered');

                      setState(() {
                        registeredClicked = true;
                      });
                    } else if (optionsWithAnswers.isNotEmpty) {
                      pop(context, optionsWithAnswers);
                    }
                  }
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget loaderWidget() {
    return AnimatedOpacity(
      opacity: !isLoading ? 0 : 1,
      duration: Durations.extralong4,
      child: LinearProgressIndicator(
        value: progressAnimationController.value,
      ),
    );
  }

  Widget profileShareLabel(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          const TextSpan(
            text: 'Your mobile number and profile details\nmay be shared with ',
          ),
          TextSpan(
            text: '${widget.webinarData.organisationName}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          const TextSpan(text: '.'),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget queListHeader() {
    return const Text(
      'Please answer the following\nQuestions to register for this webinar.',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: green,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget avtarWidget(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 62,
          width: 62,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: const Color(0xffB7B7B7)),
            image: DecorationImage(
              image: context
                              .read<HomeScreenProvider>()
                              .profile!
                              .userProfile!
                              .imageUrl !=
                          null &&
                      context
                              .read<HomeScreenProvider>()
                              .profile!
                              .userProfile!
                              .imageUrl !=
                          ''
                  ? Image.network(context
                          .read<HomeScreenProvider>()
                          .profile!
                          .userProfile!
                          .imageUrl!)
                      .image
                  : Image.asset('assets/images/default_profile.png').image,
            ),
          ),
        ),
        const Gap(defaultPadding / 2),
        Image.asset(
          "assets/images/arrow.png",
          width: 20,
        ),
        const Gap(defaultPadding / 2),
        Container(
          height: 62,
          width: 62,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: const Color(0xffB7B7B7)),
            image: DecorationImage(
              image: context
                              .read<WebinarProvider>()
                              .webinarData!
                              .imageBigthumbUrl !=
                          null &&
                      context
                              .read<WebinarProvider>()
                              .webinarData!
                              .imageBigthumbUrl !=
                          ''
                  ? Image.network(context
                          .read<WebinarProvider>()
                          .webinarData!
                          .imageBigthumbUrl!)
                      .image
                  : Image.asset('assets/images/default_profile.png').image,
            ),
          ),
        ),
      ],
    );
  }
}

class BottomBar extends StatelessWidget {
  const BottomBar({
    super.key,
    required this.onTap,
  });

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: SizeConfig.width,
      height: kToolbarHeight * 2,
      color: faintGreen2,
      padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          freeOrPriceLabel(context),
          ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: green,
              fixedSize: const Size.fromHeight(65),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(defaultBorderRadius - 5),
              ),
            ),
            child: WText(!context.read<WebinarProvider>().isPaidWebinar
                ? 'Submit & Register'
                : 'Pay & Register'),
          ),
        ],
      ),
    );
  }

  Widget freeOrPriceLabel(BuildContext context) {
    return Text(
      !context.read<WebinarProvider>().isPaidWebinar
          ? 'FREE'
          : '₹ ${context.read<WebinarProvider>().webinarData!.price ?? '-'}',
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
    );
  }
}
