import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';

import '../controllers/store_setting_screen_controller.dart';

class StoreSettingScreenView extends GetView<StoreSettingScreenController> {
  const StoreSettingScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),
      appBar: AppBar(
        title: TextTitleSmall(text: 'Store Settings',fontSize: 18,fontWeight: FontWeight.w600,),
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset('assets/images/back_button.png'),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            children: [
              _tile('Edit Profile',onTap: (){
                Get.toNamed(Routes.EDIT_PROFILE);
              }),
              _tile('Theme',onTap: (){
                Get.toNamed(Routes.STORE_SETTING_THEME);
              }),
              _tile('App Language'),
              _tile('Appearance & Branding',onTap: (){
                Get.toNamed(Routes.APPEARANCE_BRANDING);
              }),
              _tile('Setup Payments',onTap: (){
                Get.toNamed(Routes.STORE_SETTING_SETUP_PAYMENTS);
              }),
              _tile('Whatsapp Button',onTap: (){
                Get.toNamed(Routes.STORE_SETTING_WHATSAPP_CONTACT);
              }),
              _tile('Tax settings',onTap: (){
                Get.toNamed(Routes.STORE_SETTING_TAX_SETTINGS);
              }),
              _tile('Shipping/Delivery Settings'),
              _tile('Domain settings'),
              _tile('Social Media Links'),
              _tile('Account Activity'),
              _tile('Change Password'),

              /// Two Factor Auth
              Container(
                margin: EdgeInsets.only(bottom: 10.h),
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                decoration: _boxDecoration(),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Two Factor Authentication',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        TextTitleSmall(text: 'Receive a code by SMS or email when logging in',fontSize: 10,color: Color(0xff636F85),),
                      ],
                    ),
                    Obx(
                          () => Switch(
                        value: controller.isTwoFactorEnabled.value,
                        onChanged: controller.toggleTwoFactor,
                        activeColor: const Color(0xff0052FF),
                      ),
                    ),
                  ],
                ),
              ),

              /// Delete Account
              GestureDetector(
                onTap: (){},
                child: Container(
                  margin: EdgeInsets.only(bottom: 10.h),
                  padding:
                  EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
                  decoration: _boxDecoration(),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Delete Account',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.red,
                        ),
                      ),
                      Icon(Icons.chevron_right,
                          color: Colors.grey, size: 22.sp),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ---------------- Widgets ----------------

  Widget _tile(String title, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 10.h),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        decoration: _boxDecoration(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextTitleSmall(text: title,fontSize: 16,fontWeight: FontWeight.w500,),
            Icon(Icons.chevron_right,
                color: Color(0xff64748B), size: 22.sp),
          ],
        ),
      ),
    );
  }

  BoxDecoration _boxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10.r),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.03),
          blurRadius: 8,
        ),
      ],
    );
  }
}
