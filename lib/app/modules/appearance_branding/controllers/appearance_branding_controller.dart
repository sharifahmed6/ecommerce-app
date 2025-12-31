import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AppearanceBrandingController extends GetxController {
  final ImagePicker _picker = ImagePicker();

  Rx<File?> storeLogo = Rx<File?>(null);
  Rx<File?> favicon = Rx<File?>(null);
  Rx<File?> storeBanner = Rx<File?>(null);


  Rx<Color> primaryColor = const Color(0xff0052FF).obs;
  Rx<Color> secondaryColor = Colors.black.obs;

  RxString selectedFont = 'Inter'.obs;
  RxString layoutStyle = 'Default'.obs;

  Future<void> pickImage(Rx<File?> target) async {
    final XFile? image =
    await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      target.value = File(image.path);
    }
  }

  void pickColor(Color color, Rx<Color> target) {
    target.value = color;
  }

  void updateSettings() {
    Get.snackbar(
      'Updated',
      'Branding settings updated successfully',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    /// API CALL HERE
  }
}
