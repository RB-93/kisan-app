import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/providers/webinar_provider.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';
import 'package:provider/provider.dart';

import '../../localisation/languages.dart';

class WebinarFilterScreen extends StatefulWidget {
  const WebinarFilterScreen({super.key});

  @override
  State<WebinarFilterScreen> createState() => _WebinarFilterScreenState();
}

class _WebinarFilterScreenState extends State<WebinarFilterScreen> {
  bool isLoading = true;

  String language = "";
  String category = "";
  String minScheduledDate = "";
  String maxScheduledDate = "";

  var formatter = DateFormat('yyyy-MM-dd');

  int dateSelected = -1;
  List<String> dateTitle = ['Today', 'Tomorrow', 'This Week'];
  List<String> recencyDate = [];
  List<int> ids = [];
  List<String> langSelected = [];
  DateTime? nowTomorrow, nowLastDay;

  bool isFilterApplied = false;

  Future<void> setRecencySliderDates() async {
    DateTime findFirstDateOfTheWeek() {
      return DateTime.now()
          .subtract(Duration(days: DateTime.now().weekday - 1));
    }

    recencyDate.add(DateFormat.MMMEd()
        .format(DateTime.parse(
            DateFormat('yyyy-MM-dd').format(DateTime.now()).toString()))
        .toString());

    nowTomorrow = DateTime.now().add(const Duration(days: 1));

    recencyDate.add(DateFormat.MMMEd()
        .format(DateTime.parse(
            DateFormat('yyyy-MM-dd').format(nowTomorrow!).toString()))
        .toString());

    DateTime findLastDateOfTheWeek(DateTime dateTime) {
      return dateTime
          .add(Duration(days: DateTime.daysPerWeek - dateTime.weekday));
    }

    nowLastDay = findLastDateOfTheWeek(DateTime.now());

    recencyDate.add(
        "${DateFormat.MMMd().format(findFirstDateOfTheWeek())} - ${DateFormat.MMMd().format(findLastDateOfTheWeek(DateTime.now()))}");
  }

  Future<void> initTask() async {
    await context.read<WebinarProvider>().getEventFilters();
    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();

    setRecencySliderDates();
    initTask();
  }

  @override
  Widget build(BuildContext context) {
    return !isLoading
        ? WillPopScope(
            onWillPop: () async {
              pop(context);
              return true;
            },
            child: MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1)),
              child: Scaffold(
                backgroundColor: white,
                bottomNavigationBar: Container(
                  height: MediaQuery.of(context).size.height * 0.1,
                  decoration: BoxDecoration(
                    color: white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        offset: const Offset(0, -2),
                        spreadRadius: 2,
                        blurRadius: 2,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      TextButton(
                        onPressed: () {
                          setState(() {
                            ids.clear();
                            langSelected.clear();
                            dateSelected = -1;
                            minScheduledDate = "";
                            maxScheduledDate = "";
                          });
                        },
                        child: Text(
                          translate('clr_filter'),
                          style: GoogleFonts.poppins(
                            color: black,
                            fontSize: 16,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          language = "";
                          category = "";
                          language = langSelected.join(",");
                          category = ids.join(",");

                          if (language.isEmpty &&
                              category.isEmpty &&
                              minScheduledDate.isEmpty &&
                              maxScheduledDate.isEmpty) {
                            pop(context);
                          } else {
                            isFilterApplied = true;

                            var filters = {
                              'language': language,
                              'category': category,
                              'min_scheduled_date': minScheduledDate,
                              'max_scheduled_date': maxScheduledDate,
                              'is_filter_applied': isFilterApplied,
                            };

                            pop(context, filters);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFEE6C),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(defaultBorderRadius),
                          ),
                          fixedSize: const Size.fromHeight(60),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'APPLY',
                              style: GoogleFonts.poppins(
                                color: Colors.black87,
                                letterSpacing: 1,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            const Icon(
                              Icons.arrow_forward,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                appBar: AppBar(
                  leading: IconButton(
                    onPressed: () {
                      pop(context);
                    },
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  ),
                  title: Text(
                    'Refine result by',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      color: black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                body: SingleChildScrollView(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: defaultPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: defaultPadding),
                          child: Text(
                            'Webinars this week',
                            style: TextStyle(
                              fontSize: 16,
                              color: textColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Gap(defaultPadding / 2),
                        _buildChips(context),
                        const Gap(defaultPadding),
                        const Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: defaultPadding),
                          child: Text(
                            'Categories',
                            style: TextStyle(
                              fontSize: 16,
                              color: textColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Gap(defaultPadding / 2),
                        context
                                .read<WebinarProvider>()
                                .filterCategoryList
                                .isNotEmpty
                            ? Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: defaultPadding / 2),
                                child: GridView.count(
                                  crossAxisCount: 5,
                                  mainAxisSpacing: defaultPadding,
                                  shrinkWrap: true,
                                  physics: const ClampingScrollPhysics(),
                                  children: List.generate(
                                    context
                                        .read<WebinarProvider>()
                                        .filterCategoryList
                                        .length,
                                    (index) {
                                      return Column(
                                        children: [
                                          Card(
                                            clipBehavior: Clip.hardEdge,
                                            elevation: 0,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                              side: BorderSide(
                                                color: ids.contains(context
                                                        .read<WebinarProvider>()
                                                        .filterCategoryList[
                                                            index]
                                                        .cId)
                                                    ? green
                                                    : white,
                                                width: ids.contains(context
                                                        .read<WebinarProvider>()
                                                        .filterCategoryList[
                                                            index]
                                                        .cId)
                                                    ? 2
                                                    : 0,
                                              ),
                                            ),
                                            child: InkWell(
                                              onTap: () {
                                                setState(() {
                                                  if (context
                                                          .read<
                                                              WebinarProvider>()
                                                          .filterCategoryList[
                                                              index]
                                                          .eventCount >
                                                      0) {
                                                    if (ids.contains(context
                                                        .read<WebinarProvider>()
                                                        .filterCategoryList[
                                                            index]
                                                        .cId)) {
                                                      ids.remove(context
                                                          .read<
                                                              WebinarProvider>()
                                                          .filterCategoryList[
                                                              index]
                                                          .cId);
                                                    } else {
                                                      ids.add(context
                                                          .read<
                                                              WebinarProvider>()
                                                          .filterCategoryList[
                                                              index]
                                                          .cId);
                                                    }
                                                  }
                                                });
                                              },
                                              child: Container(
                                                height: 50,
                                                width: 50,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(4),
                                                  image: DecorationImage(
                                                    image: (context
                                                                .read<
                                                                    WebinarProvider>()
                                                                .filterCategoryList[
                                                                    index]
                                                                .cImageUrl ==
                                                            null
                                                        ? const AssetImage(
                                                            "assets/image/cover_placeholder.png")
                                                        : NetworkImage(context
                                                            .read<
                                                                WebinarProvider>()
                                                            .filterCategoryList[
                                                                index]
                                                            .cImageUrl!)) as ImageProvider<
                                                        Object>,
                                                    opacity: context
                                                                .read<
                                                                    WebinarProvider>()
                                                                .filterCategoryList[
                                                                    index]
                                                                .eventCount ==
                                                            0
                                                        ? 0.7
                                                        : 1,
                                                    fit: BoxFit.fill,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Text(
                                            context
                                                .read<WebinarProvider>()
                                                .filterCategoryList[index]
                                                .cName!,
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.poppins(
                                              fontSize: 8,
                                              color: context
                                                          .read<
                                                              WebinarProvider>()
                                                          .filterCategoryList[
                                                              index]
                                                          .eventCount ==
                                                      0
                                                  ? Colors.grey.withValues(alpha: 0.7)
                                                  : ids.contains(context
                                                          .read<
                                                              WebinarProvider>()
                                                          .filterCategoryList[
                                                              index]
                                                          .cId)
                                                      ? green
                                                      : black,
                                              fontWeight: ids.contains(context
                                                      .read<WebinarProvider>()
                                                      .filterCategoryList[index]
                                                      .cId)
                                                  ? FontWeight.bold
                                                  : FontWeight.w400,
                                            ),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                              )
                            : const SizedBox.shrink(),
                        const Gap(defaultPadding),
                        const Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: defaultPadding),
                          child: Text(
                            'Language',
                            style: TextStyle(
                              fontSize: 16,
                              color: textColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Gap(defaultPadding / 2),
                        SizedBox(
                          height: 60,
                          child: ListView.separated(
                            itemCount: context
                                .read<WebinarProvider>()
                                .recencyLang
                                .length,
                            padding: const EdgeInsets.symmetric(
                                horizontal: defaultPadding),
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (BuildContext context, int index) {
                              return Card(
                                clipBehavior: Clip.hardEdge,
                                elevation: 0,
                                color: context
                                            .read<WebinarProvider>()
                                            .filterLanguageList[index]
                                            .cnt! >
                                        0
                                    ? langSelected.contains(context
                                            .read<WebinarProvider>()
                                            .recencyLang[index])
                                        ? null
                                        : white
                                    : grey.withValues(alpha: 0.3),
                                shape: RoundedRectangleBorder(
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(defaultBorderRadius - 5),
                                  ),
                                  side: BorderSide(
                                    color: context
                                                .read<WebinarProvider>()
                                                .filterLanguageList[index]
                                                .cnt! >
                                            0
                                        ? langSelected.contains(context
                                                .read<WebinarProvider>()
                                                .recencyLang[index])
                                            ? green
                                            : green
                                        : const Color(0xFFEDEDED),
                                  ),
                                ),
                                child: InkWell(
                                  onTap: () {
                                    setState(() {
                                      if (context
                                              .read<WebinarProvider>()
                                              .filterLanguageList[index]
                                              .cnt! >
                                          0) {
                                        if (langSelected.contains(context
                                            .read<WebinarProvider>()
                                            .recencyLang[index])) {
                                          langSelected.remove(context
                                              .read<WebinarProvider>()
                                              .recencyLang[index]);
                                        } else {
                                          langSelected.add(context
                                              .read<WebinarProvider>()
                                              .recencyLang[index]);
                                        }
                                      }
                                    });
                                  },
                                  child: Container(
                                    height: 60,
                                    width: 60,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: context
                                                    .read<WebinarProvider>()
                                                    .filterLanguageList[index]
                                                    .cnt! >
                                                0
                                            ? langSelected.contains(context
                                                    .read<WebinarProvider>()
                                                    .recencyLang[index])
                                                ? AssetImage(
                                                    "assets/images/filter/${context.read<WebinarProvider>().recencyLang[index]}_selected.png",
                                                  )
                                                : AssetImage(
                                                    "assets/images/filter/${context.read<WebinarProvider>().recencyLang[index]}.png",
                                                  )
                                            : AssetImage(
                                                "assets/images/filter/${context.read<WebinarProvider>().recencyLang[index]}_blur.png",
                                              ),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                            separatorBuilder: (context, index) {
                              return const Gap(defaultPadding / 2);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
        : const Scaffold(
            body: SafeArea(child: CentralProgressIndicator()),
          );
  }

  Widget _buildChips(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.separated(
        itemCount: 3,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
        itemBuilder: (context, index) {
          return Card(
            clipBehavior: Clip.hardEdge,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(defaultBorderRadius),
              side: BorderSide(
                color: index == dateSelected ? green : grey,
              ),
            ),
            color: index == dateSelected ? green : white,
            child: InkWell(
              onTap: () {
                setState(() {
                  dateSelected = index;
                  if (index == 0) {
                    minScheduledDate = formatter.format(DateTime.now());
                    maxScheduledDate = formatter.format(DateTime.now());
                  } else if (index == 1) {
                    minScheduledDate = formatter.format(nowTomorrow!);
                    maxScheduledDate = formatter.format(nowTomorrow!);
                  } else if (index == 2) {
                    minScheduledDate = formatter.format(DateTime.now()
                        .subtract(Duration(days: DateTime.now().weekday - 1)));
                    maxScheduledDate = formatter.format(nowLastDay!);
                  } else {
                    minScheduledDate = "";
                    maxScheduledDate = "";
                  }
                });
              },
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.27,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      dateTitle[index],
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: index == dateSelected ? white : black,
                      ),
                    ),
                    Text(
                      recencyDate[index],
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: index == dateSelected ? white : black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        separatorBuilder: (context, index) {
          return const Gap(defaultPadding / 2);
        },
      ),
    );
  }
}
