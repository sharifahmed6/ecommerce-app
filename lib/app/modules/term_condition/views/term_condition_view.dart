import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';

import '../../../core/common/text_title_small.dart';
import '../controllers/term_condition_controller.dart';

class TermConditionView extends GetView<TermConditionController> {
  const TermConditionView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: TextTitleSmall(text: 'Store Settings',fontSize: 18.sp,fontWeight: FontWeight.w600,),
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset('assets/images/back_button.png'),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 12.h,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text(
                      'Last updated: Oct 24, 2023',
                      style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                    ),
                     SizedBox(height: 12.h),

                    _title('1. Introduction'),
                    _body(
                      'Welcome to Mashop. By accessing or using our mobile application ("App") for merchants, you agree to be bound by these Terms & Conditions ("Terms"). Please read them carefully before using our services. If you do not agree to these Terms, you may not access or use the App.',
                    ),

                    _title('2. User Obligations'),
                    _body(
                      'As a user of the Mashop platform, you are responsible for maintaining the confidentiality of your account credentials and for all activities that occur under your account. You agree to:',
                    ),

                    _bullet(
                      'Provide accurate and complete information during registration.',
                    ),
                    _bullet('Update your information to keep it current.'),
                    _bullet(
                      'Not use the App for any illegal or unauthorized purpose.',
                    ),
                    _bullet(
                      'Comply with all local laws regarding online conduct and acceptable content.',
                    ),

                    _title('3. Payments & Fees'),
                    _body(
                      'Mashop charges fees for certain premium features and transaction processing. By using these features, you agree to pay all applicable fees as described on the pricing page within the App. All fees are non-refundable unless stated otherwise. We reserve the right to change our fee structure with a 30-day notice.',
                    ),

                    _title('4. Content Ownership'),
                    _body(
                      'You retain ownership of all content you upload to the App ("User Content"). However, by uploading User Content, you grant Mashop a worldwide, non-exclusive, royalty-free license to use, reproduce, and display such content solely for the purpose of providing and improving the Service.',
                    ),

                    _title('5. Termination'),
                    _body(
                      'We may terminate or suspend your access to the App immediately, without prior notice or liability, for any reason whatsoever, including without limitation if you breach the Terms. Upon termination, your right to use the App will immediately cease.',
                    ),
                  ],
                ),
              ),
            ),

            // Checkbox
            Obx(()=> Padding(
              padding:  EdgeInsets.symmetric(horizontal: 12.w),
              child: Row(
                children: [
                  Checkbox(
                    value: controller.isChecked.value,
                    onChanged: (value) {
                      controller.isChecked.value = value ?? false;
                    },
                  ),
                  Expanded(
                    child: RichText(
                      text:  TextSpan(
                        style: TextStyle(color: Colors.black, fontSize: 14.sp),
                        children: [
                          TextSpan(text: 'I have read and agree to the '),
                          TextSpan(
                            text: 'Terms & Conditions',
                            style: TextStyle(color: Colors.blue),
                          ),
                          TextSpan(text: ' and '),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(color: Colors.blue),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            )),
            Padding(
              padding: EdgeInsets.all(16.0.w),
              child: CustomButton(
                text: 'Agree & Continue',
                onTap: () {
                  controller.isChecked.value ? () {} : null;
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _title(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 6),
      child: Text(
        text,
        style:  TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _body(String text) {
    return Text(text, style: const TextStyle(fontSize: 14, height: 1.5));
  }

  Widget _bullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, top: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text('•  ', style: TextStyle(fontSize: 16.sp)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}
