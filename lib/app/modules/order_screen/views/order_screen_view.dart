import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';

import '../controllers/order_screen_controller.dart';
import '../widget/all_product.dart';

class OrderScreenView extends GetView<OrderScreenController> {
  const OrderScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OrderScreenView'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // ---------- Top Filter Tabs ----------
          Obx(() => SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              children: List.generate(6, (index) {
                final texts = [
                  'All (8)',
                  'Pending (2)',
                  'Processing (2)',
                  'Shipped (2)',
                  'Delivered (1)',
                  'Cancelled (1)',
                ];

                return GestureDetector(
                  onTap: () => controller.changeIndex(index),
                  child: Container(
                    margin: EdgeInsets.only(right: 8.w),
                    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10),
                    decoration: BoxDecoration(
                      color: controller.selectedIndex.value == index
                          ? const Color(0xff0052FF)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(100.r),
                      border: Border.all(
                        color: controller.selectedIndex.value == index
                            ? const Color(0xff0052FF)
                            : const Color(0xffD1D6DB),
                      ),
                    ),
                    child: TextTitleSmall(
                      text: texts[index],
                      color: controller.selectedIndex.value == index
                          ? Colors.white
                          : const Color(0xff1E1E1E),
                    ),
                  ),
                );
              }),
            ),
          )),

          SizedBox(height: 16.h),

          // ---------- CONTENT (IMPORTANT FIX) ----------
          Expanded(
            child: Obx(() {
              if (controller.selectedIndex.value == 0) {
                return AllProduct();
              } else {
                return Center(
                  child: Text('Hello'),
                );
              }
            }),
          ),
        ],
      ),
    );
  }
}
