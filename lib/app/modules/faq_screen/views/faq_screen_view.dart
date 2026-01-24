import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';

import '../../../core/common/text_title_small.dart';
import '../controllers/faq_screen_controller.dart';

class FaqScreenView extends GetView<FaqScreenController> {
  const FaqScreenView({super.key});
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: TextTitleSmall(text: 'FAQa',fontSize: 18.sp,fontWeight: FontWeight.w600,),
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset('assets/images/back_button.png'),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _section('MANAGING ORDERS'),
            FAQTile(
              index: 0,
              title: 'How do I fulfill an order?',
            ),
            FAQTile(
              index: 1,
              title: 'Can I edit a customer\'s address?',
            ),

            _section('PAYMENTS & PAYOUTS'),
            FAQTile(
              index: 2,
              title: 'When do I get paid?',
              description:
              'Payouts are processed every Monday for the previous week\'s sales. '
                  'It typically takes 2–3 business days to reach your bank account '
                  'depending on your financial institution.',
            ),
            FAQTile(
              index: 3,
              title: 'How to process a refund?',
            ),

            _section('ACCOUNT SETTINGS'),
            FAQTile(
              index: 4,
              title: 'How do I change my shop logo?',
            ),

            const SizedBox(height: 24),

            _helpCard(),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _section(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8, top: 16),
    child: TextTitleSmall(text: text),
  );

  Widget _helpCard() => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
          color: Color(0xff000000).withAlpha((2.56 * 10).toInt()),
          blurRadius: 10,
          offset: Offset(0, 0)
        )
      ]
    ),
    child: Column(
      children: [
        CircleAvatar(
          backgroundColor: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
          child: SvgPicture.asset('assets/images/chat_support.svg',width: 18,height: 18,),
        ),
         SizedBox(height: 12.h),
        TextTitleSmall(text: 'Still need help?',fontSize: 18,fontWeight: FontWeight.w600,),
         SizedBox(height: 6.h),
        TextTitleSmall(text: 'Our support team is available 24/7 to assist you with any issues.',color: Color(0xff636F85),textAlign: TextAlign.center,),
        const SizedBox(height: 14),
        CustomButton(
            text: 'Chat with Support',
          image: SvgPicture.asset('assets/images/message.svg'),
        )
      ],
    ),
  );
}
class FAQTile extends StatelessWidget {
  final int index;
  final String title;
  final String? description;

  FAQTile({
    super.key,
    required this.index,
    required this.title,
    this.description,
  });

  final FaqScreenController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isOpen = controller.expandedIndex.value == index;

      return GestureDetector(
        onTap: () => controller.toggle(index),
        child: Container(
          margin:  EdgeInsets.only(bottom: 10),
          padding:
           EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: [
              BoxShadow(
                color: Color(0xff000000).withAlpha((2.56 * 10).toInt()),
                blurRadius: 10,
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextTitleSmall(text: title,fontSize: 16,fontWeight: FontWeight.w600,),
                  ),
                  AnimatedRotation(
                    duration: const Duration(milliseconds: 200),
                    turns: isOpen ? 0.5 : 0,
                    child: const Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              if (isOpen && description != null) ...[
                const SizedBox(height: 10),
                TextTitleSmall(text: description!,color: Color(0xff636F85),),
              ],
            ],
          ),
        ),
      );
    });
  }
}
