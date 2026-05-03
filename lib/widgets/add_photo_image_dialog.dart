import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../constants.dart';
import '../helpers/navigation_helpers.dart';

Future<ImageSource?> addPhotoOptionsDialog(BuildContext context) async {
  return await showDialog<ImageSource?>(
    context: context,
    builder: (context) => SimpleDialog(
      surfaceTintColor: white,
      title: const Align(
        alignment: Alignment.center,
        child: Text('Choose Option'),
      ),
      children: [
        const Divider(),
        ListTile(
          titleAlignment: ListTileTitleAlignment.center,
          leading: const Icon(Icons.camera),
          title: const Text('Camera'),
          onTap: () {
            pop(context, ImageSource.camera);
          },
        ),
        ListTile(
          leading: const Icon(Icons.photo_library),
          titleAlignment: ListTileTitleAlignment.center,
          title: const Text('Gallery'),
          onTap: () {
            pop(context, ImageSource.gallery);
          },
        ),
      ],
    ),
  );
}
