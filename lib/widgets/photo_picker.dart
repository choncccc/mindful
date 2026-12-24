import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

/// Opens the camera or gallery. Returns null if the user backs out.
Future<String?> pickProfilePhoto(
  BuildContext context,
  ImageSource source,
) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    final file = await ImagePicker().pickImage(
      source: source,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 88,
      preferredCameraDevice: CameraDevice.front,
    );
    return file?.path;
  } on PlatformException {
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          source == ImageSource.camera
              ? "We couldn't open the camera. Try choosing from your gallery."
              : "We couldn't open your gallery. Please try again.",
        ),
      ),
    );
    return null;
  }
}
