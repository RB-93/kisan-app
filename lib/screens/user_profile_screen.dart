import 'dart:developer';

import 'package:email_validator/email_validator.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kisan_lite/environments/environment.dart';
import 'package:kisan_lite/helpers/cropper/cropper_helper.dart';
import 'package:kisan_lite/helpers/device_size/size_config.dart';
import 'package:kisan_lite/helpers/logger.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/screens/account_delete_success_screen.dart';
import 'package:kisan_lite/screens/otp_screen.dart';
import 'package:kisan_lite/screens/user_exist_screen.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../apis/apis.dart';
import '../constants.dart';
// import '../environments/deeplink_env.dart';
import '../helpers/multi_event/kisan_register/helper/constants.dart';
import '../helpers/pop_ups.dart';
import '../helpers/state_city.dart';
import '../localisation/languages.dart';
import '../providers/homescreen_provider.dart';
import '../providers/login_info.dart';
import '../providers/login_provider.dart';
import '../widgets/add_photo_image_dialog.dart';
import '../widgets/my_linear_indicator.dart';
import '../widgets/white_text.dart';

enum UserProfileType { create, edit }

final Map<String, bool> selectedReasonList = {};
String otherTextInput = '';

class UserProfileScreen extends StatefulWidget {
  final UserProfileType userProfileType;
  final bool forceEdit;
  // final bool isFromDeeplink;
  const UserProfileScreen({
    super.key,
    required this.userProfileType,
    this.forceEdit = false,
    // this.isFromDeeplink = false,
  });

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  bool isLoading = false;

  int selectedStateIndex = 0;
  int selectedDistrictIndex = 0;

  String? imageUrl;
  String get selectedState => statesListTitles[selectedStateIndex];
  String get selectedDistrict =>
      distList[selectedStateIndex][selectedDistrictIndex];

  final _formKey = GlobalKey<FormState>();
  TextEditingController fnameController = TextEditingController();
  TextEditingController lnameController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  Uint8List? pickedImagebytes;
  String? croppedFilePath;
  // String? googleImageUrl;

  String emailSource = 'manual';

  bool optedForWhatsapp = false;

  String? verifiedEmail;

  final GoogleSignIn gSign = GoogleSignIn.instance;

  void updateVerificationStatus() {
    if (verifiedEmail == null) {
      return;
    }

    if (emailController.text.trim() == verifiedEmail) {
      emailSource = 'google';
    } else {
      emailSource = 'manual';
    }
    setState(() {});
  }

  @override
  void initState() {
    // if (widget.isFromDeeplink == true) {
    //   DeeplinkEnv.deeplink = false;
    // }
    super.initState();
    imageCache.clear();
    initProfile();
  }

  void initProfile() {
    switch (widget.userProfileType) {
      case UserProfileType.edit:
        {
          final profile = context.read<HomeScreenProvider>().profile!;

          fnameController.text = profile.firstName ?? '';

          lnameController.text = profile.lastName ?? '';

          emailController.text = profile.email ?? '';

          optedForWhatsapp = profile.userProfile!.whatsappOptInStatus ?? false;

          if (profile.userProfile!.imageUrl != null &&
              profile.userProfile!.imageUrl!.isNotEmpty) {
            imageUrl = profile.userProfile!.imageUrl!;
          }

          if (profile.userProfile!.emailSource == 'google') {
            emailSource = 'google';
            if (profile.email == null || profile.email!.isEmpty) {
              emailSource = 'manual';
            } else {
              verifiedEmail = profile.email;
            }
          }

          try {
            selectedStateIndex = statesListTitles.indexOf(
              profile.userProfile!.state!,
            );
            selectedDistrictIndex = distList[selectedStateIndex].indexOf(
              profile.userProfile!.city!,
            );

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
        break;
      case UserProfileType.create:
        {
          if (context.read<MyProvider>().initialGoogleAccount != null) {
            final account = context.read<MyProvider>().initialGoogleAccount!;

            emailSource = 'google';
            verifiedEmail = account.email;

            if (account.displayName != null) {
              final splitted = (account.displayName!).split(' ');
              fnameController.text = splitted[0];

              if (splitted.length > 1) {
                lnameController.text = splitted[1];
              } else {
                lnameController.text = '';
              }
            }

            emailController.text = account.email;

            if (account.photoUrl != null) {
              setState(() {
                imageUrl = account.photoUrl!;
              });
            }
          }
        }
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.initialise(context);

    return WillPopScope(
      onWillPop: () async {
        if (widget.forceEdit) {
          return false;
        }
        // else if (widget.isFromDeeplink) {
        //   popAll(context);
        //   context.go('/home');
        //   return false;
        // }
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: green,
          title: Text(
            widget.userProfileType == UserProfileType.create
                ? 'create_profile'.tr()
                : 'edit_profile'.tr(),
            style: const TextStyle(color: white),
          ),
          bottom: MyLinearIndicator(show: isLoading),
          leading: !widget.forceEdit
              ? IconButton(
                  onPressed: () {
                    pop(context);
                  },
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: white,
                  ),
                )
              : const SizedBox(),
          actions: [
            if (widget.userProfileType == UserProfileType.edit &&
                !widget.forceEdit)
              PopupMenuButton(
                itemBuilder: (context) {
                  return [
                    PopupMenuItem(
                      onTap: () async {
                        await showModalBottomSheet<bool?>(
                          isScrollControlled: true,
                          useSafeArea: true,
                          context: context,
                          builder: (ctx) {
                            return DeleteAccountContentBottomSheet(context);
                          },
                        ).then((value) async {
                          if (value ?? false) {
                            if (!context.mounted) return;
                            await showModalBottomSheet<bool?>(
                              isScrollControlled: true,
                              useSafeArea: true,
                              context: context,
                              builder: (ctx) {
                                return DeleteAccountReasonBottomSheet(context);
                              },
                            ).then((value) {
                              if (value ?? false) {
                                if (!context.mounted) return;
                                _continueAccountDeletion(context);
                              }
                            });
                          }
                        });
                      },
                      child: ListTile(
                        iconColor: red.shade800,
                        leading: SvgPicture.asset(
                          'assets/icons/delete_icon.svg',
                        ),
                        title: const Text('Delete My Account'),
                        titleTextStyle: TextStyle(
                          fontSize: 18,
                          color: red.shade900,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ];
                },
                shadowColor: black.withValues(alpha: 0.7),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(defaultBorderRadius - 5),
                ),
                popUpAnimationStyle: AnimationStyle(
                  curve: Curves.slowMiddle,
                  duration: Durations.long4,
                ),
                position: PopupMenuPosition.under,
                surfaceTintColor: white,
                iconColor: white,
                iconSize: 30,
              ),
          ],
        ),
        body: Scrollbar(
          thumbVisibility: true,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: pickImage,
                        child: CircleAvatar(
                          radius: 61,
                          backgroundColor: Colors.black12,
                          child: CircleAvatar(
                            radius: 60,
                            backgroundColor: Colors.grey.shade200,
                            backgroundImage: imageView(),
                          ),
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.bolt_sharp,
                                color: Colors.yellow,
                              ),
                              Text(
                                'quick_fill'.tr(),
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15,
                                  color: Colors.grey.shade800,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: defaultPadding / 2),
                          InkWell(
                            onTap: googleButtonClicked,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: defaultPadding / 2,
                                horizontal: defaultPadding,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  defaultBorderRadius,
                                ),
                                border: Border.all(
                                  color: const Color(0xff518EF8),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    'assets/icons/google-icon.svg',
                                    height: 30,
                                  ),
                                  const SizedBox(width: defaultPadding / 4),
                                  const Text(
                                    'GOOGLE',
                                    style: TextStyle(
                                      color: Color(0xff518EF8),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: defaultPadding),
                          Container(width: 150, height: 1, color: Colors.grey),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: defaultPadding),
                  Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: fnameController,
                                onEditingComplete: () {
                                  FocusScope.of(context).unfocus();
                                },
                                decoration: InputDecoration(
                                  labelText: 'first_name_new'.tr(),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      defaultBorderRadius,
                                    ),
                                  ),
                                ),
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(40),
                                  FilteringTextInputFormatter.allow(
                                    RegExp("[a-z A-Z \u0900-\u097F]"),
                                  ),
                                ],
                                keyboardType: TextInputType.name,
                                textCapitalization: TextCapitalization.words,
                                validator: (val) {
                                  if (val == null || val.isEmpty) {
                                    return 'first_name_required'.tr();
                                  }
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: defaultPadding),
                            Expanded(
                              child: TextFormField(
                                controller: lnameController,
                                onEditingComplete: () {
                                  FocusScope.of(context).unfocus();
                                },
                                decoration: InputDecoration(
                                  labelText: 'last_name_new'.tr(),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      defaultBorderRadius,
                                    ),
                                  ),
                                ),
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(40),
                                  FilteringTextInputFormatter.allow(
                                    RegExp("[a-z A-Z \u0900-\u097F]"),
                                  ),
                                ],
                                keyboardType: TextInputType.name,
                                textCapitalization: TextCapitalization.words,
                                validator: (val) {
                                  if (val == null || val.isEmpty) {
                                    return 'last_name_required'.tr();
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: defaultPadding),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: emailController,
                                onChanged: (_) {
                                  updateVerificationStatus();
                                },
                                decoration: InputDecoration(
                                  labelText: 'email'.tr(),
                                  suffixIcon: Tooltip(
                                    triggerMode: TooltipTriggerMode.tap,
                                    message: emailSource == 'google'
                                        ? 'Email verified'
                                        : 'Email unverified',
                                    child: Icon(
                                      Icons.verified,
                                      color: emailSource == 'google'
                                          ? green
                                          : Colors.grey,
                                    ),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      defaultBorderRadius,
                                    ),
                                  ),
                                ),
                                keyboardType: TextInputType.emailAddress,
                                onEditingComplete: () {
                                  FocusScope.of(context).unfocus();
                                },
                                inputFormatters: [
                                  FilteringTextInputFormatter(
                                    RegExp("[a-z A-Z 0-9 @_.-]"),
                                    allow: true,
                                  ),
                                ],
                                validator: (val) {
                                  if (val != null && val.isNotEmpty) {
                                    const regex =
                                        r'^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+$';
                                    bool isValid = RegExp(regex).hasMatch(val);
                                    bool isValidPackage =
                                        EmailValidator.validate(val);

                                    if (!isValidPackage || !isValid) {
                                      return 'invalid_email'.tr();
                                    }
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: defaultPadding),
                  _GreyText('location_address'.tr()),
                  const SizedBox(height: defaultPadding),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IgnorePointer(
                        ignoring: isLoading,
                        child: DropdownButtonFormField<String>(
                          initialValue: selectedState,
                          isExpanded: true,
                          items: statesListTitles
                              .map(
                                (ent) => DropdownMenuItem<String>(
                                  value: ent,
                                  child: Text(ent),
                                ),
                              )
                              .toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() {
                                selectedStateIndex = statesListTitles.indexOf(
                                  val,
                                );

                                selectedDistrictIndex = 0;
                              });
                            }
                          },
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                defaultBorderRadius,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: defaultPadding),
                      IgnorePointer(
                        ignoring: isLoading,
                        child: DropdownButtonFormField<String>(
                          initialValue: selectedDistrict,
                          isExpanded: true,
                          items: distList[selectedStateIndex]
                              .map(
                                (e) => DropdownMenuItem<String>(
                                  value: e,
                                  child: Text(e),
                                ),
                              )
                              .toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() {
                                selectedDistrictIndex =
                                    distList[selectedStateIndex].indexOf(val);
                              });
                            }
                          },
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                defaultBorderRadius,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: defaultPadding),
                      if (widget.userProfileType == UserProfileType.edit)
                        IgnorePointer(
                          ignoring: isLoading,
                          child: CheckboxListTile(
                            value: optedForWhatsapp,
                            controlAffinity: ListTileControlAffinity.leading,
                            onChanged: (val) {
                              if (val != null) {
                                setState(() {
                                  optedForWhatsapp = val;
                                });
                              }
                            },
                            title: Text(
                              translate('receive_updates_on_whatsapp'),
                            ),
                            secondary: SvgPicture.asset(
                              'assets/icons/whatsapp_green.svg',
                              height: 30,
                            ),
                          ),
                        ),
                      if (widget.userProfileType == UserProfileType.edit)
                        const SizedBox(height: defaultPadding),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: Container(
          height: 80,
          padding: const EdgeInsets.symmetric(
            vertical: 5,
            horizontal: defaultPadding,
          ),
          child: InkWell(
            onTap: submitButtonClicked,
            child: Container(
              width: double.maxFinite,
              padding: const EdgeInsets.symmetric(vertical: defaultPadding),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: green,
                borderRadius: BorderRadius.circular(defaultBorderRadius),
              ),
              child: Text(
                widget.userProfileType == UserProfileType.create
                    ? 'Register'.tr()
                    : 'submit'.tr(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  ImageProvider imageView() {
    if (pickedImagebytes != null) {
      return MemoryImage(pickedImagebytes!);
    }

    return imageUrl != null && imageUrl!.isNotEmpty
        ? NetworkImage(imageUrl!)
        : const AssetImage('assets/images/default_profile.png')
              as ImageProvider<Object>;
  }

  Future<void> googleButtonClicked() async {
    FocusScope.of(context).unfocus();

    gSign.initialize(serverClientId: googleClientId);

    try {
      gSign.disconnect();
    } catch (_) {}
    try {
      setState(() {
        isLoading = true;
      });
      final result = await gSign.attemptLightweightAuthentication();

      if (result != null) {
        if (!mounted) return;
        final googleaccunt = await context
            .read<MyProvider>()
            .verifyGoogleAccount(result);

        if (!mounted) return;
        if (googleaccunt == GoogleLoginType.newEmail ||
            (widget.userProfileType == UserProfileType.edit &&
                googleaccunt == GoogleLoginType.userExists &&
                kProfile.userId ==
                    context
                        .read<MyProvider>()
                        .verifyUserData
                        ?.userProfile
                        ?.user)) {
          verifiedEmail = result.email;
          fnameController.clear();
          lnameController.clear();
          emailController.clear();
          imageUrl = null;
          pickedImagebytes = null;
          croppedFilePath = null;

          if (result.displayName != null) {
            final splitted = (result.displayName!).split(' ');
            fnameController.text = splitted[0];
            if (splitted.length > 1) {
              lnameController.text = splitted[1];
            } else {
              lnameController.text = '';
            }
          }

          emailController.text = result.email;
          emailSource = 'google';

          if (result.photoUrl != null) {
            setState(() {
              imageUrl = result.photoUrl!;
            });
          }
        } else if (googleaccunt == GoogleLoginType.userExists) {
          if (!mounted) return;
          push(context, const UserExistsScreen());
        }
      }
    } catch (e) {
      logger.e('Google Login error\n$e');
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> pickImage() async {
    final ImageSource? source = await addPhotoOptionsDialog(context);

    if (source == null) {
      return;
    }
    final pickedFile = await ImagePicker().pickImage(
      source: source,
      maxHeight: 500,
      maxWidth: 500,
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
          pickedImagebytes = convertedToUIntList;
          croppedFilePath = croppedFile.path;
          imageUrl = null;
        });
      }
    }
  }

  Future<void> submitButtonClicked() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (selectedState == 'Select State' ||
        selectedDistrict == 'Select District') {
      snak(context, 'select_state_district'.tr());
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() {
      isLoading = true;
    });

    switch (widget.userProfileType) {
      case UserProfileType.create:
        {
          final success = await context.read<MyProvider>().register(
            firstName: fnameController.text.trim(),
            lastName: lnameController.text.trim(),
            state: selectedState,
            district: selectedDistrict,
            email: emailController.text.trim(),
            mobile: context.read<MyProvider>().mobileNumber,
            emailSource: emailSource,
            imageUrl: imageUrl,
          );

          if (success) {
            if (!mounted) return;
            final token = context.read<MyProvider>().userToken;

            if (pickedImagebytes != null && croppedFilePath != null) {
              context.read<LoginState>().token = token;
              ApiService apiService = ApiService();

              await apiService.updateProfilePic(filepath: croppedFilePath!);
              imageCache.clear();
            } else {
              log('Image not picked');
            }

            if (!mounted) return;
            await context.read<LoginState>().login(token);

            if (!mounted) return;
            popAll(context);
            context.go('/');
          } else {
            if (!mounted) return;
            snak(context, 'Couldn\'t register');
          }
        }
        break;
      case UserProfileType.edit:
        {
          if (croppedFilePath != null) {
            ApiService apiService = ApiService();

            await apiService.updateProfilePic(filepath: croppedFilePath!);

            imageCache.clear();
          }

          if (!mounted) return;
          await context.read<HomeScreenProvider>().updateProfile(
            firstName: fnameController.text.trim(),
            lastName: lnameController.text.trim(),
            state: selectedState,
            city: selectedDistrict,
            optInWhatsapp: optedForWhatsapp,
            email: emailController.text.trim(),
            emailSource: emailSource,
            imageUrl: imageUrl,
          );

          if (!mounted) return;
          await context.read<HomeScreenProvider>().getProfile();

          if (!mounted) return;
          context.read<MyProvider>().profileIncomplete = false;

          pop(context);
        }
        break;
    }
    setState(() {
      isLoading = false;
    });
  }

  Future<Uint8List> getImage(String? googleImageUrl) async {
    final googleImageasUint8List = (await NetworkAssetBundle(
      Uri.parse(googleImageUrl!),
    ).load(googleImageUrl)).buffer.asUint8List();
    return googleImageasUint8List;
  }

  Future<void> _continueAccountDeletion(BuildContext ctx) async {
    setState(() {
      isLoading = true;
    });

    String deleteReasonString = selectedReasonList.keys.toList().join(', ');

    if (otherTextInput.trim().isNotEmpty) {
      deleteReasonString = appendOtherTextInput(deleteReasonString);
    }

    try {
      if (await ctx.read<MyProvider>().deleteUserAccount(deleteReasonString)) {
        if (!ctx.mounted) return;
        push(ctx, const AccountDeleteSuccess());

        Future.delayed(Durations.extralong4 * 2, () {
          if (!ctx.mounted) return;
          ctx.read<LoginState>().logout();
          popAll(ctx);
          ctx.go('/');
        });
      } else {
        if (!ctx.mounted) return;
        snak(ctx, 'Failed to delete your account, please try again.');
      }
      setState(() {
        isLoading = false;
      });
    } catch (e) {
      snak(ctx, 'Something went wrong');
      logger.e('Delete User account error: $e');
    }
  }

  String appendOtherTextInput(String deleteReasonString) {
    if (deleteReasonString.contains('Other')) {
      final x = deleteReasonString.split(', ');
      final int otherIndex = x.indexOf("Other");
      for (String i in x) {
        if (i == 'Other') {
          x.insert(otherIndex, '$i: $otherTextInput');
          break;
        }
      }

      for (var i in x) {
        if (i == 'Other') {
          x.remove(i);
          break;
        }
      }
      deleteReasonString = x.join(', ');
    }
    return deleteReasonString;
  }
}

class DeleteAccountContentBottomSheet extends StatelessWidget {
  DeleteAccountContentBottomSheet(this.ctx, {super.key});

  final BuildContext ctx;

  final List<Map<String, String>> deleteMandateList = [
    {
      'icon': 'assets/icons/account_icon.svg',
      'label_text': 'You will loose access to KISAN website and mobile app.',
    },
    {
      'icon': 'assets/icons/lock_icon.svg',
      'label_text':
          'Your account data and activity will be deleted from our database permanently.',
    },
    {
      'icon': 'assets/icons/coupon_icon.svg',
      'label_text':
          'If you have purchased any tickets for KISAN events, you will loose access to it.',
    },
    {
      'icon': 'assets/icons/person_voice.svg',
      'label_text':
          'You wont be able to attend webinars that you have registered for.',
    },
    {
      'icon': 'assets/icons/arrow_go_back.svg',
      'label_text':
          'This action is irreversible. Once deleted the account cannot be restored.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        SizedBox(
          height:
              SizeConfig.height - (kBottomNavigationBarHeight + kToolbarHeight),
          width: SizeConfig.width,
          child: Padding(
            padding: const EdgeInsets.all(defaultPadding * 2),
            child: Column(
              children: [
                sheetHeader(
                  Icons.help_rounded,
                  red.shade900,
                  'Are you sure about deleting your account?',
                ),
                const Gap(defaultPadding / 2),
                Expanded(
                  child: Scrollbar(
                    child: ListView.separated(
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(
                        top: defaultPadding,
                        bottom: defaultPadding + kBottomNavigationBarHeight * 2,
                      ),
                      itemBuilder: (context, index) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SvgPicture.asset(deleteMandateList[index]['icon']!),
                            const Gap(defaultPadding * 1.7),
                            Flexible(
                              child: Text(
                                deleteMandateList[index]['label_text']!,
                                style: TextStyle(
                                  color: grey.shade700,
                                  fontSize: 18,
                                  letterSpacing: 0,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                      separatorBuilder: (context, index) {
                        return const Gap(defaultPadding);
                      },
                      itemCount: deleteMandateList.length,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          right: 10,
          child: Container(
            transform: Matrix4.translationValues(0.0, -45, 0.0),
            child: IconButton(
              onPressed: () {},
              color: white,
              icon: const FaIcon(FontAwesomeIcons.circleXmark, color: white),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 4,
          left: 4,
          child: Column(
            children: [
              SheetButtons(
                onTap: (ctx) => pop(ctx),
                text: 'Keep my account',
                context: ctx,
              ),
              SheetButtons(
                onTap: (ctx) async {
                  pop(ctx, true);
                },
                color: red.shade900,
                text: 'I understand. Delete my account',
                context: ctx,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class TermsAndConditionSheet extends StatefulWidget {
  const TermsAndConditionSheet({super.key});

  @override
  State<TermsAndConditionSheet> createState() => _TermsAndConditionSheetState();
}

class _TermsAndConditionSheetState extends State<TermsAndConditionSheet> {
  static int loadingPercentage = 0;

  final Set<Factory<OneSequenceGestureRecognizer>> gestureRecognizers = {
    Factory(() => EagerGestureRecognizer()),
  };

  final WebViewController controller = WebViewController();

  @override
  void initState() {
    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            setState(() {
              loadingPercentage = progress;
            });
          },
          onPageStarted: (String url) {
            setState(() {
              loadingPercentage = 0;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              loadingPercentage = 100;
            });
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://google.com')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..addJavaScriptChannel(
        'Toaster',
        onMessageReceived: (JavaScriptMessage message) {
          toast(msg: message.message);
        },
      )
      ..enableZoom(true)
      ..loadRequest(Uri.parse('https://kisan.net/t&c/index.html#delete'));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        SizedBox(
          height:
              SizeConfig.height -
              (kBottomNavigationBarHeight + kToolbarHeight * 1.9),
          width: SizeConfig.width,
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: faintGreen,
              automaticallyImplyLeading: false,
              title: Row(
                children: [
                  NavigationControls(webViewController: controller),
                  const Text(
                    'Terms & Conditions',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
              bottom: loadingPercentage < 100
                  ? PreferredSize(
                      preferredSize: Size(SizeConfig.width, 2),
                      child: LinearProgressIndicator(
                        value: loadingPercentage / 100.0,
                      ),
                    )
                  : null,
            ),
            body: WebViewWidget(
              controller: controller,
              gestureRecognizers: gestureRecognizers,
            ),
          ),
        ),
      ],
    );
  }
}

class NavigationControls extends StatelessWidget {
  const NavigationControls({super.key, required this.webViewController});

  final WebViewController webViewController;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () async {
            if (await webViewController.canGoBack()) {
              await webViewController.goBack();
            } else {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('No back history item')),
                );
              }
            }
          },
        ),
        IconButton(
          icon: const Icon(Icons.arrow_forward_ios),
          onPressed: () async {
            if (await webViewController.canGoForward()) {
              await webViewController.goForward();
            } else {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('No forward history item')),
                );
              }
            }
          },
        ),
        IconButton(
          icon: const Icon(Icons.replay),
          onPressed: () => webViewController.reload(),
        ),
      ],
    );
  }
}

class DeleteAccountReasonBottomSheet extends StatefulWidget {
  const DeleteAccountReasonBottomSheet(this.ctx, {super.key});

  final BuildContext ctx;

  @override
  State<DeleteAccountReasonBottomSheet> createState() =>
      _DeleteAccountReasonBottomSheetState();
}

class _DeleteAccountReasonBottomSheetState
    extends State<DeleteAccountReasonBottomSheet> {
  BuildContext get urlCtx => widget.ctx;

  final Map<String, bool> deleteReasonList = {
    'I no longer use the KISAN app.': false,
    'I found a better suited agricultural app.': false,
    'Privacy concerns.': false,
    'Other': false,
  };

  final List<Widget> tncListWidget = [
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('\u2022  ', style: TextStyle(fontSize: 16, color: grey.shade700)),
        Flexible(
          child: Text(
            'Any financial data with the payment gateway or other 3rd party services will not be deleted.',
            style: TextStyle(
              fontSize: 16,
              color: grey.shade700,
              letterSpacing: 0,
            ),
          ),
        ),
      ],
    ),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('\u2022  ', style: TextStyle(fontSize: 16, color: grey.shade700)),
        Flexible(
          child: Text(
            'Any financial dues that are pending will be charged on the payment method you have added.',
            style: TextStyle(
              fontSize: 16,
              color: grey.shade700,
              letterSpacing: 0,
            ),
          ),
        ),
      ],
    ),
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('\u2022  ', style: TextStyle(fontSize: 16, color: grey.shade700)),
        Flexible(
          child: Text(
            'Any payments made previously for any services will not be refunded.',
            style: TextStyle(
              fontSize: 16,
              color: grey.shade700,
              letterSpacing: 0,
            ),
          ),
        ),
      ],
    ),
    FittedBox(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '\u2022  ',
            style: TextStyle(fontSize: 16, color: grey.shade700),
          ),
          Text(
            'See detailed ',
            style: TextStyle(
              fontSize: 16,
              color: grey.shade700,
              letterSpacing: 0,
            ),
          ),
          Builder(
            builder: (context) {
              return InkWell(
                onTap: () {
                  showModalBottomSheet(
                    isScrollControlled: true,
                    useSafeArea: true,
                    context: context,
                    showDragHandle: true,
                    builder: (ctx) {
                      return const TermsAndConditionSheet();
                    },
                  );
                },
                splashColor: lightGreen,
                child: const Text(
                  'Terms and Conditions here',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: green,
                    decoration: TextDecoration.underline,
                    decorationColor: green,
                    fontSize: 16,
                    letterSpacing: 0,
                  ),
                  softWrap: true,
                  overflow: TextOverflow.fade,
                ),
              );
            },
          ),
          Text(' .', style: TextStyle(fontSize: 16, color: grey.shade700)),
        ],
      ),
    ),
  ];

  bool showTextBox = false;

  bool isTncAccepted = false;

  FocusNode otherTextFocusNode = FocusNode();

  final TextEditingController otherTextFieldController =
      TextEditingController();

  @override
  void initState() {
    widget.ctx.read<MyProvider>().getAppHash();
    selectedReasonList.clear();
    otherTextInput = '';
    super.initState();
  }

  @override
  void dispose() {
    otherTextFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        SizedBox(
          height:
              SizeConfig.height - (kBottomNavigationBarHeight + kToolbarHeight),
          width: SizeConfig.width,
          child: Padding(
            padding: const EdgeInsets.all(defaultPadding * 2),
            child: Column(
              children: [
                sheetHeader(
                  Icons.feedback_rounded,
                  const Color(0xffD88100),
                  'Why do you wish to delete your account?',
                ),
                const Gap(defaultPadding / 2),
                Expanded(
                  child: Scrollbar(
                    child: SingleChildScrollView(
                      primary: true,
                      child: Column(
                        children: [
                          ListView.separated(
                            shrinkWrap: true,
                            primary: false,
                            padding: const EdgeInsets.only(
                              top: defaultPadding,
                              bottom: defaultPadding / 2,
                            ),
                            itemBuilder: (context, index) {
                              String key = deleteReasonList.keys.elementAt(
                                index,
                              );
                              bool val = deleteReasonList.values.elementAt(
                                index,
                              );
                              return CheckboxListTile(
                                value: val,
                                onChanged: (value) {
                                  if (value != null) {
                                    notify(key, value);

                                    deleteReasonList.forEach((key, value) {
                                      if (value) {
                                        selectedReasonList.addAll({key: value});
                                      }
                                    });
                                  }
                                },
                                title: Text(
                                  key,
                                  style: TextStyle(
                                    fontSize: 19,
                                    color: grey.shade700,
                                  ),
                                ),
                                activeColor: val
                                    ? green
                                    : grey.withValues(alpha: 0.3),
                                fillColor: WidgetStatePropertyAll(
                                  val ? green : grey.withValues(alpha: 0.3),
                                ),
                                checkboxShape: const RoundedRectangleBorder(),
                                side: BorderSide.none,
                                contentPadding: EdgeInsets.zero,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                              );
                            },
                            separatorBuilder: (context, index) {
                              return const Gap(defaultPadding);
                            },
                            itemCount: deleteReasonList.keys.length,
                          ),
                          showTextBox
                              ? Padding(
                                  padding: const EdgeInsets.only(
                                    left: defaultPadding * 2.5,
                                    right: defaultPadding / 3,
                                    /* bottom: MediaQuery.of(context)
                                          .viewInsets
                                          .bottom, */
                                  ),
                                  child: Container(
                                    decoration: ShapeDecoration(
                                      color: white.withValues(alpha: 0.8),
                                      shadows: [
                                        BoxShadow(
                                          color: black.withValues(alpha: 0.7),
                                          blurRadius: 5,
                                          //spreadRadius: -1,
                                          blurStyle: BlurStyle.inner,
                                          //spreadRadius: -1,
                                        ),
                                      ],
                                      shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(
                                            defaultBorderRadius / 3,
                                          ),
                                        ),
                                      ),
                                    ),
                                    child: TextFormField(
                                      autofocus: true,
                                      controller: otherTextFieldController,
                                      focusNode: otherTextFocusNode,
                                      textInputAction: TextInputAction.done,
                                      minLines: 3,
                                      maxLines: 3,
                                      keyboardType: TextInputType.multiline,
                                      cursorColor: black.withValues(alpha: 0.3),
                                      onChanged: (value) {
                                        if (value.trim().isEmpty) {
                                          return;
                                        }
                                        otherTextInput = value;
                                      },
                                      style: const TextStyle(fontSize: 19),
                                      decoration: InputDecoration(
                                        fillColor: black.withAlpha(1),
                                        filled: true,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            defaultBorderRadius / 3,
                                          ),
                                          borderSide: BorderSide(
                                            color: black.withValues(alpha: 0.3),
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            defaultBorderRadius / 3,
                                          ),
                                          borderSide: BorderSide(
                                            color: black.withValues(alpha: 0.3),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                          const Gap(defaultPadding),
                          Container(
                            transform: Matrix4.translationValues(-12.0, 0, 0.0),
                            child: Column(
                              children: [
                                CheckboxListTile(
                                  value: isTncAccepted,
                                  onChanged: (value) {
                                    if (value != null) {
                                      setState(() {
                                        isTncAccepted = value;
                                      });
                                    }
                                  },
                                  title: Text(
                                    'I Accept Terms and Conditions.',
                                    style: TextStyle(
                                      color: grey.shade700,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  activeColor: isTncAccepted
                                      ? green
                                      : grey.withValues(alpha: 0.3),
                                  fillColor: WidgetStatePropertyAll(
                                    isTncAccepted
                                        ? green
                                        : grey.withValues(alpha: 0.3),
                                  ),
                                  checkboxShape: const RoundedRectangleBorder(),
                                  side: BorderSide.none,
                                  contentPadding: EdgeInsets.zero,
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                ),
                                ListView.separated(
                                  primary: false,
                                  shrinkWrap: true,
                                  padding: EdgeInsets.only(
                                    top: defaultPadding,
                                    left: defaultPadding,
                                    right: defaultPadding / 3,
                                    bottom: !otherTextFocusNode.hasPrimaryFocus
                                        ? kBottomNavigationBarHeight
                                        : defaultPadding +
                                              MediaQuery.of(
                                                context,
                                              ).viewInsets.bottom,
                                  ),
                                  itemBuilder: (context, index) {
                                    return tncListWidget[index];
                                  },
                                  separatorBuilder: (context, index) {
                                    return const Gap(defaultPadding / 2);
                                  },
                                  itemCount: tncListWidget.length,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          right: 10,
          child: Container(
            transform: Matrix4.translationValues(0.0, -45, 0.0),
            child: IconButton(
              onPressed: () {},
              color: white,
              icon: const FaIcon(FontAwesomeIcons.circleXmark, color: white),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 4,
          left: 4,
          child: Column(
            children: [
              SheetButtons(
                onTap: (ctx) {
                  _continue(ctx);
                },
                color: red.shade900,
                text: 'I Accept T&C. Delete my account',
                context: widget.ctx,
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _continue(BuildContext ctx) async {
    if (isTncAccepted) {
      try {
        if (await ctx.read<MyProvider>().sendOtpForAccountDeletion(
          mobile: kProfile.mobile,
          sendOnWhatsapp:
              kProfile.whatsAppOpted != null && kProfile.whatsAppOpted == true
              ? true
              : false,
        )) {
          if (!ctx.mounted) return;
          final bool? result = await push(
            ctx,
            OTPScreen(
              mobileNumber: kProfile.mobile,
              whatsappChecked: kProfile.whatsAppOpted!,
              isAccountDeletionFlow: true,
            ),
          );

          if (result ?? false) {
            if (!ctx.mounted) return;
            pop(ctx, result);
          }
        } else {
          toast(msg: 'Couldn\'t send OTP');
        }
      } catch (e) {
        logger.e('Send OTP API error: $e');

        toast(msg: 'Something went wrong');
      }
    } else {
      toast(msg: 'Please accept terms & conditions.');
    }
  }

  void notify(String key, bool value) {
    setState(() {
      deleteReasonList.update(key, (val) => value);
    });
    if (deleteReasonList.entries.any(
          (element) => element.key == 'Other' && element.value == true,
        ) ==
        true) {
      setState(() {
        otherTextFocusNode.requestFocus();
        showTextBox = true;
      });
    } else {
      setState(() {
        showTextBox = false;
      });
    }
  }
}

Widget sheetHeader(IconData leadingIcon, Color color, String text) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(leadingIcon, color: color, size: 35),
      const Gap(defaultPadding),
      Flexible(
        child: Text(
          text,
          style: TextStyle(
            height: 1.4,
            letterSpacing: 0,
            fontWeight: FontWeight.bold,
            color: color,
            fontSize: 24,
          ),
        ),
      ),
    ],
  );
}

class SheetButtons extends StatelessWidget {
  const SheetButtons({
    super.key,
    required this.onTap,
    this.color,
    required this.text,
    required this.context,
  });

  final Function(BuildContext context) onTap;
  final Color? color;
  final String text;
  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: FilledButton(
        onPressed: () => onTap(context),
        style: FilledButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(defaultBorderRadius),
          ),
          fixedSize: Size(SizeConfig.width, 65),
        ),
        child: WText(text),
      ),
    );
  }
}

class _GreyText extends StatelessWidget {
  const _GreyText(this.text, {this.fontSize});

  final String text;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(color: Colors.grey.shade600, fontSize: fontSize),
    );
  }
}
