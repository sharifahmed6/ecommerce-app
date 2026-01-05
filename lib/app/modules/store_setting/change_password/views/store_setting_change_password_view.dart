import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/core/common/custom_form_feild.dart';

import '../../../../core/common/image_url.dart';
import '../../../../core/common/text_title_small.dart';
import '../controllers/store_setting_change_password_controller.dart';

class StoreSettingChangePasswordView
    extends GetView<StoreSettingChangePasswordController> {
  const StoreSettingChangePasswordView({super.key});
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
          text: "Change Password",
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
              Center(child: Image.asset('assets/images/change_password.png')),
              TextTitleSmall(
                text: "Choose a strong password to protect your account",
                fontWeight: FontWeight.w600,
                fontSize: 16,
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 10.h,
              ),
              TextTitleSmall(
                text: "Old Password",
                fontWeight: FontWeight.w500,
                fontSize: 16,
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 10.h,
              ),
              CustomFormFeild(
                  text: 'Enter your old password',
                icon: Icons.lock_outline,
                obsecureIcon: Icons.remove_red_eye_outlined,
          
              ),
              SizedBox(
                height: 10.h,
              ),
              TextTitleSmall(
                text: "New Password",
                fontWeight: FontWeight.w500,
                fontSize: 16,
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 10.h,
              ),
              CustomFormFeild(
                text: 'Enter your New Password',
                icon: Icons.lock_outline,
                obsecureIcon: Icons.remove_red_eye_outlined,

              ),
              SizedBox(
                height: 10.h,
              ),
              TextTitleSmall(
                text: "Confirm Password",
                fontWeight: FontWeight.w500,
                fontSize: 16,
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 10.h,
              ),
              CustomFormFeild(
                text: 'Enter your New Password',
                icon: Icons.lock_outline,
                obsecureIcon: Icons.remove_red_eye_outlined,

              ),
              SizedBox(
                height: 10.h,
              ),
              CustomButton(text: 'Change'),
            ],
          ),
        ),
      ),
    );
  }
}
