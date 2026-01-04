import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/core/common/custom_form_feild.dart';

import '../../../../core/common/text_title_small.dart';
import '../controllers/store_setting_setup_payments_controller.dart';
import '../model/payment_model.dart';
import '../widget/payment_tile.dart';

class StoreSettingSetupPaymentsView
    extends GetView<StoreSettingSetupPaymentsController> {
  const StoreSettingSetupPaymentsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Setup Payments")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(
          () => Column(
            children: [
              ...controller.payments.map((payment) {
                return Container(
                  margin: EdgeInsets.only(bottom: 12),
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 12.h,
                  ),
                  decoration: BoxDecoration(
                    color: Get.isDarkMode ? Colors.black : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Color(0xffF3F4F6)),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xff000000).withAlpha((2.56 * 10).toInt()),
                        blurRadius: 10,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        payment.imagePath,
                        width: 30.w,
                        height: 30.h,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) {
                          return Icon(
                            Icons.image_not_supported,
                            size: 30.sp,
                            color: Colors.grey,
                          );
                        },
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Text(
                          payment.name,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),

                      /// Wave special button
                      if (payment.requiresPhone && !payment.connected)
                _paymentButton('Add Phone #',Color(0xffFFFFFF),payment,()=> showWaveBottomSheet(context, payment),Color(0xff0052FF),Color(0xffE5E7EB))

                      /// Connected state
                      else if (payment.connected)
                        _paymentButton('Connected',Color(0xff0052FF),payment,() => controller.disconnectWave(payment),Color(0xffFFFFFF),Color(0xff0052FF))
                      /// Normal connect
                      else
                        _paymentButton('Connect',Color(0xffFFFFFF),payment,()=> controller.togglePayment(payment),Color(0xff0052FF),Color(0xffE5E7EB)),
                    ],
                  ),
                );
              }).toList(),

              /// Cash on Delivery
              Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                decoration: BoxDecoration(
                  color: Get.isDarkMode ? Colors.black : Colors.white,
                  borderRadius: BorderRadius.circular(14.r),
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
                    value: controller.cashOnDelivery.value,
                    onChanged: controller.toggleCashOnDelivery,
                    title: Row(
                      children: [
                        Image.asset(
                          'assets/images/cash_on_delevery.png',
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
      ),
    );
  }

  Widget _paymentButton(String text,Color textColor,PaymentModel payment,  VoidCallback onTap,Color color,Color borderColor) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: borderColor),
        ),
        child: TextTitleSmall(
          text: text,
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  void showWaveBottomSheet(BuildContext context, PaymentModel payment) {
    final phoneController = TextEditingController();

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// drag handle
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
             SizedBox(height: 20.h),
            /// Wave logo
             CircleAvatar(
               radius: 50.r,
                 child: Image.asset('assets/images/wave_money_payment.png',width: 100.w,height: 100.h,)),
             SizedBox(height: 8.h),
             TextTitleSmall(text: 'Phone Number',fontSize: 16.sp,fontWeight: FontWeight.w500,),
             SizedBox(height: 8.h),
            CustomFormFeild(
                text: 'Enter your Number',
              icon: Icons.call
            ),
             SizedBox(height: 15.h),
            CustomButton(text: 'Add & Connect'),
          ],
        ),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }
}
