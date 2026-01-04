import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../controllers/store_setting_whatsapp_contact_controller.dart';

class StoreSettingWhatsappContactView
    extends GetView<StoreSettingWhatsappContactController> {
  const StoreSettingWhatsappContactView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('StoreSettingWhatsappContactView'),
        centerTitle: true,
      ),
      body: Padding(
        padding:  EdgeInsets.all(16.0.w),
        child: Column(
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
                  value: controller.whatsAppMessage.value,
                  onChanged: controller.whatsAppMessageEnabled,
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
          ],
        ),
      ),
    );
  }
}
