import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';

import '../../../core/common/image_url.dart';
import '../../../core/common/text_title_small.dart';
import '../controllers/discount_list_screen_controller.dart';

class DiscountListScreenView extends GetView<DiscountListScreenController> {
  const DiscountListScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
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
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Obx(() {
              if(controller.discounts.isEmpty){
                return Padding(
                  padding: EdgeInsets.all(8.0.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding:  EdgeInsets.only(top: screenHeight * 0.1),
                        child: Center(child: SvgPicture.asset('assets/images/discountPageImage.svg')),
                      ),
                      TextTitleSmall(
                        text: 'Create Discounts for customers to encourage them to buy.',
                        color: Color(0xff000000),
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 16.h),
                      TextTitleSmall(
                        text: 'Lorem ipsum dolor sit amet conse ctetur. Senectus sed vitae enim.',
                        color: Color(0xff636F85),
                        fontSize: 16,
                        textAlign: TextAlign.center,
                      )
                    ],
                  ),
                );
              }
              return Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: controller.discounts.length,
                  itemBuilder: (context, index) {
                    final item = controller.discounts[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xff000000).withAlpha((2.56 * 10).toInt()),
                            blurRadius: 8.r,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextTitleSmall(text: item.title,fontSize: 20,fontWeight: FontWeight.w600,color: Color(0xff000000),),
                               Row(
                                 spacing: 6.w,
                                 children: [
                                   SvgPicture.asset('assets/images/percent.svg'),
                                   TextTitleSmall(text: '5%',color: Color(0xff0052FF),fontSize: 18,fontWeight: FontWeight.w600,)
                                 ],
                               ),
                            ],
                          ),
                           SizedBox(height: 8.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                   Icon(Icons.calendar_month, size: 16.sp,color: Color(0xff64748B),),
                                   SizedBox(width: 6.w),
                                  TextTitleSmall(text: item.date),
                                ],
                              ),
                              GestureDetector(
                                onTap: () => controller.openStatusSheet(index),
                                child: Container(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: item.isActive
                                        ? Color(0xff0052FF)
                                        : Color(0xff0052FF).withAlpha(128),
                                    borderRadius: BorderRadius.circular(20.r),
                                  ),
                                  child: Row(
                                    spacing: 5.w,
                                    children: [
                                      Text(
                                        item.isActive ? "Active" : "Inactive",
                                        style: GoogleFonts.inter(
                                          color: Colors.white,
                                          fontSize: 16.sp,
                                        ),
                                      ),
                                       Icon(
                                        Icons.keyboard_arrow_down,
                                        color: Colors.white,
                                        size: 16.sp,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CustomButton(text: 'Create Discount',onTap: () {
          Get.toNamed(Routes.CREATE_DISCOUNT_SCREEN);
        },
          image: SvgPicture.asset('assets/images/percent.svg',color: Colors.white,),
        ),
      ),
    );
  }
}
