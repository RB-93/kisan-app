import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:kisan_lite/constants.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../helpers/multi_event/kisan_register/helper/constants.dart';
import '../../helpers/multi_event/kisan_register/kisan_register.dart';
import '../../helpers/navigation_helpers.dart';
import '../../localisation/languages.dart';
import '../../widgets/central_progress_indicator.dart';
import '../company_details_screen.dart';

class OrganizedBy extends StatefulWidget {
  const OrganizedBy({
    super.key,
    required this.eventId,
  });
  final int eventId;
  @override
  State<OrganizedBy> createState() => _OrganizedByState();
}

class _OrganizedByState extends State<OrganizedBy> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    initTask();
  }

  Future<void> initTask() async {
    await KisanEvent.setEventId(widget.eventId);
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return !isLoading
        ? Scaffold(
            appBar: AppBar(
              leading: IconButton(
                onPressed: () {
                  pop(context);
                },
                icon: const Icon(Icons.arrow_back_ios_rounded),
              ),
              title: Text(
                translate(
                  'organised_by',
                ),
                style: const TextStyle(fontSize: 18),
              ),
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    kEventDetailsResponse!.data!.hostInfo != null
                        ? Padding(
                            padding: const EdgeInsets.only(
                                bottom: defaultPadding / 2),
                            child: Text(
                              translate('organised_by'),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        : const SizedBox(
                            height: 1,
                          ),
                    kEventDetailsResponse!.data!.hostInfo != null
                        ? ListView.separated(
                            separatorBuilder: (context, index) {
                              return const SizedBox(
                                height: defaultPadding / 2,
                              );
                            },
                            scrollDirection: Axis.vertical,
                            primary: false,
                            shrinkWrap: true,
                            itemCount:
                                kEventDetailsResponse!.data!.hostInfo!.length,
                            itemBuilder: (context, index) {
                              final company =
                                  kEventDetailsResponse!.data!.hostInfo![index];
                              return GestureDetector(
                                onTap: () {
                                  if (company.companyUserid != null) {
                                    push(
                                      context,
                                      CompanyDetailsScreen(
                                          companyId: company.companyUserid!),
                                    );
                                  } else if (company.website != null) {
                                    launchUrlString(company.website!);
                                  }
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 100,
                                      width: 100,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                          image: NetworkImage(
                                              kEventDetailsResponse!
                                                  .data!
                                                  .hostInfo![index]
                                                  .bigthumbUrl!),
                                          fit: BoxFit.contain,
                                        ),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Colors.black12,
                                            blurRadius: 2,
                                          )
                                        ],
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 20,
                                    ),
                                    Expanded(
                                      child: Text(
                                        kEventDetailsResponse!.data!
                                            .hostInfo![index].companyName!,
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
                        : const SizedBox(
                            height: 1,
                          ),
                    const Gap(defaultPadding),
                    kEventDetailsResponse!.data!.cohostInfo != null
                        ? Padding(
                            padding: const EdgeInsets.only(
                                bottom: defaultPadding / 2),
                            child: Text(
                              translate('co_hosts'),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        : const SizedBox(
                            height: 1,
                          ),
                    kEventDetailsResponse!.data!.cohostInfo != null
                        ? ListView.separated(
                            separatorBuilder: (context, index) {
                              return const SizedBox(
                                height: defaultPadding / 2,
                              );
                            },
                            scrollDirection: Axis.vertical,
                            primary: false,
                            shrinkWrap: true,
                            itemCount:
                                kEventDetailsResponse!.data!.cohostInfo!.length,
                            itemBuilder: (context, index) {
                              final company = kEventDetailsResponse!
                                  .data!.cohostInfo![index];
                              return GestureDetector(
                                onTap: () {
                                  if (company.companyUserid != null) {
                                    push(
                                        context,
                                        CompanyDetailsScreen(
                                            companyId: company.companyUserid!));
                                  } else if (company.website != null) {
                                    launchUrlString(company.website!);
                                  }
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 100,
                                      width: 100,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                          image: NetworkImage(
                                              kEventDetailsResponse!
                                                  .data!
                                                  .cohostInfo![index]
                                                  .bigthumbUrl!),
                                          fit: BoxFit.contain,
                                        ),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Colors.black12,
                                            blurRadius: 2,
                                          )
                                        ],
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 20,
                                    ),
                                    Expanded(
                                      child: Text(
                                        kEventDetailsResponse!.data!
                                            .cohostInfo![index].companyName!,
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
                        : const SizedBox(
                            height: 1,
                          ),
                    const SizedBox(
                      height: 20,
                    ),
                    kEventDetailsResponse!.data!.sponserInfo != null
                        ? Padding(
                            padding: const EdgeInsets.only(
                                bottom: defaultPadding / 2),
                            child: Text(
                              translate(
                                'sponsors',
                              ),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        : const SizedBox(
                            height: 1,
                          ),
                    kEventDetailsResponse!.data!.sponserInfo != null
                        ? ListView.separated(
                            separatorBuilder: (context, index) {
                              return const SizedBox(
                                height: defaultPadding / 2,
                              );
                            },
                            scrollDirection: Axis.vertical,
                            primary: false,
                            shrinkWrap: true,
                            itemCount: kEventDetailsResponse!
                                .data!.sponserInfo!.length,
                            itemBuilder: (context, index) {
                              final company = kEventDetailsResponse!
                                  .data!.sponserInfo![index];
                              return GestureDetector(
                                onTap: () {
                                  if (company.companyUserid != null) {
                                    push(
                                      context,
                                      CompanyDetailsScreen(
                                          companyId: company.companyUserid!),
                                    );
                                  } else if (company.website != null) {
                                    launchUrlString(company.website!);
                                  }
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 100,
                                      width: 100,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                          image: NetworkImage(
                                              kEventDetailsResponse!
                                                  .data!
                                                  .sponserInfo![index]
                                                  .bigthumbUrl!),
                                          fit: BoxFit.contain,
                                        ),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Colors.black12,
                                            blurRadius: 2,
                                          )
                                        ],
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 20,
                                    ),
                                    Expanded(
                                      child: Text(
                                        kEventDetailsResponse!.data!
                                            .sponserInfo![index].companyName!,
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
                        : const SizedBox(
                            height: 1,
                          ),
                    const SizedBox(
                      height: 20,
                    ),
                    kEventDetailsResponse!.data!.supportedbyInfo != null
                        ? Padding(
                            padding: const EdgeInsets.only(
                                bottom: defaultPadding / 2),
                            child: Text(
                              translate(
                                'supported_by',
                              ),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        : const SizedBox(
                            height: 1,
                          ),
                    kEventDetailsResponse!.data!.supportedbyInfo != null
                        ? ListView.separated(
                            separatorBuilder: (context, index) {
                              return const SizedBox(
                                height: defaultPadding / 2,
                              );
                            },
                            scrollDirection: Axis.vertical,
                            primary: false,
                            shrinkWrap: true,
                            itemCount: kEventDetailsResponse!
                                .data!.supportedbyInfo!.length,
                            itemBuilder: (context, index) {
                              final company = kEventDetailsResponse!
                                  .data!.supportedbyInfo![index];
                              return GestureDetector(
                                onTap: () {
                                  if (company.companyUserid != null) {
                                    push(
                                        context,
                                        CompanyDetailsScreen(
                                            companyId: company.companyUserid!));
                                  } else if (company.website != null) {
                                    launchUrlString(company.website!);
                                  }
                                },
                                child: Row(
                                  children: [
                                    Container(
                                      height: 100,
                                      width: 100,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                          image: NetworkImage(
                                              kEventDetailsResponse!
                                                  .data!
                                                  .supportedbyInfo![index]
                                                  .bigthumbUrl!),
                                          fit: BoxFit.contain,
                                        ),
                                        boxShadow: const [
                                          BoxShadow(
                                              color: Colors.black12,
                                              blurRadius: 2)
                                        ],
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 20,
                                    ),
                                    Expanded(
                                      child: Text(
                                        kEventDetailsResponse!
                                            .data!
                                            .supportedbyInfo![index]
                                            .companyName!,
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
                        : const SizedBox(
                            height: 1,
                          ),
                  ],
                ),
              ),
            ),
          )
        : const Scaffold(
            body: SafeArea(child: CentralProgressIndicator()),
          );
  }
}
