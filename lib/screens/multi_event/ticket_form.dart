import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:email_validator/email_validator.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/ticket_form_fields.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/model/ticket_response.dart';
import 'package:kisan_lite/providers/form_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:sn_progress_dialog/progress_dialog.dart';

import '../../environments/environment.dart';
import '../../helpers/basic_helpers.dart';
import '../../helpers/cropper/cropper_helper.dart';
import '../../helpers/logger.dart';
import '../../helpers/multi_event/kisan_register/kisan_register.dart';
import '../../helpers/navigation_helpers.dart';
import '../../helpers/pop_ups.dart';
import '../../helpers/state_city.dart';
import '../../localisation/languages.dart';
import '../../providers/homescreen_provider.dart';
import '../../widgets/add_photo_image_dialog.dart';
import '../../widgets/my_linear_indicator.dart';
import '../../widgets/white_text.dart';

class TicketForm extends StatefulWidget {
  TicketForm({
    super.key,
    required this.ticketList,
    required this.currentTicket,
    required this.currentTicketIndex,
  });

  final List<Tickets> ticketList;
  Tickets currentTicket;
  int currentTicketIndex;

  @override
  State<TicketForm> createState() => _TicketFormState();
}

class _TicketFormState extends State<TicketForm> {
  late int _initialIndex;

  Color? lightColor;
  Color? darkColor;

  /// variable for selected ticket tile index
  int tappedIndex = 0;

  String filledEmail = '';
  String filledCompany = '';
  String filledDesignation = '';

  bool isAssigningTicket = false;

  String sectorStr = '';

  List<String> sectors = [];

  List<Tickets> tickets = [];

  List<Tickets> get _ticketList => widget.ticketList;
  Tickets get _currentTkt => widget.currentTicket;

  set _currentTkt(Tickets currentTkt) {
    widget.currentTicket = currentTkt;
  }

  final List<GlobalKey<FormState>> _formKey = [];

  Uint8List? pickedImage;

  bool assignToMe = false;

  bool alreadyAssignedToUser = false;

  bool isPhoneContact = false;

  bool isLoading = false;

  String? selectedImageUrl;

  List<TicketFormField>? regFieldsList = [];
  String? registerPeopleColumnName;

  TextEditingController fnameController = TextEditingController();
  TextEditingController lnameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  List<TextEditingController> textFieldController = [];
  TextEditingController companyNameController = TextEditingController();
  TextEditingController designationController = TextEditingController();

  /// Permit char entry for [fNameController] & [lNameController].
  ///
  /// `\u0C00-\u0C7F]` unicode series for Telugu letters.
  ///
  /// `\u0900-\u097F]` unicode series for Devanagari letters. (Here, it's used for Marathi and Hindi letters).
  Pattern namePattern = RegExp(
    '[a-z A-Z \u0900-\u097F ]',
    unicode: true,
  );

  int selectedStateIndex = 0;
  int selectedDistrictIndex = 0;

  // SelectedContact? result;

  String get selectedState => statesListTitles[selectedStateIndex];
  String get selectedDistrict =>
      distList[selectedStateIndex][selectedDistrictIndex];

  late ValueNotifier<bool> hasCheckedList;

  @override
  void initState() {
    initAssignToMe();

    for (final i in KisanEvent.registrationFieldList) {
      if (i.formFields.eventRegisterTypeIds!
          .any((element) => element == _currentTkt.eventRegisterTypeId)) {
        regFieldsList!.add(i);
      }
    }

    for (final i in regFieldsList!) {
      int index = 0;
      if (i.fieldInputType == 'text') {
        index = regFieldsList!.indexOf(i);
        textFieldController.insert(index, TextEditingController());
      } else if (i.fieldInputType == 'checkbox') {
        index = regFieldsList!.indexOf(i);
        sectors = regFieldsList![index].fieldOptions.split(',');
        registerPeopleColumnName = i.regFieldColumnName;
      }
    }

    if (regFieldsList!
        .any((element) => element.fieldDisplayName == 'Interests')) {
      hasCheckedList = ValueNotifier(false);
    } else {
      hasCheckedList = ValueNotifier(true);
    }
    super.initState();

    _initialIndex = 0;
    tappedIndex = widget.currentTicketIndex;

    int index = 0;

    tickets = <Tickets>[];

    if (tappedIndex > 0) {
      int tempIndex = tappedIndex;
      do {
        tickets.insert(index, _ticketList[tempIndex]);
        index++;
        tempIndex++;
      } while (index < _ticketList.length - tappedIndex);
    } else {
      tickets = _ticketList;
    }

    for (var i in tickets) {
      int index = tickets.indexOf(i);

      _formKey.insert(index, GlobalKey<FormState>());
    }

    setPageTheme(
      _currentTkt.ticketPrimaryColor,
      _currentTkt.ticketSecondaryColor,
    );

    context.read<FormProvider>().initialPage = tappedIndex;
  }

  void setHasCheckedList(bool value) {
    hasCheckedList.value = value;
  }

  Future<void> initAssignToMe() async {
    await context.read<FormProvider>().setAlreadyAssigned();

    if (!mounted) return;
    alreadyAssignedToUser = context.read<FormProvider>().isAlreadyAssignedToMe;
  }

  void changePageView(int initialIndex) {
    _currentTkt = tickets[initialIndex];
    context.read<FormProvider>().initialPage = tappedIndex;
    for (final i in KisanEvent.registrationFieldList) {
      if (i.formFields.eventRegisterTypeIds!
          .any((element) => element == _currentTkt.eventRegisterTypeId)) {
        regFieldsList!.add(i);
      }
    }

    for (final i in regFieldsList!) {
      int index = 0;
      if (i.fieldInputType == 'text') {
        index = regFieldsList!.indexOf(i);
        textFieldController.insert(index, TextEditingController());
      } else if (i.fieldInputType == 'checkbox') {
        index = regFieldsList!.indexOf(i);
        sectors = regFieldsList![index].fieldOptions.split(',');
      }
    }

    if (regFieldsList!
        .any((element) => element.fieldDisplayName == 'Interests')) {
      setHasCheckedList(false);
    } else {
      setHasCheckedList(true);
    }

    setPageTheme(
      _currentTkt.ticketPrimaryColor,
      _currentTkt.ticketSecondaryColor,
    );
  }

  @override
  void dispose() {
    fnameController.dispose();
    lnameController.dispose();
    mobileController.dispose();
    textFieldController.every((element) {
      element.dispose();
      return true;
    });
    sectors.clear();

    super.dispose();
  }

  void setPageTheme(String? ticketPrimaryColor, String? ticketSecondaryColor) {
    if (ticketPrimaryColor == null) {
      darkColor = singleEntry;
    } else {
      darkColor = strToColor(ticketPrimaryColor);
    }

    if (ticketSecondaryColor == null) {
      lightColor = singleEntryLight;
    } else {
      lightColor = strToColor(ticketSecondaryColor);
    }
  }

  Widget ticketFormWidgetBody(FormProvider state) {
    return PageView.builder(
      controller: state.formPageController,
      physics: const NeverScrollableScrollPhysics(),
      onPageChanged: state.changePageFromInt,
      itemCount: tickets.length,
      itemBuilder: (context, index) {
        return SingleChildScrollView(
          child: Container(
            color: lightColor,
            padding: const EdgeInsets.all(defaultPadding),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                        child: _HeaderButton(
                      onTap: () {
                        if (assignToMe == true) {
                          fnameController.clear();
                          lnameController.clear();
                          mobileController.clear();
                          textFieldController = [];
                          selectedImageUrl = null;
                          filledEmail = "";
                          filledDesignation = "";
                          companyNameController.clear();
                          designationController.clear();

                          setState(() {
                            assignToMe = false;
                          });
                        } else if (!alreadyAssignedToUser) {
                          final currentUser =
                              context.read<HomeScreenProvider>().profile;

                          fnameController.text = currentUser!.firstName!;
                          lnameController.text = currentUser.lastName!;
                          mobileController.text =
                              currentUser.userProfile!.mobile1!.substring(
                                  currentUser.userProfile!.mobile1!.length -
                                      10);
                          selectedImageUrl = currentUser.userProfile!.imageUrl;

                          if (regFieldsList!.isNotEmpty) {
                            for (final i in regFieldsList!) {
                              if (i.fieldDisplayName == 'Email') {
                                textFieldController[KisanEvent
                                        .registrationFieldList
                                        .indexOf(i)]
                                    .text = currentUser.email ?? '';
                                filledEmail = textFieldController[KisanEvent
                                        .registrationFieldList
                                        .indexOf(i)]
                                    .text;
                              }

                              if (i.fieldDisplayName == 'Company') {
                                textFieldController[KisanEvent
                                            .registrationFieldList
                                            .indexOf(i)]
                                        .text =
                                    currentUser.userProfile!.organisationName ??
                                        '';

                                filledCompany = textFieldController[KisanEvent
                                            .registrationFieldList
                                            .indexOf(i)]
                                        .text =
                                    currentUser.userProfile!.organisationName ??
                                        '';
                              }

                              if (i.fieldDisplayName == 'Designation') {
                                textFieldController[KisanEvent
                                            .registrationFieldList
                                            .indexOf(i)]
                                        .text =
                                    currentUser.userProfile!.designation ?? '';
                                filledDesignation = textFieldController[
                                            KisanEvent.registrationFieldList
                                                .indexOf(i)]
                                        .text =
                                    currentUser.userProfile!.designation ?? '';
                              }
                            }
                          }

                          try {
                            selectedStateIndex = statesListTitles
                                .indexOf(currentUser.userProfile!.state!);

                            selectedDistrictIndex = distList[selectedStateIndex]
                                .indexOf(currentUser.userProfile!.city!);

                            if (selectedStateIndex == -1) {
                              selectedStateIndex = 0;
                              selectedDistrictIndex = 0;
                            } else if (selectedDistrictIndex == -1) {
                              selectedDistrictIndex = 0;
                            }
                          } catch (_) {
                            selectedStateIndex = 0;
                            selectedDistrictIndex = 0;
                          }

                          setState(() {
                            assignToMe = true;
                            isPhoneContact = false;
                          });
                        } else {
                          snak(context,
                              translate('ticket_already_assigned_toyou'));
                        }
                      },
                      text: !alreadyAssignedToUser
                          ? translate('assign_to_me')
                          : translate('already_assigned'),
                      overlay: alreadyAssignedToUser,
                      highlited: alreadyAssignedToUser ||
                          assignToMe ||
                          (isPhoneContact && alreadyAssignedToUser),
                      showTick: assignToMe,
                      color: darkColor!,
                      icon: ClipOval(
                        child: context
                                        .read<HomeScreenProvider>()
                                        .profile!
                                        .userProfile!
                                        .imageUrl !=
                                    null &&
                                context
                                    .read<HomeScreenProvider>()
                                    .profile!
                                    .userProfile!
                                    .imageUrl!
                                    .isNotEmpty
                            ? Image.network(
                                context
                                    .read<HomeScreenProvider>()
                                    .profile!
                                    .userProfile!
                                    .imageUrl!,
                                height: 40,
                              )
                            : Image.asset(
                                'assets/images/default_profile.png',
                                height: 40,
                              ),
                      ),
                    )),
                    if (!kIsWeb && !Platform.isIOS)
                      const SizedBox(width: defaultPadding),
                    if (!kIsWeb && !Platform.isIOS)
                      Expanded(
                        child: _HeaderButton(
                          onTap: () async {
                            if (await Permission.contacts.request().isGranted) {
                              if (!context.mounted) return;

                              await _navigateAndDisplaySelection(context);

                              // if (result != null) {
                              //   setState(() {
                              //     isPhoneContact = true;
                              //     pickedImage = null;
                              //     selectedImageUrl = null;
                              //     assignToMe = false;
                              //     fnameController.text = '';
                              //     lnameController.text = '';
                              //     mobileController.text = '';

                              //     fnameController.text = result!.firstName;
                              //     lnameController.text = result!.lastname;
                              //     mobileController.text = result!.mobile;

                              //     if (regFieldsList!.isNotEmpty) {
                              //       for (final i in regFieldsList!) {
                              //         if (i.fieldDisplayName == 'Email') {
                              //           textFieldController[KisanEvent
                              //                   .registrationFieldList
                              //                   .indexOf(i)]
                              //               .text = result!.email;
                              //           filledEmail = result!.email;
                              //         }

                              //         if (i.fieldDisplayName == 'Company') {
                              //           textFieldController[KisanEvent
                              //                   .registrationFieldList
                              //                   .indexOf(i)]
                              //               .text = result!.company;
                              //           '';

                              //           filledCompany = textFieldController[
                              //                   KisanEvent.registrationFieldList
                              //                       .indexOf(i)]
                              //               .text = result!.company;
                              //         }

                              //         if (i.fieldDisplayName == 'Designation') {
                              //           textFieldController[KisanEvent
                              //                   .registrationFieldList
                              //                   .indexOf(i)]
                              //               .text = result!.designation;
                              //           filledDesignation = textFieldController[
                              //                   KisanEvent.registrationFieldList
                              //                       .indexOf(i)]
                              //               .text = result!.designation;
                              //         }
                              //       }
                              //     }
                              //     pickedImage = result!.image;
                              //   });
                              // }
                            } else {
                              if (Platform.isIOS) {
                                var request =
                                    await Permission.contacts.request();
                                logger.d(request);
                              }
                            }
                          },
                          text: translate('select_contact'),
                          highlited: isPhoneContact,
                          showTick: isPhoneContact,
                          color: darkColor!,
                          icon: _currentTkt.selectContactLogo!.contains('.svg')
                              ? SvgPicture.network(
                                  _currentTkt.selectContactLogo!,
                                  height: 40,
                                )
                              : Image.network(
                                  _currentTkt.selectContactLogo!,
                                  height: 40,
                                  fit: BoxFit.scaleDown,
                                ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: defaultPadding),
                const _OrWidget(),
                const SizedBox(height: defaultPadding),
                Theme(
                  data: ThemeData(
                    inputDecorationTheme: InputDecorationTheme(
                      labelStyle: const TextStyle(
                        color: grey,
                        fontWeight: FontWeight.w400,
                      ),
                      hintStyle: const TextStyle(
                        color: grey,
                        fontWeight: FontWeight.w400,
                      ),
                      floatingLabelStyle: TextStyle(
                        color: darkColor,
                        fontWeight: FontWeight.w400,
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: darkColor!,
                          width: 2,
                        ),
                      ),
                    ),
                    textSelectionTheme: TextSelectionThemeData(
                      cursorColor: darkColor,
                      selectionColor: darkColor!.withValues(alpha: 0.5),
                      selectionHandleColor: darkColor,
                    ),
                    primaryTextTheme: TextTheme(
                      labelMedium: TextStyle(
                        color: darkColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    checkboxTheme: CheckboxThemeData(
                      fillColor: WidgetStateProperty.all(darkColor),
                      side: const BorderSide(
                        color: black,
                        width: 2,
                      ),
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(),
                        borderRadius:
                            BorderRadius.circular(defaultBorderRadius / 5),
                      ),
                    ),
                  ),
                  child: Form(
                    key: _formKey[index],
                    child: Column(
                      children: [
                        FillStatusWidget(
                          assignToMe: assignToMe,
                          isPhoneContact: isPhoneContact,
                        ),
                        InkWell(
                          onTap: pickImage,
                          borderRadius: BorderRadius.circular(15),
                          child: imageView(context),
                        ),
                        Row(
                          children: [
                            // ======== first name ============
                            Expanded(
                              child: TextFormField(
                                controller: fnameController,
                                textCapitalization: TextCapitalization.words,
                                onEditingComplete: () {
                                  FocusScope.of(context).unfocus();
                                },
                                style: TextStyle(
                                  color: darkColor,
                                  fontWeight: FontWeight.bold,
                                ),
                                decoration: InputDecoration(
                                  label: RichText(
                                    text: TextSpan(
                                      text: translate('hint_text_firstName'),
                                      style: TextStyle(
                                        color: darkColor,
                                      ),
                                      children: const [
                                        TextSpan(
                                          text: ' *',
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(40),

                                  FilteringTextInputFormatter(
                                    namePattern,
                                    allow: true,
                                  ),
                                  // Restrict entry for Devenagari digits
                                  FilteringTextInputFormatter.deny(
                                      RegExp('[\u0966-\u096F]')),
                                  // Restrict consecutive spaces
                                  FilteringTextInputFormatter.deny('  '),
                                ],
                                validator: (val) {
                                  if (val == null || val.isEmpty) {
                                    return translate('first_name_required');
                                  } else if (val.trim().isEmpty) {
                                    return translate('space_not_allowed');
                                  }
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: defaultPadding),
                            // ======== last name ============

                            Expanded(
                              child: TextFormField(
                                controller: lnameController,
                                textCapitalization: TextCapitalization.words,
                                onEditingComplete: () {
                                  FocusScope.of(context).unfocus();
                                },
                                style: TextStyle(
                                  color: darkColor,
                                  fontWeight: FontWeight.bold,
                                ),
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(40),

                                  FilteringTextInputFormatter(
                                    namePattern,
                                    allow: true,
                                  ),
                                  // Restrict entry for Devanagari digits
                                  FilteringTextInputFormatter.deny(
                                      RegExp('[\u0966-\u096F]')),
                                  // Restrict consecutive spaces
                                  FilteringTextInputFormatter.deny('  '),
                                ],
                                decoration: InputDecoration(
                                  label: RichText(
                                    text: TextSpan(
                                      text: translate('hint_text_secondName'),
                                      style: TextStyle(
                                        color: darkColor,
                                      ),
                                      children: const [
                                        TextSpan(
                                          text: ' *',
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                validator: (val) {
                                  if (val == null || val.isEmpty) {
                                    return translate('last_name_required');
                                  } else if (val.trim().isEmpty) {
                                    return translate('space_not_allowed');
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: defaultPadding),
                        // ======== mobile number ============

                        Row(
                          children: [
                            const Card(
                              child: Padding(
                                padding: EdgeInsets.all(defaultPadding / 4),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text('🇮🇳 +91'),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: defaultPadding / 2),
                            Expanded(
                              child: TextFormField(
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                controller: mobileController,
                                textInputAction: TextInputAction.done,
                                keyboardType: Platform.isIOS
                                    ? const TextInputType.numberWithOptions(
                                        signed: true,
                                        decimal: false,
                                      )
                                    : TextInputType.number,
                                onEditingComplete: () {
                                  FocusScope.of(context).unfocus();
                                },
                                style: TextStyle(
                                  color: darkColor,
                                  fontWeight: FontWeight.bold,
                                ),
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(10),
                                ],
                                decoration: InputDecoration(
                                  label: RichText(
                                    text: TextSpan(
                                      text: translate('mobile_number'),
                                      style: TextStyle(
                                        color: darkColor,
                                      ),
                                      children: const [
                                        TextSpan(
                                          text: ' *',
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                validator: (val) {
                                  if (val == null || val.isEmpty) {
                                    return translate('enter_valid_mobile');
                                  }
                                  if (val.length != 10) {
                                    return translate('enter_valid_mobile');
                                  }
                                  int firstDigit =
                                      int.parse(val.substring(0, 1));

                                  if (firstDigit < 6) {
                                    if (env == Environment.qa) {
                                      return null;
                                    }

                                    /// For test numbers to be valid on production
                                    if (firstDigit == 1) {
                                      return null;
                                    }
                                    return translate('invalid_number_start');
                                  }

                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: defaultPadding),
                        regFieldsList!.isNotEmpty
                            ? Column(
                                children: [
                                  ListView.separated(
                                    shrinkWrap: true,
                                    primary: false,
                                    itemBuilder: (context, index) {
                                      final regFields = regFieldsList![index];

                                      bool isRequired =
                                          regFields.fieldIsRequired;

                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // ======== email ============

                                          if (regFields.fieldDisplayName
                                              .contains('Email'))
                                            TextFormField(
                                              controller: textFieldController
                                                  .elementAt(index),
                                              inputFormatters: [
                                                LengthLimitingTextInputFormatter(
                                                    254),
                                                FilteringTextInputFormatter(
                                                  RegExp("[a-z A-Z 0-9 @_.-]"),
                                                  allow: true,
                                                ),
                                              ],
                                              decoration: InputDecoration(
                                                label: RichText(
                                                  text: TextSpan(
                                                    text: regFields
                                                        .fieldDisplayName,
                                                    style: TextStyle(
                                                      color: darkColor,
                                                    ),
                                                    children: [
                                                      TextSpan(
                                                        text: isRequired
                                                            ? ' *'
                                                            : '',
                                                        style: const TextStyle(
                                                            color: Colors.red),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                hintText: translate('email'),
                                              ),
                                              onEditingComplete: () {
                                                FocusScope.of(context)
                                                    .unfocus();
                                              },
                                              onChanged: (val) {
                                                filledEmail = val;
                                              },
                                              validator: (val) {
                                                if (val != null &&
                                                    val.isNotEmpty &&
                                                    isRequired) {
                                                  const regex =
                                                      r'^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+$';
                                                  bool isValid = RegExp(regex)
                                                      .hasMatch(val);
                                                  bool isValidPackage =
                                                      EmailValidator.validate(
                                                          val);

                                                  if (!isValid ||
                                                      !isValidPackage) {
                                                    return translate(
                                                        'invalid_email');
                                                  }
                                                } else {
                                                  return translate(
                                                      'field_required');
                                                }
                                                return null;
                                              },
                                            ),
                                          // ======== company ============

                                          if (regFields.fieldDisplayName
                                              .contains('Company'))
                                            TextFormField(
                                              controller: textFieldController
                                                  .elementAt(index),
                                              decoration: InputDecoration(
                                                label: RichText(
                                                  text: TextSpan(
                                                    text: regFields
                                                        .fieldDisplayName,
                                                    style: TextStyle(
                                                      color: darkColor,
                                                    ),
                                                    children: [
                                                      TextSpan(
                                                        text: isRequired
                                                            ? ' *'
                                                            : '',
                                                        style: const TextStyle(
                                                            color: Colors.red),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                hintText:
                                                    translate('name_company'),
                                              ),
                                              style: TextStyle(
                                                color: darkColor,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              inputFormatters: [
                                                LengthLimitingTextInputFormatter(
                                                    100),

                                                FilteringTextInputFormatter(
                                                  RegExp(
                                                      '[a-z A-Z \u0900-\u097F ]'),
                                                  allow: true,
                                                ),
                                                // Restrict consecutive spaces
                                                FilteringTextInputFormatter
                                                    .deny('  '),
                                              ],
                                              onEditingComplete: () {
                                                FocusScope.of(context)
                                                    .unfocus();
                                              },
                                              onChanged: (val) {
                                                filledCompany = val;
                                              },
                                              validator: (val) {
                                                if ((val == null ||
                                                        val.isEmpty) &&
                                                    isRequired) {
                                                  if (val!.trim().isEmpty) {
                                                    return translate(
                                                        'field_required');
                                                  }
                                                } else {
                                                  if (val![0].startsWith(' ')) {
                                                    return translate(
                                                        'invalid_companyname');
                                                  }
                                                }
                                                return null;
                                              },
                                            ),
                                          // ======== designation ============

                                          if (regFields.fieldDisplayName
                                              .contains('Designation'))
                                            TextFormField(
                                              controller: textFieldController
                                                  .elementAt(index),
                                              decoration: InputDecoration(
                                                  label: RichText(
                                                    text: TextSpan(
                                                      text: regFields
                                                          .fieldDisplayName,
                                                      style: TextStyle(
                                                        color: darkColor,
                                                      ),
                                                      children: [
                                                        TextSpan(
                                                          text: isRequired
                                                              ? ' *'
                                                              : '',
                                                          style:
                                                              const TextStyle(
                                                                  color: Colors
                                                                      .red),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  hintText:
                                                      translate('occupation')),
                                              inputFormatters: [
                                                LengthLimitingTextInputFormatter(
                                                    50),

                                                FilteringTextInputFormatter(
                                                  RegExp(
                                                      '[a-z A-Z \u0900-\u097F]'),
                                                  allow: true,
                                                ),
                                                // Restrict consecutive spaces
                                                FilteringTextInputFormatter
                                                    .deny('  '),
                                              ],
                                              onChanged: (val) {
                                                filledDesignation = val;
                                              },
                                              validator: (val) {
                                                if ((val == null ||
                                                        val.isEmpty) &&
                                                    isRequired) {
                                                  if (val!.trim().isEmpty) {
                                                    return translate(
                                                        'designation_invalid');
                                                  }
                                                  return translate(
                                                      'field_required');
                                                }
                                                return null;
                                              },
                                            ),
                                          const Gap(defaultPadding / 2),
                                          // ======== Interest ============

                                          if (regFields.fieldDisplayName
                                              .contains('Interests'))
                                            ValueListenableBuilder<bool>(
                                              valueListenable: hasCheckedList,
                                              builder: (context, hasCheckedList,
                                                  child) {
                                                return Column(
                                                  children: [
                                                    _SectorChooser(
                                                      sectors: sectors,
                                                      sectionName: regFields
                                                          .fieldDisplayName,
                                                      darkColor: darkColor!,
                                                      onChanged: (val) {
                                                        sectorStr = val;
                                                      },
                                                      validator: (val) {
                                                        if ((val == null ||
                                                                val.isEmpty) &&
                                                            isRequired) {
                                                          return translate(
                                                              'field_required');
                                                        }
                                                        return null;
                                                      },
                                                      isRequired: isRequired,
                                                      setHasCheckedList:
                                                          setHasCheckedList,
                                                    ),
                                                    isRequired
                                                        ? ShowRequiredLabel(
                                                            hasCheckedList)
                                                        : const SizedBox(),
                                                  ],
                                                );
                                              },
                                            ),

                                          if (!regFields.fieldDisplayName
                                                  .contains('Email') &&
                                              !regFields.fieldDisplayName
                                                  .contains('Company') &&
                                              !regFields.fieldDisplayName
                                                  .contains('Designation') &&
                                              !regFields.fieldDisplayName
                                                  .contains('Interests'))
                                            ValueListenableBuilder<bool>(
                                              valueListenable: hasCheckedList,
                                              builder: (context, hasCheckedList,
                                                  child) {
                                                return Column(
                                                  children: [
                                                    _SectorChooser(
                                                      sectors: sectors,
                                                      sectionName: regFields
                                                          .fieldDisplayName,
                                                      darkColor: darkColor!,
                                                      onChanged: (val) {
                                                        sectorStr = val;
                                                      },
                                                      validator: (val) {
                                                        if ((val == null ||
                                                                val.isEmpty) &&
                                                            isRequired) {
                                                          return translate(
                                                              'field_required');
                                                        }
                                                        return null;
                                                      },
                                                      isRequired: isRequired,
                                                      setHasCheckedList:
                                                          setHasCheckedList,
                                                    ),
                                                    isRequired
                                                        ? ShowRequiredLabel(
                                                            hasCheckedList)
                                                        : const SizedBox(),
                                                  ],
                                                );
                                              },
                                            ),
                                        ],
                                      );
                                    },
                                    separatorBuilder: (context, index) {
                                      return const Gap(defaultPadding);
                                    },
                                    itemCount: regFieldsList!.length,
                                  ),
                                  const SizedBox(height: defaultPadding),
                                ],
                              )
                            : const SizedBox.shrink(),
                        // ======== states ============

                        Row(
                          children: [
                            Expanded(
                              child: IgnorePointer(
                                ignoring: isLoading,
                                child: DropdownButtonFormField<String>(
                                  initialValue: selectedState,
                                  isExpanded: true,
                                  items: statesListTitles
                                      .map(
                                        (ent) => DropdownMenuItem<String>(
                                          value: ent,
                                          child: Text(
                                            ent,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (val) {
                                    if (val != null) {
                                      setState(() {
                                        selectedStateIndex =
                                            statesListTitles.indexOf(val);

                                        selectedDistrictIndex = 0;
                                      });
                                    }
                                  },
                                  decoration: InputDecoration(
                                    labelText: translate('state'),
                                  ),
                                  style: TextStyle(
                                    color: darkColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  iconEnabledColor: darkColor,
                                ),
                              ),
                            ),
                            const SizedBox(width: defaultPadding / 2),
                            Expanded(
                              child: IgnorePointer(
                                ignoring: isLoading,
                                child: DropdownButtonFormField<String>(
                                  initialValue: selectedDistrict,
                                  isExpanded: true,
                                  items: distList[selectedStateIndex]
                                      .map(
                                        (e) => DropdownMenuItem<String>(
                                          value: e,
                                          child: Text(
                                            e,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (val) {
                                    if (val != null) {
                                      setState(() {
                                        selectedDistrictIndex =
                                            distList[selectedStateIndex]
                                                .indexOf(val);
                                      });
                                    }
                                  },
                                  decoration: InputDecoration(
                                    labelText: translate('district'),
                                  ),
                                  style: TextStyle(
                                    color: darkColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  iconEnabledColor: darkColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const Gap(defaultPadding),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget imageView(BuildContext context) {
    if (assignToMe) {
      if (context.read<HomeScreenProvider>().profile!.userProfile!.imageUrl !=
              null &&
          context
              .read<HomeScreenProvider>()
              .profile!
              .userProfile!
              .imageUrl!
              .isNotEmpty) {
        selectedImageUrl =
            context.read<HomeScreenProvider>().profile!.userProfile!.imageUrl!;

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: defaultPadding / 2),
          child: CircleAvatar(
            backgroundImage: Image.network(context
                    .read<HomeScreenProvider>()
                    .profile!
                    .userProfile!
                    .imageUrl!)
                .image,
            backgroundColor: Colors.white10,
            radius: 50,
          ),
        );
      }
    }

    if (pickedImage != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: defaultPadding / 2),
        child: CircleAvatar(
          backgroundImage: Image.memory(pickedImage!).image,
          backgroundColor: Colors.white10,
          radius: 50,
        ),
      );
    }

    return const _AddPhotoWidget();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        pop(context, true);

        return false;
      },
      child: Scaffold(
        backgroundColor: lightColor,
        appBar: AppBar(
          toolbarTextStyle: const TextStyle(
            fontSize: 16,
            color: grey,
          ),
          leading: IconButton(
            onPressed: () {
              pop(context, true);
            },
            icon: const Icon(Icons.arrow_back_ios_new),
          ),
          title: Text(
            'Assign ${_currentTkt.ticketTypeName} Ticket',
            style: TextStyle(
              color: strToColor(_currentTkt.ticketPrimaryColor!),
            ),
          ),
          titleTextStyle: const TextStyle(
            color: singleEntry,
            fontWeight: FontWeight.bold,
          ),
          backgroundColor: lightColor,
          centerTitle: false,
          elevation: 1,
          bottom: MyLinearIndicator(
            show: isAssigningTicket,
            bgColor: darkColor,
            fgColor: lightColor,
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(
                right: defaultPadding,
              ),
              child: Text(
                  '${context.read<FormProvider>().formPage}/${_ticketList.length}'),
            ),
          ],
        ),
        body: Consumer<FormProvider>(
          builder: (context, state, _) {
            return ticketFormWidgetBody(state);
          },
        ),
        bottomNavigationBar: Container(
          height: 80,
          padding: const EdgeInsets.symmetric(
            horizontal: defaultPadding * 2,
            vertical: defaultPadding / 2,
          ),
          child: ElevatedButton(
            onPressed: confirm,
            style: ElevatedButton.styleFrom(backgroundColor: darkColor),
            child: WText(
              translate('confirm_btn_text'),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> confirm() async {
    FocusScope.of(context).unfocus();
    if (_formKey[_initialIndex].currentState!.validate() &&
        hasCheckedList.value) {
      /// Removed multi entry profile upload non-mandatory
      /* if ((selectedImageUrl == null || selectedImageUrl == '') &&
        pickedImage == null &&
        _currentTkt.ticketType == TicketType.multi) {
      snak(context, 'Multi Entry Ticket requires image');

      return;
    } */

      final bool? confirm;

      bool? agreeSelfAssign;

      ProgressDialog pd = ProgressDialog(context: context);

      pd.show(msg: 'Please wait...');

      try {
        if (context
                    .read<HomeScreenProvider>()
                    .profile!
                    .userProfile!
                    .mobile1!
                    .contains(mobileController.text) &&
                await KisanEvent.isAssignedToMeAgain(
                  context
                      .read<HomeScreenProvider>()
                      .profile!
                      .userProfile!
                      .mobile1!,
                  _currentTkt.eventId,
                ) ||
            await KisanEvent.isAssignedToMeAgain(
              mobileController.text,
              _currentTkt.eventId,
            )) {
          if (!mounted) return;
          agreeSelfAssign = await alreadyAssignedDialog(context);

          if (agreeSelfAssign == true) {
            if (!mounted) return;
            confirm = await confirmDialog(context);

            pd.close();

            if (confirm == true) {
              logger.i('confirm $confirm');

              setState(() {
                isAssigningTicket = true;
              });

              if ((selectedImageUrl == null || selectedImageUrl != '') &&
                  pickedImage != null) {
                if (!mounted) return;
                selectedImageUrl = await KisanEvent.uploadFile(
                    pickedImage!,
                    context
                        .read<HomeScreenProvider>()
                        .profile!
                        .userProfile!
                        .user!);
              }

              final success = await KisanEvent.assignTicket(
                firstName: fnameController.text,
                lastName: lnameController.text,
                state: selectedState,
                city: selectedDistrict,
                imageUrl: selectedImageUrl,
                mobile: mobileController.text,
                email: filledEmail,
                company: filledCompany,
                designation: filledDesignation,
                interest: sectorStr,
                ticketCode: _currentTkt.ticketCode!,
                isAssign: 1 /* assignToMe ? 1 : 0 */,
                isPhoneContact: isPhoneContact
                    ? 1
                    : assignToMe
                        ? 0
                        : 1,
                registerPeopleColumnName: registerPeopleColumnName ?? '',
              );

              if (success) {
                if (!mounted) return;
                snak(context, translate('ticket_assign_success'));
                if (context
                    .read<HomeScreenProvider>()
                    .profile!
                    .userProfile!
                    .mobile1!
                    .contains(mobileController.text)) {}

                context.read<HomeScreenProvider>().getAppStart();

                _initialIndex++;

                if (_initialIndex < tickets.length) {
                  tappedIndex = tappedIndex + 1;

                  context.read<FormProvider>().changePageFromInt(_initialIndex);
                  resetForm();
                  changePageView(_initialIndex);
                } else {
                  Future.delayed(const Duration(milliseconds: 1500), () {
                    if (!mounted) return;
                    pop(context, true);
                  });
                }
              } else {
                if (!mounted) return;
                snak(context, translate('couldnt_assign_ticket'));
              }

              setState(() {
                isAssigningTicket = false;
              });
            }
          }
        } else {
          if (!mounted) return;
          confirm = await confirmDialog(context);

          pd.close();

          if (confirm == true) {
            logger.i('confirm $confirm');

            setState(() {
              isAssigningTicket = true;
            });

            if ((selectedImageUrl == null || selectedImageUrl != '') &&
                pickedImage != null) {
              if (!mounted) return;
              selectedImageUrl = await KisanEvent.uploadFile(
                  pickedImage!,
                  context
                      .read<HomeScreenProvider>()
                      .profile!
                      .userProfile!
                      .user!);
            }

            final success = await KisanEvent.assignTicket(
              firstName: fnameController.text,
              lastName: lnameController.text,
              state: selectedState,
              city: selectedDistrict,
              imageUrl: selectedImageUrl,
              mobile: mobileController.text,
              email: filledEmail,
              company: filledCompany,
              designation: filledDesignation,
              interest: sectorStr,
              ticketCode: _currentTkt.ticketCode!,
              isAssign: 1 /* assignToMe ? 1 : 0 */,
              isPhoneContact: isPhoneContact
                  ? 1
                  : assignToMe
                      ? 0
                      : 1,
              registerPeopleColumnName: registerPeopleColumnName ?? '',
            );

            if (success) {
              if (!mounted) return;
              snak(context, translate('ticket_assign_success'));

              if (context
                  .read<HomeScreenProvider>()
                  .profile!
                  .userProfile!
                  .mobile1!
                  .contains(mobileController.text)) {}

              context.read<HomeScreenProvider>().getAppStart();

              _initialIndex++;

              if (_initialIndex < tickets.length) {
                tappedIndex = tappedIndex + 1;

                context.read<FormProvider>().changePageFromInt(_initialIndex);
                resetForm();
                changePageView(_initialIndex);
              } else {
                Future.delayed(const Duration(milliseconds: 1500), () {
                  if (!mounted) return;
                  pop(context, true);
                });
              }
            } else {
              if (!mounted) return;
              snak(context, translate('couldnt_assign_ticket'));
            }

            setState(() {
              isAssigningTicket = false;
            });
          }
        }
        pd.close();
      } catch (e, s) {
        if (!mounted) return;
        snak(context, translate('something_went_wrong'));
        setState(() {
          isAssigningTicket = false;
        });

        logger.e(
          'Assign ticket api error',
          error: e,
          stackTrace: s,
        );
      }
    } else {
      snak(context, translate('fill_required_field'));
    }
  }

  Future<dynamic> confirmDialog(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (_) => SimpleDialog(
        alignment: Alignment.center,
        backgroundColor: lightColor,
        contentPadding: const EdgeInsets.fromLTRB(
          defaultPadding / 2,
          12.0,
          defaultPadding / 2,
          16.0,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        children: [
          Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: defaultPadding / 2),
                  Text(
                    translate('are_you_sure'),
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: defaultPadding),
                  Text(
                    translate('ticket_cannot_reassign'),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: defaultPadding),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context, false);
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: lightColor,
                        ),
                        child: Text(
                          translate('cancel'),
                          style: const TextStyle(
                            color: Colors.black,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.pop(context, true);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: darkColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: defaultPadding / 2,
                              vertical: defaultPadding / 2),
                          child: Text(
                            translate('yes_confirm'),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Positioned(
                top: -5,
                right: -5,
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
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
      ),
    );
  }

  Future<dynamic> alreadyAssignedDialog(BuildContext context) {
    return showModalBottomSheet(
      backgroundColor: white,
      context: context,
      builder: (_) => Stack(
        children: [
          Container(
            height: 300,
            padding: const EdgeInsets.only(
              left: defaultPadding * 1.2,
              right: defaultPadding * 1.2,
              top: defaultPadding * 2,
              bottom: defaultPadding,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  translate('ticket_already_assigned'),
                  style: TextStyle(
                    color: darkColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: defaultPadding * 2),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: _currentTkt.ticketType == TicketType.multi
                            ? translate('multi_ticket_assigned')
                            : translate('single_ticket_assigned'),
                      ),
                      TextSpan(
                        text: '\n+91 ${mobileController.text}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  style: const TextStyle(),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: defaultPadding),
                Text(
                  _currentTkt.ticketType == TicketType.multi
                      ? translate(
                          'multi_ticket_assigned_msg') /* You can assign this ticket to others. */
                      : translate('single_ticket_assigned_msg'),
                  style: const TextStyle(),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: defaultPadding),
                const Spacer(),
                _currentTkt.ticketType == TicketType.single
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context, false);
                            },
                            child: Text(
                              translate('cancel'),
                              style: const TextStyle(
                                color: Colors.black,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.pop(context, true);
                            },
                            child: Container(
                              alignment: Alignment.center,
                              width: 100,
                              decoration: BoxDecoration(
                                color: darkColor,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: defaultPadding / 2,
                                vertical: defaultPadding / 2,
                              ),
                              child: Text(
                                translate('assign_btn_text'),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context, false);
                            },
                            child: Text(
                              translate('cancel'),
                              style: const TextStyle(
                                color: Colors.black,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.pop(context, true);
                            },
                            child: Container(
                              alignment: Alignment.center,
                              width: 100,
                              decoration: BoxDecoration(
                                color: darkColor,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: defaultPadding / 2,
                                vertical: defaultPadding / 2,
                              ),
                              child: Text(
                                translate('assign_btn_text'),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
              ],
            ),
          ),
          Positioned(
            right: 8,
            top: 8,
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Padding(
                padding: EdgeInsets.all(defaultPadding / 4),
                child: Icon(
                  Icons.cancel_rounded,
                  size: 29,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> pickImage() async {
    final ImageSource? source = await addPhotoOptionsDialog(context);

    if (source == null) {
      return;
    }
    final pickedFile = await ImagePicker().pickImage(
      source: source,
      maxWidth: 500,
      maxHeight: 500,
    );

    late String uploadedBlobUrl;

    if (pickedFile != null) {
      uploadedBlobUrl = pickedFile.path;

      if (!mounted) return;
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: uploadedBlobUrl,
        compressFormat: ImageCompressFormat.png,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
        compressQuality: 10,
        uiSettings: cropperUISettings(context),
      );

      if (croppedFile != null) {
        final convertedToUIntList = await croppedFile.readAsBytes();

        setState(() {
          logger.i('Setting');
          assignToMe = false;
          pickedImage = convertedToUIntList;
        });
      }
    }
  }

  void resetForm() {
    selectedImageUrl = null;
    pickedImage = null;
    fnameController.clear();
    lnameController.clear();
    mobileController.clear();
    textFieldController.clear();
    regFieldsList!.clear();

    selectedStateIndex = 0;
    selectedDistrictIndex = 0;

    if (assignToMe) {
      assignToMe = false;
    }

    if (isPhoneContact) {
      isPhoneContact = false;
    }
  }

  /// A method that launches the SelectionScreen and awaits the result from
  /// Navigator.pop.
  Future<void> _navigateAndDisplaySelection(BuildContext context) async {
    // Navigator.push returns a Future that completes after calling
    // Navigator.pop on the Selection Screen.
    // result = await Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => const SelectContactScreen()),
    // );

    // When a BuildContext is used from a StatefulWidget, the mounted property
    // must be checked after an asynchronous gap.
    if (!context.mounted) return;

    // After the Selection Screen returns a result, hide any previous snackbars
    // and show the new result.
    // if (result != null) {
    //   ScaffoldMessenger.of(context)
    //     ..removeCurrentSnackBar()
    //     ..showSnackBar(
    //         SnackBar(content: Text(translate('details_fetch_success'))));
    // }
  }
}

class ShowRequiredLabel extends StatelessWidget {
  const ShowRequiredLabel(this.hasCheckedList, {super.key});

  final bool hasCheckedList;

  @override
  Widget build(BuildContext context) {
    return hasCheckedList
        ? const SizedBox()
        : Container(
            padding: const EdgeInsets.only(top: defaultPadding / 2),
            alignment: Alignment.centerLeft,
            child: Text(
              'You must check at least one option from above list',
              style: TextStyle(
                color: red.shade700,
                fontSize: 11,
              ),
            ),
          );
  }
}

class _SectorChooser extends StatefulWidget {
  const _SectorChooser({
    required this.sectors,
    required this.onChanged,
    required this.sectionName,
    required this.validator,
    required this.darkColor,
    this.isRequired = false,
    required this.setHasCheckedList,
  });

  final String sectionName;
  final String? Function(String?)? validator;

  final List<String> sectors;
  final ValueChanged<String> onChanged;

  final ValueChanged<bool> setHasCheckedList;

  final Color? darkColor;
  final bool isRequired;

  @override
  State<_SectorChooser> createState() => _SectorChooserState();
}

class _SectorChooserState extends State<_SectorChooser> {
  late List<Sector> sectors;

  @override
  void initState() {
    super.initState();

    sectors = Sector.sectorsFromStrings(widget.sectors);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        RichText(
          text: TextSpan(
            text: widget.sectionName,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: black,
            ),
            children: [
              TextSpan(
                text: widget.isRequired ? ' *' : '',
                style: const TextStyle(color: Colors.red),
              )
            ],
          ),
        ),
        Flexible(
          child: GridView(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 2.5,
            ),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: sectors
                .map(
                  (e) => Row(
                    children: [
                      Transform.scale(
                        scale: 1.2,
                        child: Checkbox(
                          value: e.choosen,
                          fillColor: WidgetStatePropertyAll(e.choosen
                              ? widget.darkColor
                              : Colors.transparent),
                          onChanged: (val) {
                            FocusScope.of(context).unfocus();
                            setState(() {
                              int index = sectors.indexOf(e);

                              sectors[index] =
                                  sectors[index].copyWith(choosen: val);
                            });
                            notify();
                          },
                        ),
                      ),
                      Flexible(
                        child: InkWell(
                          onTap: () {
                            FocusScope.of(context).unfocus();
                            setState(() {
                              int index = sectors.indexOf(e);

                              sectors[index] = sectors[index]
                                  .copyWith(choosen: !sectors[index].choosen);
                            });
                            notify();
                          },
                          child: Text(
                            e.name,
                            style: TextStyle(
                              color: e.choosen ? widget.darkColor : null,
                              fontWeight: e.choosen ? FontWeight.bold : null,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  void notify() {
    List<String> selectedSectorsList = [];

    for (final s in sectors) {
      if (s.choosen) {
        selectedSectorsList.add(s.name);
      }
    }

    widget.onChanged(selectedSectorsList.join(','));
    widget.validator!(
        selectedSectorsList.isNotEmpty ? selectedSectorsList.first : null);
    widget.setHasCheckedList(selectedSectorsList.isNotEmpty ? true : false);
  }
}

class Sector extends Equatable {
  const Sector({
    required this.name,
    required this.choosen,
  });

  final String name;
  final bool choosen;

  Sector copyWith({
    String? name,
    bool? choosen,
  }) {
    return Sector(
      name: name ?? this.name,
      choosen: choosen ?? this.choosen,
    );
  }

  static List<Sector> sectorsFromStrings(List<String> sectorStringList) {
    final sectors = <Sector>[];

    for (final s in sectorStringList) {
      sectors.add(Sector(name: s, choosen: false));
    }

    return sectors;
  }

  @override
  List<Object?> get props => [
        name,
        choosen,
      ];
}

class FillStatusWidget extends StatelessWidget {
  const FillStatusWidget({
    super.key,
    required this.assignToMe,
    required this.isPhoneContact,
  });

  final bool assignToMe, isPhoneContact;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        assignToMe || isPhoneContact
            ? Transform.rotate(
                angle: 0.3,
                child: const Icon(
                  Icons.bolt,
                  color: yellow,
                ),
              )
            : const Gap(0),
        Text(
          assignToMe == false && isPhoneContact == false
              ? translate('add_manually')
              : assignToMe
                  ? "pre_filled_profile".tr()
                  : 'pre_filled_contact'.tr(),
          style: TextStyle(
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _HeaderButton extends StatelessWidget {
  const _HeaderButton({
    required this.text,
    required this.icon,
    required this.color,
    required this.onTap,
    this.highlited = false,
    this.showTick = false,
    this.overlay = false,
  });
  final String text;
  final Widget icon;
  final Color color;

  final bool overlay;

  final VoidCallback onTap;

  final bool highlited;

  final bool showTick;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        FocusScope.of(context).unfocus();
        onTap();
      },
      borderRadius: BorderRadius.circular(15),
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          Opacity(
            opacity: overlay ? 0.6 : 1,
            child: Container(
              width: double.maxFinite,
              padding: const EdgeInsets.symmetric(vertical: defaultPadding / 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: highlited ? color : white,
                border: Border.all(
                  color: color,
                  width: 2,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  icon,
                  const SizedBox(height: defaultPadding / 4),
                  Text(
                    text,
                    style: TextStyle(
                      color: highlited ? white : color,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (showTick)
            const Icon(
              Icons.check_circle,
              color: Colors.white,
            ),
        ],
      ),
    );
  }
}

class _OrWidget extends StatelessWidget {
  const _OrWidget();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: DottedLine(dashColor: Colors.grey.shade700),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding / 2),
          child: Text(
            translate('or_new'),
            style: TextStyle(
              color: Colors.grey.shade700,
            ),
          ),
        ),
        Expanded(
          child: DottedLine(
            dashColor: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }
}

class _AddPhotoWidget extends StatelessWidget {
  const _AddPhotoWidget();

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: CircularDottedBorderOptions(
        color: Colors.grey.shade700,
        dashPattern: const [7, 5],
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: white,
          shape: BoxShape.circle,
        ),
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.add_rounded,
              size: 30,
            ),
            const SizedBox(
              height: defaultPadding / 6,
            ),
            Text(
              'Add\nPhoto',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }
}
