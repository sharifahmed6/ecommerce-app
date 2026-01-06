import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';

import '../../../../core/common/image_url.dart';
import '../../../../core/common/text_title_small.dart';
import '../controllers/store_setting_app_language_controller.dart';

class StoreSettingAppLanguageView
    extends GetView<StoreSettingAppLanguageController> {
  const StoreSettingAppLanguageView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset(ImageUrl.backButton),
        ),
        title: TextTitleSmall(
          text: "App Language",
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: ListView.separated(
                  itemCount: controller.languageList.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final lang = controller.languageList[index];

                    return Obx(() {
                      final isSelected =
                          controller.selectedLang.value == lang.code;

                      return GestureDetector(
                        onTap: () => controller.changeLanguage(lang.code),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 14.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14.r),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xff0052FF)
                                  : Colors.transparent,
                              width: 1.w,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: isSelected
                                    ?Colors.transparent : const Color(0xff000000).withOpacity(0.1),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Text(
                                lang.flag,
                                style:  TextStyle(fontSize: 26.sp),
                              ),
                               SizedBox(width: 14.w),
                              Expanded(
                                child: Text(
                                  lang.name,
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              if (isSelected)
                                const Icon(Icons.check, color: Colors.blue),
                            ],
                          ),
                        ),
                      );
                    });
                  },
                ),
              ),
              CustomButton(
                text: 'Update',
                onTap: () {
                  controller.updateLanguage();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
