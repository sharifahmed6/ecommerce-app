import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';

import '../../../../core/common/custom_form_feild.dart';
import '../../../../core/common/image_url.dart';
import '../../../../core/common/text_title_small.dart';
import '../controllers/store_setting_whatsapp_contact_controller.dart';

class StoreSettingWhatsappContactView
    extends GetView<StoreSettingWhatsappContactController> {
  const StoreSettingWhatsappContactView({super.key});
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
          text: "Whatsapp Contact",
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
      ),
      body: Padding(
        padding:  EdgeInsets.all(16.0.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: Get.isDarkMode ? Colors.black : Colors.white,
                borderRadius: BorderRadius.circular(14.r),
                border: Border.all(
                  color:  Color(0xffF3F4F6)
                ),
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
                  activeColor: Color(0xffF3F4F6),
                  activeTrackColor: Color(0xff0052FF),
                  inactiveTrackColor: Color(0xff94A3B8),
                  inactiveThumbColor: Color(0xffE5E7EB),
                  value: controller.whatsAppMessage.value,
                  onChanged: controller.whatsAppMessageEnabled,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0),
                    side: BorderSide.none,
                  ),
                  title: Row(
                    children: [
                      Image.asset(
                        'assets/images/whats_app.png',
                        width: 30.w,
                      ),
                      SizedBox(width: 12.w),
                      Text("Cash on Delivery"),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            CustomFormFeild(
              text: 'Whatsapp #',
              imagePath: 'assets/images/whatsapp_input_feilds.png',
            ),
            SizedBox(height: 10.h),
            TextTitleSmall(text: 'Predefined Message',fontWeight: FontWeight.w500,fontSize: 16,),
            SizedBox(height: 10.h),
            CustomFormFeild(
              text: 'Hello, I’m interested in your products on [StoreName].',
              maxLine: 5,
            )
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding:  EdgeInsets.all(16.0.w),
        child: CustomButton(text: 'Save'),
      ),
    );
  }
}
