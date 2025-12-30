import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/core/common/custom_form_feild.dart';

import '../../../core/common/image_url.dart';
import '../../../core/common/text_title_small.dart';
import '../controllers/create_discount_screen_controller.dart';

class CreateDiscountScreenView extends GetView<CreateDiscountScreenController> {
  const CreateDiscountScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset(
            ImageUrl.backButton,
          ),
        ),
        title: TextTitleSmall(text: "Discounts",fontWeight: FontWeight.w600,fontSize: 18),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextTitleSmall(text: "Only visible to you",fontWeight: FontWeight.w500,fontSize: 16),
            const SizedBox(height: 12),

            CustomFormFeild(
                text: 'Title',
              controller: controller.titleCtrl,
              imagePath: 'assets/images/title-input-feild-image.png',
              imageColors: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
            ),
             SizedBox(height: 10.h),
            CustomFormFeild(
              text: 'Discount Code',
              imagePath: 'assets/images/discount_icon.png',
              imageColors: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
            ),
            SizedBox(height: 10.h),
            /// Generate Random
            CustomButton(
                text: 'Generate Random',
              image: Image.asset('assets/images/generate-random.png'),
            ),
             SizedBox(height: 20.h),
            /// Discount Type
            TextTitleSmall(text: 'Discount Type',fontSize: 16,fontWeight: FontWeight.w500,),
             SizedBox(height: 8.h),
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: _chip(
                    "Percentage Off",
                    controller.discountType.value == 'percentage',
                        () => controller.discountType.value = 'percentage',
                  ),
                ),
                Expanded(
                  child: _chip(
                    "Fixed Amount Off",
                    controller.discountType.value == 'fixed',
                        () => controller.discountType.value = 'fixed',
                  ),
                ),
              ],
            )),
             SizedBox(height: 8.h),
            SizedBox(
              width: double.infinity,
              child: Obx(()=>_chip(
                  "Free Shipping",
                  controller.discountType.value == 'free',
                      () => controller.discountType.value = 'free'
              )),
            ),
             SizedBox(height: 16.h),
            TextTitleSmall(text: 'Discount Value',fontSize: 16,fontWeight: FontWeight.w500,),
            CustomFormFeild(
              text: '\$00',
              controller: controller.valueCtrl,
              imagePath: 'assets/images/create_discount.png',
              imageColors: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
            ),
             SizedBox(height: 20.h),
            TextTitleSmall(text: 'Apply To',fontSize: 16,fontWeight: FontWeight.w500,),
            SizedBox(height: 8.h),
            Obx(() => Row(
              children: [
                _chip(
                  "Specific Categories",
                  controller.applyTo.value == 'category',
                      () => controller.applyTo.value = 'category',
                ),
                _chip(
                  "Specific Products",
                  controller.applyTo.value == 'product',
                      () => controller.applyTo.value = 'product',
                ),
              ],
            )),
            const SizedBox(height: 8),
            Obx(() => _chip(
              "Entire Order",
              controller.applyTo.value == 'entire',
                  () => controller.applyTo.value = 'entire',
            )),

            const SizedBox(height: 20),

            /// Minimum Requirements
              TextTitleSmall(text: 'Minimum Requirements',fontSize: 16,fontWeight: FontWeight.w500,),
            const SizedBox(height: 8),
            Obx(() => Row(
              children: [
                _chip(
                  "Order Amount",
                  controller.minimumType.value == 'amount',
                      () => controller.minimumType.value = 'amount',
                ),
                _chip(
                  "Minimum Quantity",
                  controller.minimumType.value == 'quantity',
                      () => controller.minimumType.value = 'quantity',
                ),
              ],
            )),
             SizedBox(height: 8.h),
            CustomFormFeild(
              text: '\$00',
              controller: controller.minValueCtrl,
              imagePath: 'assets/images/create_discount.png',
              imageColors: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
            ),
             SizedBox(height: 20.h),
            TextTitleSmall(text: 'Usage Limit',fontSize: 16,fontWeight: FontWeight.w500,),
            const SizedBox(height: 8),
            Obx(() => Row(
              children: [
                _chip(
                  "Limit 50 uses total",
                  controller.usageLimit.value == 'total',
                      () => controller.usageLimit.value = 'total',
                ),
                _chip(
                  "1 use per customer",
                  controller.usageLimit.value == 'single',
                      () => controller.usageLimit.value = 'single',
                ),
              ],
            )),
             SizedBox(height: 20.h),
            /// Dates
            TextTitleSmall(text: 'Only visible to you',fontSize: 16,fontWeight: FontWeight.w500,),
            SizedBox(height: 6.h,),
            TextTitleSmall(text: 'Select dates between you want discount active.',color: Color(0xff636F85),),
             SizedBox(height: 8.h),
            Column(
              children: [
                // Start Time Box
                GestureDetector(
                  onTap: () => controller.pickStartDate(context),
                  child: Obx(
                        () => Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            controller.startDate.value.isNotEmpty ? controller.startDate.value : 'From',
                            style: TextStyle(fontSize: 14),
                          ),
                          Icon(Icons.calendar_month, size: 18,color: Color(0xff64748B),),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                GestureDetector(
                  onTap: () => controller.pickEndDate(context),
                  child: Obx(
                        () => Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 14.h,
                        horizontal: 16.w,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            controller.endDate.value.isNotEmpty ? controller.endDate.value : 'To',
                            style: TextStyle(fontSize: 14.sp),
                          ),
                          Icon(Icons.calendar_month, size: 18,color: Color(0xff64748B),),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      /// Create Button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: CustomButton(text: 'Create Discount',
          image: SvgPicture.asset('assets/images/percent.svg',color: Colors.white,),
        ),
      ),
    );
  }

  /// Widgets
  Widget _inputField(String hint, TextEditingController ctrl) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  Widget _chip(String text, bool selected, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          padding:  EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: Color(0xffFFFFFF),
            border: Border.all(
              color: selected ? Color(0xff0052FF) : Color(0xffD1D6DB),
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextTitleSmall(
              text: text,
            fontWeight: FontWeight.w600,
            color: selected ? Color(0xff0052FF) : Color(0xff636F85),
          )
        ),
      ),
    );
  }

  Widget _dateField(String hint) {
    return TextField(
      readOnly: true,
      decoration: InputDecoration(
        hintText: hint,
        suffixIcon: const Icon(Icons.calendar_today),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
