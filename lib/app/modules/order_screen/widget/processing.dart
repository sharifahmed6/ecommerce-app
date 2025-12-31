import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../core/common/text_title_small.dart';
import '../controllers/order_screen_controller.dart';

class Processing extends StatelessWidget {
   Processing({super.key});

  final controller = Get.find<OrderScreenController>();
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: controller.processingOrders.length,
      itemBuilder: (context, index) {
        final order = controller.processingOrders[index];
        final customer = order['customer'];
        return GestureDetector(
          onTap: () {
            controller.openOrderDetails(order);
          },
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: Color(0xffFFFFFF),
              borderRadius: BorderRadius.circular(8.r),
              boxShadow: [
                BoxShadow(
                  color: Color(0xff000000).withAlpha((2.56 * 10).toInt()),
                  blurRadius: 10,
                  spreadRadius: 0,
                  offset: Offset(0, 0),
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const TextTitleSmall(
                        text: 'Customer Details',
                        color: Color(0xff000000),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      GestureDetector(
                        onTap: () {
                          controller.toggleExpand(index);
                        },
                        child: Container(
                          alignment: Alignment.center,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(100.r),
                            border: Border.all(color: Color(0xffD1D6DB)),
                          ),
                          child: Obx(()=> Icon(
                            controller.expandedIndex.value == index
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            color: Color(0xff000000),
                            size: 18.sp,
                          )),
                        ),
                      ),
                    ],
                  ),
                  /// Email & Phone (same row)
                  SizedBox(height: 8.h,),
                  Obx(
                        () => controller.expandedIndex.value == index
                        ? Column(
                      children: [
                        SizedBox(height: 8.h),

                        /// Email & Phone
                        Row(
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  iconBox(Icons.email_outlined),
                                  SizedBox(width: 6.w),
                                  Expanded(
                                    child: TextTitleSmall(
                                      text: customer['email'],
                                      color: Color(0xff636F85),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Row(
                                children: [
                                  iconBox(Icons.phone),
                                  SizedBox(width: 6.w),
                                  Expanded(
                                    child: TextTitleSmall(
                                      text: customer['phone'],
                                      color: Color(0xff636F85),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 8.h),

                        /// Address
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            iconBox(Icons.location_on_outlined),
                            SizedBox(width: 6.w),
                            Expanded(
                              child: TextTitleSmall(
                                text: customer['address'],
                                color: Color(0xff636F85),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                        : const SizedBox(),
                  ),

                  SizedBox(height: 16.h),

                  /// Order ID & Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextTitleSmall(
                        text: "Trans ID. ${order['id']}",
                        color: Color(0xff0052FF),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      TextTitleSmall(
                        text: "\$${order['price']}",
                        color: Color(0xff0052FF),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextTitleSmall(
                        text: order['orderDate'].toString(),
                        color: Color(0xff636F85),
                      ),
                      TextTitleSmall(
                        text: 'Paid via Paypal',
                        color: Color(0xff636F85),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),

                  /// Items & Status
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset('assets/images/shoping_icon.svg'),
                          SizedBox(width: 4.w),
                          TextTitleSmall(
                            text: "${order['items']} items",
                            color: Color(0xff636F85),
                            fontSize: 12,
                          ),
                        ],
                      ),

                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: controller.statusColor(order['status']),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            controller.statusIcon(order['status']),
                            SizedBox(width: 4.w),
                            TextTitleSmall(
                              text: order['status'],
                              color: controller.textColor(order['status']),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
  Widget iconBox(IconData icon) {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xff0052FF).withAlpha((2.56 * 20).toInt()),
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Icon(icon, color: Color(0xff0052FF), size: 14.sp),
    );
  }
}
