import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';

import '../../../../core/common/custom_button.dart';
import '../controllers/auth_selected_country_controller.dart';

class AuthSelectedCountryView extends GetView<AuthSelectedCountryController> {
  const AuthSelectedCountryView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset('assets/images/back_button.png'),
        ),
        title: TextTitleSmall(text: 'Select Country',fontSize: 18,fontWeight: FontWeight.w600,),
      ),
      body:Padding(
        padding:  EdgeInsets.all(16.0.w),
        child: Column(
          children: [
            Obx(() {
              return InkWell(
                onTap: () {
                  showCountryPicker(
                    context: context,
                    showPhoneCode: false,
                    onSelect: (Country country) {
                      controller.selectedCountry.value = country.name;
                    },
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding:  EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    controller.selectedCountry.value.isEmpty
                        ? 'Select Country'
                        : controller.selectedCountry.value,
                  ),
                ),
              );
            })
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding:  EdgeInsets.all(16.0.w),
        child: CustomButton(text: 'Complete Setup',onTap: () {
          Get.toNamed(Routes.AUTH_SELECTED_CURRENCY);
        },),
      ),
    );
  }
}
