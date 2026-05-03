import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/firebase/master_control_model.dart';
import 'package:kisan_lite/helpers/pop_ups.dart';
import 'package:kisan_lite/helpers/prefs_util.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:provider/provider.dart';

import '../../helpers/navigation_helpers.dart';
import '../../providers/companies_provider.dart';
import '../../providers/homescreen_provider.dart';
import '../../widgets/white_text.dart';

List selectedTopic = [];

List tempList = [];

class SendMeetingInvitation extends StatefulWidget {
  const SendMeetingInvitation({
    super.key,
    required this.companyId,
  });

  final int companyId;

  @override
  State<SendMeetingInvitation> createState() => _SendMeetingInvitationState();
}

class _SendMeetingInvitationState extends State<SendMeetingInvitation> {
  final TextEditingController messageController = TextEditingController();

  TextEditingController? orgNameController = TextEditingController();

  final ScrollController msgTextScrollController = ScrollController();

  Map<String, bool> interestMap = {};

  bool isOrgFieldEnabled = false;

  String prefsInterest = '';

  String interest = '';

  final FocusNode orgNameFieldFocusNode = FocusNode();

  final FocusNode messageFieldFocusNode = FocusNode();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    orgNameFieldFocusNode.dispose();
    super.dispose();
  }

  @override
  void initState() {
    tempList.clear();
    _initForm();
    super.initState();
  }

  Future<void> _initForm() async {
    orgNameController!.text = PrefsUtil.prefs.getString('org_name') ?? '';

    if (orgNameController!.text.isNotEmpty && orgNameController!.text != '') {
      orgNameFieldFocusNode.unfocus();
      isOrgFieldEnabled = false;
    } else {
      orgNameFieldFocusNode.requestFocus();
      isOrgFieldEnabled = true;
    }

    interestMap = _getLocalTopics();
  }

  Map<String, bool> _getLocalTopics([String interestData = '']) {
    if (tempList.isEmpty) {
      selectedTopic.clear();
      interestMap.clear();
      String? topicsString =
          PrefsUtil.prefs.getString('meeting-interest-choices');

      String? topicStringFromFirebase;

      if (interestData.isNotEmpty) {
        topicStringFromFirebase = interestData;

        if (topicsString != null && topicsString.isNotEmpty) {
          for (final t in topicsString.split(',')) {
            interestMap[t] = true;
            selectedTopic.add(t);

            for (final f in topicStringFromFirebase.split(',')) {
              if (!interestMap.containsKey(f)) {
                interestMap.addAll({f: false});
              }
            }
          }
        } else {
          for (final i in topicStringFromFirebase.split(',')) {
            interestMap[i] = false;
          }
        }
      } else {
        topicStringFromFirebase =
            context.read<MasterControlModel>().meetingRequestInterestList;

        for (final t in topicsString!.split(',')) {
          interestMap[t] = true;
          selectedTopic.add(t);

          for (final f in topicStringFromFirebase!.split(',')) {
            if (!interestMap.containsKey(f)) {
              interestMap.addAll({f: false});
            }
          }
        }
      }

      return interestMap;
    } else {
      for (final t in tempList) {
        interestMap[t] = true;
      }
      return interestMap;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              translate('send_request'),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: Color(0xFF150D08),
              ),
            ),
            Text(
              translate('details_share_with_org'),
              style: const TextStyle(
                fontSize: 10,
                color: Color(0xFF150D08),
              ),
            ),
          ],
        ),
        leading: IconButton(
          onPressed: () => pop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      bottomNavigationBar: Container(
        height: 90,
        color: const Color(0xFFFAFAFA),
        padding: const EdgeInsets.all(defaultPadding),
        child: ElevatedButton(
          onPressed: () async {
            if (_formKey.currentState!.validate()) {
              await PrefsUtil.prefs.setString(
                  'meeting-interest-choices', selectedTopic.join(','));

              await PrefsUtil.prefs
                  .setString('org_name', orgNameController!.text);

              if (!context.mounted) return;
              final msg =
                  await context.read<CompaniesProvider>().sendMeetingRequest(
                        companyId: widget.companyId,
                        productId: widget.companyId,
                        userId: context
                            .read<HomeScreenProvider>()
                            .profile!
                            .userProfile!
                            .user!,
                        orgName: orgNameController!.text.toString(),
                        meetingInterestList: selectedTopic.join(','),
                        message: messageController.text.toString(),
                      );

              if (msg == null) {
                if (!context.mounted) return;
                snak(context, 'Failed to send Meeting Request');
              } else {
                if (msg == 'User Activity added') {
                  if (!context.mounted) return;
                  snak(context, msg);
                  pop(context, true);
                } else {
                  if (!context.mounted) return;
                  snak(context, msg);
                }
              }
            } else {
              snak(context, translate('fill_required_field'));
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(defaultBorderRadius),
            ),
          ),
          child: WText(
            translate('send_request'),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              translate('org_name'),
                              style: const TextStyle(
                                color: Color(0xFF707070),
                                fontWeight: FontWeight.w300,
                                fontSize: 12,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                orgNameFieldFocusNode.canRequestFocus = true;
                                orgNameFieldFocusNode.requestFocus();
                                orgNameController!.selection = TextSelection(
                                  baseOffset: 0,
                                  extentOffset:
                                      orgNameController!.value.text.length,
                                );
                                setState(() {
                                  isOrgFieldEnabled = true;
                                });
                              },
                              icon: const FaIcon(
                                FontAwesomeIcons.penToSquare,
                                size: 15,
                              ),
                            ),
                          ],
                        ),
                        TextFormField(
                          focusNode: orgNameFieldFocusNode,
                          autofocus: orgNameController!.text.isEmpty,
                          enabled: isOrgFieldEnabled,
                          decoration: InputDecoration(
                            filled:
                                orgNameController!.text.isEmpty ? false : true,
                            fillColor: orgNameController!.text.isEmpty
                                ? white
                                : grey.shade200,
                            border: const OutlineInputBorder(
                              borderSide: BorderSide(
                                color: grey,
                              ),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.indigo,
                                width: 2,
                              ),
                            ),
                            hintText: 'Your organisation name',
                            hintStyle: const TextStyle(
                              color: Color(0xFFACACAC),
                              fontSize: 16,
                            ),
                          ),
                          textCapitalization: TextCapitalization.words,
                          cursorColor: Colors.indigo,
                          controller: orgNameController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return translate('field_required');
                            }
                            return null;
                          },
                          style: const TextStyle(
                            color: Colors.indigo,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                        const Gap(
                          defaultPadding,
                        ),
                      ],
                    ),
                    Consumer<MasterControlModel>(
                      builder: (context, masterControlModel, child) {
                        return masterControlModel
                                .meetingRequestInterestList!.isNotEmpty
                            ? TopicCheckBox(
                                meetingRequestInterestList: _getLocalTopics(
                                    masterControlModel
                                        .meetingRequestInterestList!),
                              )
                            : const SizedBox();
                      },
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: defaultPadding,
                      child: OverflowBox(
                        maxWidth: MediaQuery.of(context).size.width,
                        child: Divider(
                          thickness: defaultPadding / 2,
                          color: Colors.grey[300],
                        ),
                      ),
                    ),
                    const Gap(
                      defaultPadding,
                    ),
                    Text(
                      translate('message'),
                      style: const TextStyle(
                        color: Color(0xFF707070),
                        fontWeight: FontWeight.w300,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const Gap(
                  defaultPadding / 4,
                ),
                Scrollbar(
                  controller: msgTextScrollController,
                  child: TextField(
                    keyboardType: TextInputType.multiline,
                    textInputAction: TextInputAction.done,
                    scrollController: msgTextScrollController,
                    controller: messageController,
                    cursorColor: Colors.indigo,
                    minLines: 4, // Normal textInputField will be displayed
                    maxLines: 5,
                    maxLength: 300,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: grey,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                        color: Colors.indigo,
                        width: 2,
                      )),
                      hintText: 'Type your message here',
                      hintStyle: TextStyle(
                        color: Color(0xFFACACAC),
                        fontSize: 16,
                      ),
                    ),
                    style: const TextStyle(
                      color: Colors.indigo,
                      fontSize: 16,
                    ),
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

class TopicCheckBox extends StatefulWidget {
  const TopicCheckBox({
    required this.meetingRequestInterestList,
    super.key,
  });

  @override
  State<TopicCheckBox> createState() => _TopicCheckBoxState();

  final Map<String, bool> meetingRequestInterestList;
}

class _TopicCheckBoxState extends State<TopicCheckBox> {
  Map<String, bool> get topicList => widget.meetingRequestInterestList;

  bool isLoading = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          translate('area_of_interest'),
          style: const TextStyle(
            color: Color(0xFF707070),
            fontWeight: FontWeight.w300,
            fontSize: 12,
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            String? key = topicList.keys.elementAt(index);
            return CheckboxListTile(
              value: topicList[key],
              onChanged: (bool? value) {
                setState(() {
                  topicList[key] = value!;
                });
                if (topicList[key] == true) {
                  selectedTopic.add(topicList.keys.elementAt(index));

                  tempList.add(topicList.keys.elementAt(index));
                } else {
                  selectedTopic.remove(topicList.keys.elementAt(index));
                  tempList.remove(topicList.keys.elementAt(index));
                }
              },
              title: Text(
                topicList.keys.elementAt(index),
                style: TextStyle(
                  color: topicList[key] == true
                      ? Colors.indigo
                      : const Color(0xFF272525),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              activeColor: topicList[key] == true
                  ? Colors.indigo
                  : const Color(0xFF272525),
              controlAffinity: ListTileControlAffinity.leading,
              checkboxShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(3),
              ),
              side: const BorderSide(
                color: Colors.black,
                width: 2,
              ),
              contentPadding: EdgeInsets.zero,
            );
          },
          itemCount: topicList.length,
        ),
      ],
    );
  }
}
