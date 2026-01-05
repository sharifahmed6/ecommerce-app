import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/core/common/custom_form_feild.dart';

import '../../../../core/common/image_url.dart';
import '../../../../core/common/text_title_small.dart';
import '../controllers/store_setting_shipping_and_delivery_controller.dart';

class StoreSettingShippingAndDeliveryView
    extends GetView<StoreSettingShippingAndDeliveryController> {
  const StoreSettingShippingAndDeliveryView({super.key});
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
          text: "Shipping/Delivery Settings",
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _offerEnabled(
                text: "Offer Deliveries",
                value: controller.offerDelivery,
                onChanged: controller.offerDeliveryChange,
              ),
              SizedBox(height: 10.h),
              _offerEnabled(
                text: "In-Person Pickup",
                value: controller.picupStatus,
                onChanged: controller.picupStatusChange,
              ),
              SizedBox(height: 10.h),
              CustomFormFeild(
                text: 'Delivery fees',
                imagePath: 'assets/images/tax_percent.png',
                imageColors: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
              ),
              SizedBox(height: 10.h),
              TextTitleSmall(
                text: 'Free Delivery Over X amount (Optional)',
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
              SizedBox(height: 10.h),
              CustomFormFeild(
                text: '00',
                imagePath: 'assets/images/tax_percent.png',
                imageColors: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
              ),
              SizedBox(height: 10.h),
              CustomFormFeild(
                text: 'Delivery Regions',
                imagePath: 'assets/images/apply_product.png',
                imageColors: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
              ),
              SizedBox(height: 16.h),
              Row(
                spacing: 10.w,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset('assets/images/shiping_screen.png'),
                  Expanded(
                    child: TextTitleSmall(
                        text: 'Ensure your tax rate is correct for your locality or Delivery fee will be shown to customers at checkout.',
                    color: const Color(0xff000000),
                      fontSize: 14,
                    ),
                  )
                ],
              ),
              SizedBox(height: screenHeight * 0.17 ),
              CustomButton(text: 'Update')
            ],
          ),
        ),
      ),
    );
  }

  Widget _offerEnabled({
    required String text,
    required RxBool value,
    required Function(bool) onChanged,
  }) {
    return Obx(
      () => Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: Get.isDarkMode ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: const Color(0xffF3F4F6)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xff000000).withAlpha(25),
              blurRadius: 10,
            ),
          ],
        ),
        child: SwitchListTile(
          contentPadding: EdgeInsets.zero,
          activeColor: const Color(0xffF3F4F6),
          activeTrackColor: const Color(0xff0052FF),
          inactiveTrackColor: const Color(0xff94A3B8),
          inactiveThumbColor: const Color(0xffE5E7EB),
          value: value.value,
          onChanged: onChanged,
          title: TextTitleSmall(
            text: text,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: const Color(0xff2D2D2D),
          ),
        ),
      ),
    );
  }
}
