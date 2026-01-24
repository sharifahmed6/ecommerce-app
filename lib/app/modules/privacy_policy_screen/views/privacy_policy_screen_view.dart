import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../core/common/text_title_small.dart';
import '../controllers/privacy_policy_screen_controller.dart';

class PrivacyPolicyScreenView extends GetView<PrivacyPolicyScreenController> {
  const PrivacyPolicyScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: TextTitleSmall(text: 'Privacy Policy',fontSize: 18,fontWeight: FontWeight.w600,),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'LAST UPDATED: OCTOBER 24, 2023',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                  letterSpacing: 0.5,
                ),
              ),
               SizedBox(height: 12.h),
               TextTitleSmall(text: 'Your privacy is important to us. This policy outlines how Mashop collects, uses, and protects your information when you use our merchant services.',color: Color(0xff636F85),),
               SizedBox(height: 16.h),

              _card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _sectionTitle('1. Information We Collect'),
                    TextTitleSmall(text: 'We collect information you provide directly to us when you create a merchant account, list products, or process orders. This includes:',color: Color(0xff636F85),),
                   SizedBox(height: 8.h,),
                    _bullet('Business details and tax identification'),
                    _bullet('Contact information (email, phone number)'),
                    _bullet('Payment credentials and bank account details'),
                    _bullet('Inventory and product data'),
                    _sectionTitle('2. How We Use Your Data'),
                    TextTitleSmall(text: 'We use the information we collect to operate, maintain, and improve our services. Specifically, we use your data to:',color: Color(0xff636F85),),
                    SizedBox(height: 8.h,),
                    _bullet('Process transactions and send related information, including confirmations and invoices.'),
                    _bullet('Monitor and analyze trends, usage, and activities in connection with our services.'),
                    _bullet('Detect, investigate, and prevent fraudulent transactions and other illegal activities.'),
                  SizedBox(height: 16.h,),
                    _sectionTitle('3. Data Sharing'),
                    TextTitleSmall(text: 'We may share your information with third- party vendors, consultants, and other service providers who need access to such information to carry out work on our behalf. We ensure these parties are bound by strict confidentiality agreements.',color: Color(0xff636F85),),
                    SizedBox(height: 16.h,),
                    _sectionTitle('3. Data Sharing'),
                    TextTitleSmall(text: 'We may share your information with third- party vendors, consultants, and other service providers who need access to such information to carry out work on our behalf. We ensure these parties are bound by strict confidentiality agreements.',color: Color(0xff636F85),),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- Helpers ----------

  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Color(0xff000000).withAlpha((2.560*10).toInt()),
            blurRadius: 10,
            offset:  Offset(0, 0),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: TextTitleSmall(text: text,fontWeight: FontWeight.w600,fontSize: 20,),
    );
  }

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

}
