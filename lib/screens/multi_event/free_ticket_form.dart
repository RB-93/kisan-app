import 'package:email_validator/email_validator.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/screens/multi_event/ticket_detail_screen.dart';
import 'package:kisan_lite/screens/multi_event/ticket_form.dart';
import 'package:provider/provider.dart';
import 'package:sn_progress_dialog/progress_dialog.dart';

import '../../helpers/logger.dart';
import '../../helpers/multi_event/kisan_register/kisan_register.dart';
import '../../helpers/multi_event/kisan_register/model/ticket_form_fields.dart';
import '../../helpers/navigation_helpers.dart';
import '../../helpers/pop_ups.dart';
import '../../helpers/state_city.dart';
import '../../localisation/languages.dart';
import '../../providers/homescreen_provider.dart';
import '../../widgets/my_linear_indicator.dart';
import '../../widgets/white_text.dart';

class FreeTicketForm extends StatefulWidget {
  const FreeTicketForm({
    super.key,
    required this.darkColor,
    required this.lightColor,
  });

  final Color darkColor;
  final Color lightColor;

  @override
  State<FreeTicketForm> createState() => _FreeTicketFormState();
}

class _FreeTicketFormState extends State<FreeTicketForm> {
  bool isAssigningTicket = false;

  final GlobalKey<FormState> _formKey = GlobalKey();

  Uint8List? pickedImage;

  bool assignToMe = false;

  bool alreadyAssignedToUser = false;

  bool isPhoneContact = false;

  bool isLoading = false;

  String? selectedImageUrl;

  String filledEmail = '';
  String filledCompany = '';
  String filledDesignation = '';

  String sectorStr = '';

  List<String> sectors = [];

  List<TicketFormField>? regFieldsList = [];
  String? registerPeopleColumnName;

  TextEditingController fnameController = TextEditingController();
  TextEditingController lnameController = TextEditingController();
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

  String get selectedState => statesListTitles[selectedStateIndex];
  String get selectedDistrict =>
      distList[selectedStateIndex][selectedDistrictIndex];

  late ValueNotifier<bool> hasCheckedList;

  void setHasCheckedList(bool value) {
    hasCheckedList.value = value;
  }

  @override
  void initState() {
    // initAssignToMe();
    // KisanEvent.getRegistrationFields();
    _init();

    super.initState();
  }

  void _init() {
    hasCheckedList = ValueNotifier(false);

    for (final i in KisanEvent.registrationFieldList) {
      regFieldsList!.add(i);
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

    final currentUser = context.read<HomeScreenProvider>().profile;

    fnameController.text = currentUser!.firstName!;
    lnameController.text = currentUser.lastName!;

    if (currentUser.userProfile!.imageUrl != null &&
        currentUser.userProfile!.imageUrl!.isNotEmpty) {
      selectedImageUrl = currentUser.userProfile!.imageUrl;
    }

    try {
      setState(() {
        selectedStateIndex =
            statesListTitles.indexOf(currentUser.userProfile!.state!);
        selectedDistrictIndex = distList[selectedStateIndex]
            .indexOf(currentUser.userProfile!.city!);
      });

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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.lightColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
        title: Text(
          translate('get_ticket'),
          style: TextStyle(
            color: widget.darkColor,
          ),
        ),
        backgroundColor: widget.lightColor,
        centerTitle: false,
        elevation: 1,
        bottom: MyLinearIndicator(
          show: isAssigningTicket,
          bgColor: widget.darkColor,
          fgColor: widget.lightColor,
        ),
      ),
      body: ticketFormWidgetBody(),
      bottomNavigationBar: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(
          horizontal: defaultPadding * 2,
          vertical: defaultPadding / 2,
        ),
        child: ElevatedButton(
          onPressed: submit,
          style: ElevatedButton.styleFrom(backgroundColor: widget.darkColor),
          child: WText(
            translate('submit'),
          ),
        ),
      ),
    );
  }

  Future<void> submit() async {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState!.validate() && hasCheckedList.value) {
      /// Removed multi entry profile upload non-mandatory
      /* if ((selectedImageUrl == null || selectedImageUrl == '') &&
        pickedImage == null &&
        _currentTkt.ticketType == TicketType.multi) {
      snak(context, 'Multi Entry Ticket requires image');

      return;
    } */

      ProgressDialog pd = ProgressDialog(context: context);

      pd.show(msg: 'Generating ticket...');

      try {
        final ticket = await KisanEvent.getFreeTicket(
            email: filledEmail,
            company: filledCompany,
            designation: filledDesignation,
            interest: sectorStr,
            registerPeopleColumnName: registerPeopleColumnName!);

        pd.close();

        if (!mounted) return;
        final bool? result = await push(
            context,
            TicketDetailScreen.single(
              ticket: ticket,
              showConfettie: true,
            ));
        if (result ?? false) {
          if (!mounted) return;
          context.read<HomeScreenProvider>().getAppStart();
          // Popping last route - FreeTicketForm Screen from route-stack
          pop(context, true);
        }
      } catch (e, s) {
        if (!mounted) return;
        snak(context, translate('something_went_wrong'));
        pd.close();
        logger.e(
          'Free ticket error',
          error: e,
          stackTrace: s,
        );
      }
    } else {
      snak(context, translate('fill_required_field'));
    }
  }

  Widget ticketFormWidgetBody() {
    return SingleChildScrollView(
      child: Container(
        color: widget.lightColor,
        padding: const EdgeInsets.all(defaultPadding),
        child: Column(
          children: [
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
                    color: widget.darkColor,
                    fontWeight: FontWeight.w400,
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: widget.darkColor,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(defaultBorderRadius),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: widget.darkColor,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(defaultBorderRadius),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: widget.darkColor,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(defaultBorderRadius),
                  ),
                ),
                textSelectionTheme: TextSelectionThemeData(
                  cursorColor: widget.darkColor,
                  selectionColor: widget.darkColor.withValues(alpha: 0.5),
                  selectionHandleColor: widget.darkColor,
                ),
                primaryTextTheme: TextTheme(
                  labelMedium: TextStyle(
                    color: widget.darkColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                checkboxTheme: CheckboxThemeData(
                  fillColor: WidgetStateProperty.all(widget.darkColor),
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
                key: _formKey,
                child: Column(
                  children: [
                    imageView(context),
                    Row(
                      children: [
                        // ======== first name ============
                        Expanded(
                          child: TextFormField(
                            controller: fnameController,
                            enabled: false,
                            textCapitalization: TextCapitalization.words,
                            onEditingComplete: () {
                              FocusScope.of(context).unfocus();
                            },
                            style: TextStyle(
                              color: widget.darkColor,
                              fontWeight: FontWeight.bold,
                            ),
                            decoration: InputDecoration(
                              label: RichText(
                                text: TextSpan(
                                    text: translate('hint_text_firstName'),
                                    style: TextStyle(
                                      color: widget.darkColor,
                                    ),
                                    children: const [
                                      TextSpan(
                                          text: ' *',
                                          style: TextStyle(color: Colors.red))
                                    ]),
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
                            enabled: false,
                            textCapitalization: TextCapitalization.words,
                            onEditingComplete: () {
                              FocusScope.of(context).unfocus();
                            },
                            style: TextStyle(
                              color: widget.darkColor,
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
                                    color: widget.darkColor,
                                  ),
                                  children: const [
                                    TextSpan(
                                      text: ' *',
                                      style: TextStyle(color: Colors.red),
                                    )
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
                    regFieldsList!.isNotEmpty
                        ? Column(
                            children: [
                              ListView.separated(
                                shrinkWrap: true,
                                primary: false,
                                itemBuilder: (context, index) {
                                  final regFields = regFieldsList![index];

                                  bool isRequired = regFields.fieldIsRequired;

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
                                                text:
                                                    regFields.fieldDisplayName,
                                                style: TextStyle(
                                                  color: widget.darkColor,
                                                ),
                                                children: [
                                                  TextSpan(
                                                    text:
                                                        isRequired ? ' *' : '',
                                                    style: const TextStyle(
                                                        color: Colors.red),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            hintText: translate('email'),
                                          ),
                                          onEditingComplete: () {
                                            FocusScope.of(context).unfocus();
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
                                              bool isValid =
                                                  RegExp(regex).hasMatch(val);
                                              bool isValidPackage =
                                                  EmailValidator.validate(val);

                                              if (!isValid || !isValidPackage) {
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
                                                text:
                                                    regFields.fieldDisplayName,
                                                style: TextStyle(
                                                  color: widget.darkColor,
                                                ),
                                                children: [
                                                  TextSpan(
                                                    text:
                                                        isRequired ? ' *' : '',
                                                    style: const TextStyle(
                                                        color: Colors.red),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            hintText: translate('name_company'),
                                          ),
                                          style: TextStyle(
                                            color: widget.darkColor,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          inputFormatters: [
                                            LengthLimitingTextInputFormatter(
                                                100),

                                            FilteringTextInputFormatter(
                                              RegExp(
                                                  '[a-z A-Z \u0900-\u097F ]'),
                                              allow: true,
                                              // replacementString: ' ',
                                            ),
                                            // Restrict consecutive spaces
                                            FilteringTextInputFormatter.deny(
                                                '  '),
                                          ],
                                          onEditingComplete: () {
                                            FocusScope.of(context).unfocus();
                                          },
                                          onChanged: (val) {
                                            filledCompany = val;
                                          },
                                          validator: (val) {
                                            if ((val == null || val.isEmpty) &&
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
                                                    color: widget.darkColor,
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
                                                  translate('occupation')),
                                          inputFormatters: [
                                            LengthLimitingTextInputFormatter(
                                                50),

                                            FilteringTextInputFormatter(
                                              RegExp('[a-z A-Z \u0900-\u097F]'),
                                              allow: true,
                                            ),
                                            // Restrict consecutive spaces
                                            FilteringTextInputFormatter.deny(
                                                '  '),
                                          ],
                                          onChanged: (val) {
                                            filledDesignation = val;
                                          },
                                          validator: (val) {
                                            if ((val == null || val.isEmpty) &&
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
                                          builder:
                                              (context, hasCheckedList, child) {
                                            return Column(
                                              children: [
                                                _SectorChooser(
                                                  sectors: sectors,
                                                  sectionName: regFields
                                                      .fieldDisplayName,
                                                  darkColor: widget.darkColor,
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
                                          builder:
                                              (context, hasCheckedList, child) {
                                            return Column(
                                              children: [
                                                _SectorChooser(
                                                  sectors: sectors,
                                                  sectionName: regFields
                                                      .fieldDisplayName,
                                                  darkColor: widget.darkColor,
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
                              items: [
                                DropdownMenuItem<String>(
                                  value: selectedState,
                                  child: Text(
                                    selectedState,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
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
                                color: widget.darkColor,
                                fontWeight: FontWeight.bold,
                              ),
                              iconEnabledColor: widget.darkColor,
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
                              items: [
                                DropdownMenuItem<String>(
                                  value: selectedDistrict,
                                  child: Text(
                                    selectedDistrict,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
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
                                color: widget.darkColor,
                                fontWeight: FontWeight.bold,
                              ),
                              iconEnabledColor: widget.darkColor,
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
  }

  Widget imageView(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: defaultPadding / 2),
      child: CircleAvatar(
        backgroundImage:
            selectedImageUrl != null && selectedImageUrl!.isNotEmpty
                ? Image.network(selectedImageUrl!).image
                : const AssetImage('assets/images/default_profile.png'),
        backgroundColor: Colors.white10,
        radius: 50,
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
              ),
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
                            )),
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