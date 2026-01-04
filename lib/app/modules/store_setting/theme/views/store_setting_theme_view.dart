import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';

import '../controllers/store_setting_theme_controller.dart';

class StoreSettingThemeView extends GetView<StoreSettingThemeController> {
  const StoreSettingThemeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextTitleSmall(text: 'Theme',fontSize: 18,fontWeight: FontWeight.w600,),
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset('assets/images/back_button.png'),
        ),
      ),
      body: Obx(() => Column(
        children: [
          RadioListTile<ThemeMode>(
            title: Text("System Default"),
            value: ThemeMode.system,
            groupValue: controller.themeMode.value,
            onChanged: (value) =>
                controller.changeTheme(value!),
          ),
          RadioListTile<ThemeMode>(
            title: Text("Light"),
            value: ThemeMode.light,
            groupValue: controller.themeMode.value,
            onChanged: (value) =>
                controller.changeTheme(value!),
          ),
          RadioListTile<ThemeMode>(
            title: Text("Dark"),
            value: ThemeMode.dark,
            groupValue: controller.themeMode.value,
            onChanged: (value) =>
                controller.changeTheme(value!),
          ),
        ],
      )),
    );
  }
}
