import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/image_url.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';

import '../controllers/notification_screen_controller.dart';

class NotificationScreenView extends GetView<NotificationScreenController> {
  const NotificationScreenView({super.key});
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
        title: TextTitleSmall(text: "Notification",fontWeight: FontWeight.w600,fontSize: 18.sp),
      ),
      body: Obx(() {
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.notifications.length,
          itemBuilder: (context, sectionIndex) {
            final section = controller.notifications[sectionIndex];
            final items = section['items'] as List;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: TextTitleSmall(text: "${section['section']} (${items.length})",fontSize: 18,fontWeight: FontWeight.w600,),
                ),

                /// Notification Cards
                ...List.generate(items.length, (index) {
                  final item = items[index];

                  return Container(
                    margin:  EdgeInsets.only(bottom: 10),
                    padding:  EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: Color(0xffFFFFFF),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: Color(0xffF3F4F6),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xff000000).withAlpha((2.56 * 10).toInt()),
                          blurRadius: 10.r,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        /// Icon
                        Container(
                          height: 40.h,
                          width: 40.w,
                          decoration: BoxDecoration(
                            color: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.notifications_none,
                            color: Color(0xff0052FF),
                          ),
                        ),
                         SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextTitleSmall(text: item['title'] ?? '',fontSize: 14,fontWeight: FontWeight.w500,),
                              const SizedBox(height: 4),
                              TextTitleSmall(text: item['time'] ?? '',fontSize: 10,color: Color(0xff636F85),),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            );
          },
        );
      })
    );
  }
}
