import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';

import '../controllers/order_screen_controller.dart';

class ReviewScreen extends StatelessWidget {
  ReviewScreen({super.key});
  final controller = Get.find<OrderScreenController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextTitleSmall(text: 'Reviews',fontSize: 18,fontWeight: FontWeight.w600,),
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Image.asset('assets/images/back_button.png'),
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16.w),
        itemCount: controller.reviewsList.length,
        itemBuilder: (context, index) {
          final review = controller.reviewsList[index];

          return Container(
            margin: EdgeInsets.only(bottom: 14.h),
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14.r),
              boxShadow: [
                BoxShadow(
                  color: Color(0xff000000).withAlpha((2.56 * 10).toInt()),
                  blurRadius: 10,
                  offset: Offset(0, 0),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(9.r),
                      child: Image.asset(
                        review['image'],
                        width: 50.w,
                        height: 50.h,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return CircularProgressIndicator();
                        },
                      ),
                    ),

                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextTitleSmall(text: review['name'],fontSize: 16,fontWeight: FontWeight.w600,),
                          SizedBox(height: 2.h),
                          TextTitleSmall(text: review['time'],fontSize: 12,),
                        ],
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         Icon(
                          Icons.star,
                          color: Color(0xffF59E0B),
                          size: 18.sp,
                        ),
                        SizedBox(width: 4.w),
                        TextTitleSmall(text: review['rating'].toString(),color: Color(0xff000000),),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                /// Comment
                TextTitleSmall(text: review['comment'],fontSize: 12,fontWeight: FontWeight.w600,color: Color(0xff636F85),),

                /// Images
                if (review['images'].isNotEmpty) ...[
                  SizedBox(height: 10.h),
                  SizedBox(
                    height: 80.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: review['images'].length,
                      separatorBuilder: (_, __) => SizedBox(width: 8.w),
                      itemBuilder: (context, imgIndex) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(10.r),
                          child: Image.asset(
                            review['images'][imgIndex],
                            width: 110.w,
                            height: 80.h,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(Icons.image_not_supported_outlined);
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
