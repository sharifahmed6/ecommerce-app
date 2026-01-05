import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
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
              _tile('Shipping/Delivery Settings',onTap: (){
                Get.toNamed(Routes.STORE_SETTING_SHIPPING_AND_DELIVERY);
              }),
              _tile('Domain settings',onTap: (){
                Get.toNamed(Routes.STORE_SETTING_DOMAIN_SETTINGS);
              }),
              _tile('Social Media Links',onTap: (){
                Get.toNamed(Routes.STORE_SETTING_SOCIAL_LINKS);
              }),
              _tile('Account Activity',onTap: (){
                Get.toNamed(Routes.STORE_SETTING_ACCOUNT_ACTIVITY);
              }),
              _tile('Change Password',onTap: (){
                Get.toNamed(Routes.STORE_SETTING_CHANGE_PASSWORD);
              }),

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
                onTap: (){
                  _deleteAccount();
                },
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
  void _deleteAccount() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              Container(
                padding: EdgeInsets.all(15.w),
                decoration: const BoxDecoration(
                  color: Color(0xff0052FF),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.delete_outline,
                  color: Colors.white,
                  size: 32,
                ),
              ),

              SizedBox(height: 16.h),

              // Text
              TextTitleSmall(text: 'Your data will be deleted and\ncannot be recovered.',fontSize: 16,fontWeight: FontWeight.w600,color: Color(0xff000000).withAlpha((2.56 * 81).toInt()),textAlign: TextAlign.center,),
              SizedBox(height: 20.h),
              // Yes Delete
              SizedBox(
                width: double.infinity,
                height: 44.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff0052FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  onPressed: () {
                    Get.back();
                  },
                  child: Text(
                    'Yes Delete',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 10.h),

              // No
              SizedBox(
                width: double.infinity,
                height: 44.h,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xffE5E7EB)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  onPressed: () {
                    Get.back();
                  },
                  child: Text(
                    'No',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff111827),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

}
