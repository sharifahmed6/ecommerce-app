import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';

import '../../../../core/common/custom_form_feild.dart';
import '../../../../core/common/image_url.dart';
import '../controllers/store_setting_domain_settings_controller.dart';

class StoreSettingDomainSettingsView
    extends GetView<StoreSettingDomainSettingsController> {
  const StoreSettingDomainSettingsView({super.key});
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
          text: "Domain Settings",
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
      ),
      body:Padding(
        padding:  EdgeInsets.all(16.0.w),
        child: Column(
          children: [
            SizedBox(height: screenHeight * 0.03),
            Image.asset('assets/images/domail_screen_image.png'),
            SizedBox(height: 16.h,),
            TextTitleSmall(text: 'Your Current Domain Link',fontSize: 16,fontWeight: FontWeight.w600,),
            SizedBox(height: 8.h,),
            CustomFormFeild(
              text: 'Delivery Regions',
              imagePath: 'assets/images/domain.png',
              imageColors: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
            ),
            SizedBox(height: 8.h,),
            CustomButton(
                text: 'Use Custom Domain',
              backgroundColor: Colors.white,
              borderColor: Color(0xff6A7381),
              textColor: Color(0xff1E1E1E),
            ),
            SizedBox(height: screenHeight * 0.17),
            CustomButton(text: 'Save')
          ],
        ),
      ),
    );
  }
}
