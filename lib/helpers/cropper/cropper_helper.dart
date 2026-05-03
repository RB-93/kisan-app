import 'package:flutter/widgets.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/localisation/languages.dart';

import '../device_size/size_config.dart';

List<PlatformUiSettings> cropperUISettings(BuildContext context) {
  final title = translate('crop_image');

  return [
    AndroidUiSettings(
      cropStyle: CropStyle.rectangle,
      aspectRatioPresets: [
        CropAspectRatioPreset.square,
        CropAspectRatioPreset.original,
      ],
      toolbarTitle: title,
      activeControlsWidgetColor: green,
    ),
    IOSUiSettings(
      title: title,
      cropStyle: CropStyle.rectangle,
      aspectRatioPresets: [
        CropAspectRatioPreset.square,
        CropAspectRatioPreset.original,
      ],
      doneButtonTitle: translate('done'),
      minimumAspectRatio: 1,
      aspectRatioPickerButtonHidden: true,
      cancelButtonTitle: translate('cancel'),
    ),
    WebUiSettings(
      context: context,
      barrierColor: green,
      presentStyle:
          SizeConfig.isTablet ? WebPresentStyle.page : WebPresentStyle.dialog,
    ),
  ];
}
