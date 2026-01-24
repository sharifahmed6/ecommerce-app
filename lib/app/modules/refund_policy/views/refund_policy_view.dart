import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';

import '../../../core/common/text_title_small.dart';
import '../controllers/refund_policy_controller.dart';

class RefundPolicyView extends GetView<RefundPolicyController> {
  const RefundPolicyView({super.key});
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: TextTitleSmall(text: 'Refund Policy',fontSize: 18.sp,fontWeight: FontWeight.w600,),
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
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextTitleSmall(
                       text: 'LAST UPDATED',
                      fontSize: 12,
                      color: Color(0xff636F85),
                    ),
                    SizedBox(height: 8.h,),
                    TextTitleSmall(
                      text: 'October 24, 2023',
                      fontSize: 12,
                    ),
                    _card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          TextTitleSmall(text: 'At Mashop, we are committed to ensuring fair trading practices for all our merchants. Please read our refund policy carefully to understand your rights and obligations regarding returns, exchanges, and refund processing.',color: Color(0xff636F85),),
                        ],
                      ),
                    ),

                     SizedBox(height: 16.h),

                    _card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _title('1. Eligibility for Refunds'),
                          TextTitleSmall(text: 'Merchants are eligible for a refund on subscription fees if a request is made within 14 days of the initial purchase. Transaction fees are generally non- refundable unless caused by a technical error on our platform.',color: Color(0xff636F85),),
                        ],
                      ),
                    ),

                     SizedBox(height: 16.h),

                    _card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _title('2. Non-refundable Items'),
                          _bullet('Downloadable software products'),
                          _bullet('Services already performed'),
                          _bullet('Gift cards or promotional credits'),
                        ],
                      ),
                    ),

                     SizedBox(height: 16.h),
                    _card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _title('3. Processing Time'),
                          TextTitleSmall(text: '5-10 Business Days',fontSize: 16,fontWeight: FontWeight.w600,),
                          SizedBox(height: 8.h,),
                          TextTitleSmall(text: 'Once your refund is approved, we will initiate a refund to your original method of payment. You will receive the credit within a certain amount of days, depending on your card issuer\'s policies.',color: Color(0xff636F85),)
                        ],
                      ),
                    ),
                     SizedBox(height: 16.h),
                    _card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _title('4. Contact Us'),
                          TextTitleSmall(text: 'If you have any questions about our Returns and Refunds Policy, please contact us by email:',color: Color(0xff636F85),),
                          TextTitleSmall(text: 'support@mashop.com',fontWeight: FontWeight.w600,fontSize: 16,)
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: CustomButton(text: 'Contact Support'),
            )
          ],
        ),
      ),
    );
  }
  Widget _card({required Widget child}) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Color(0xff000000).withAlpha((2.56 * 10).toInt()),
          blurRadius: 10,
          offset: const Offset(0, 0),
        ),
      ],
    ),
    child: child,
  );
  Widget _bullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '•',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.6,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _title(String text) => Padding(
    padding:  EdgeInsets.only(bottom: 6),
    child: TextTitleSmall(text: text,fontWeight: FontWeight.w600,fontSize: 20,),
  );
}
