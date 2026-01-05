import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/core/common/custom_form_feild.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';

import '../../../../core/common/image_url.dart';
import '../controllers/store_setting_tax_settings_controller.dart';

class StoreSettingTaxSettingsView
    extends GetView<StoreSettingTaxSettingsController> {
  const StoreSettingTaxSettingsView({super.key});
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
          text: "Tax Settings",
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: Get.isDarkMode ? Colors.black : Colors.white,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(color: Color(0xffF3F4F6)),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xff000000).withAlpha(25),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Obx(
                  () => SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: controller.applyText.value,
                    onChanged: controller.changeApplyText,
                    title: Row(
                      children: [
                        SizedBox(width: 12.w),
                        Text("Apply Taxes"),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              TextFormField(
                decoration: InputDecoration(
                  prefixIcon: Container(
                    margin: EdgeInsets.all(5.w),
                    width: 10.w,
                    height: 10.h,
                    decoration: BoxDecoration(
                      color: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                    child: Image.asset('assets/images/tax_percent.png'),
                  ),
                  suffixIcon: _taxMethod(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 30.w,
                    vertical: 15.h,
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  prefixIcon: Container(
                    padding: EdgeInsets.zero,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
                    ),
                    child: Image.asset('assets/images/apply_product.png'),
                  ),
                ),
                padding: EdgeInsets.all(5.w),
                icon: Icon(Icons.keyboard_arrow_down_outlined),
                hint: Text('Select your business category'),
                dropdownColor: Colors.white,
                style: GoogleFonts.poppins(color: Color(0xff636F85)),
                items: controller.menuList.map((country) {
                  return DropdownMenuItem<String>(
                    value: country,
                    child: TextTitleSmall(
                      text: country,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  controller.selectedCategory.value = value ?? '';
                  print('$value');
                },
              ),
              SizedBox(height: 10.h),
              CustomFormFeild(
                imageColors: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
                text: 'Tax name (optional)',
                imagePath: 'assets/images/menu.png',
              ),
              SizedBox(height: 10.h),
              Obx(
                () => Text(
                  controller.taxMethod.value,
                  style: GoogleFonts.poppins(color: Color(0xff636F85)),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16.0.w),
        child: CustomButton(text: 'Update'),
      ),
    );
  }

  Widget _taxMethod() {
    return Obx(
      () => Container(
        width: 78.w,
        height: 36.h,
        padding: EdgeInsets.all(3.w),
        margin: EdgeInsets.all(5.w),
        decoration: BoxDecoration(
          color: const Color(0xff0052FF).withAlpha((2.56 * 22).toInt()),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            _taxButton(
              label: '%',
              isSelected: controller.selectedTax.value,
              onTap: () {
                controller.changeSelectedTax(true);
                controller.taxMethod.value = '%';
              },
            ),
            _taxButton(
              label: '\$',
              isSelected: !controller.selectedTax.value,
              onTap: () {
                controller.changeSelectedTax(false);
                controller.taxMethod.value = '\$';
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _taxButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xff0052FF) : Colors.transparent,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xff0052FF),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
