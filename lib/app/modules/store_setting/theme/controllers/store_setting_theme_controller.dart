import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/service/sharedpreference_helper.dart';

class StoreSettingThemeController extends GetxController {
  var themeMode = ThemeMode.system.obs;

  @override
  void onInit() {
    super.onInit();
    loadTheme();
  }

  void loadTheme() async {
    final themeIndex = await SharedpreferenceHelper.loadTheme();

    if (themeIndex != null) {
      themeMode.value = ThemeMode.values[themeIndex];
      Get.changeThemeMode(themeMode.value);
    }
  }

  void changeTheme(ThemeMode mode) async {
    themeMode.value = mode;
    Get.changeThemeMode(mode);

    await SharedpreferenceHelper.saveTheme(mode.index);
  }
}
