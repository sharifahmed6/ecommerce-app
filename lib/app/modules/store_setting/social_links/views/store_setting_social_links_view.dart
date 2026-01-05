import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';

import '../../../../core/common/custom_form_feild.dart';
import '../../../../core/common/image_url.dart';
import '../../../../core/common/text_title_small.dart';
import '../controllers/store_setting_social_links_controller.dart';

class StoreSettingSocialLinksView
    extends GetView<StoreSettingSocialLinksController> {
  const StoreSettingSocialLinksView({super.key});
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset(ImageUrl.backButton),
        ),
        title: TextTitleSmall(
          text: "Social Media Links",
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
      ),
      body: Padding(
        padding:  EdgeInsets.all(16.0.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          TextTitleSmall(text: 'Facebook',fontSize: 16,fontWeight: FontWeight.w500),
            SizedBox(
              height: 10.h,
            ),
            CustomFormFeild(
              text: 'example.store.com',
              imagePath: 'assets/images/facebook_lite.png',
            ),
            SizedBox(
              height: 10.h,
            ),
            TextTitleSmall(text: 'Instagram',fontSize: 16,fontWeight: FontWeight.w500),
            SizedBox(
              height: 10.h,
            ),
            CustomFormFeild(
              text: 'example.store.com',
              imagePath: 'assets/images/instragram.png',
            ),
            SizedBox(
              height: 10.h,
            ),
            TextTitleSmall(text: 'X',fontSize: 16,fontWeight: FontWeight.w500),
            SizedBox(
              height: 10.h,
            ),
            CustomFormFeild(
              text: 'example.store.com',
              imagePath: 'assets/images/x.png',
            ),
            SizedBox(
              height: 10.h,
            ),
            TextTitleSmall(text: 'Tiktok',fontSize: 16,fontWeight: FontWeight.w500),
            SizedBox(
              height: 10.h,
            ),
            CustomFormFeild(
              text: 'example.store.com',
              imagePath: 'assets/images/tiktok.png',
            ),
            SizedBox(
              height: 10.h,
            ),
            TextTitleSmall(text: 'Youtube',fontSize: 16,fontWeight: FontWeight.w500),
            SizedBox(
              height: 10.h,
            ),
            CustomFormFeild(
              text: 'example.store.com',
              imagePath: 'assets/images/youtube.png',
            ),
            SizedBox(
              height: screenHeight * 0.1,
            ),
            CustomButton(text: 'Update')
          ],
        ),
      ),
    );
  }
}
