import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';
import 'package:mhd221_app/app/modules/order_screen/controllers/order_screen_controller.dart';

import '../views/review_screen.dart';

class OrderDetailsBottomSheet extends StatelessWidget {
  final Map<String, dynamic> order;

  OrderDetailsBottomSheet({super.key, required this.order});
  final controller = Get.find<OrderScreenController>();
  @override
  Widget build(BuildContext context) {
    final customer = order['customer'];
     statusColor(String status) {
      switch (status) {
        case 'Processing':
          return const Color(0xff0052FF);
        case 'Shipped':
          return const Color(0xff9810FA);
        case 'Delivered':
          return const Color(0xff34A853);
        case 'Cancelled':
          return const Color(0xffE7000B);
        default:
          return const Color(0xff0052FF);
      }
    }
    return Container(
      height: Get.height * 0.8,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextTitleSmall(
                  text: 'Order Details',
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),

            TextTitleSmall(text: '#${order['id']}'),

            SizedBox(height: 12.h),

            /// Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextTitleSmall(text: 'Status'),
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
            SizedBox(height: 12.h),
            order['status'] == 'Delivered' ?
            GestureDetector(
              onTap: () {
                Get.to(ReviewScreen());
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.star,color: Color(0xffFAAD14),),
                  TextTitleSmall(text: '4.5',fontSize: 16,fontWeight: FontWeight.w600,),
                  TextTitleSmall(text: '(234)',fontSize: 16,fontWeight: FontWeight.w600,color: Color(0xff636F85),),
                ],
              ),
            ) : SizedBox.shrink(),
             SizedBox(height: 20.h),
            /// Customer Info
            TextTitleSmall(text: 'Customer',color: Color(0xff636F85),),
            SizedBox(height: 12.h),
            _card(
              child: Column(
                children: [
                  _row(Icons.person_outline_outlined, customer['name']),
                  _row(Icons.email_outlined, customer['email']),
                  _row(Icons.phone, customer['phone']),
                  _row(Icons.location_on_outlined, customer['address']),
                ],
              ),
            ),
            SizedBox(height: 12.h),
            /// Order Summary
            TextTitleSmall(text: 'Order Summary',color: Color(0xff636F85),),
            SizedBox(height: 12.h),
            _card(
              child: Column(
                children: [
                  _summaryRow("Items", "${order['items']}"),
                  _summaryRow("Order Date", order['orderDate']),
                  const Divider(),
                  _summaryRow(
                    "Total",
                    "\$${order['price']}",
                    isBold: true,
                    color: Color(0xff9810FA),
                  ),
                ],
              ),
            ),

            SizedBox(height: 24.h),

            /// Action Buttons
            CustomButton(text: 'Mark as ${order['status']}',backgroundColor: statusColor(order['status'])),

            const SizedBox(height: 10),

            CustomButton(
              text: 'Cancel Order',
              backgroundColor: Color(0xffFEF2F2),
              textColor: Color(0xffE7000B),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Widgets ----------------

  Widget _row(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          CircleAvatar(
            radius: 15.r,
            backgroundColor: Color(0xff0052FF).withAlpha((2.56 * 20).toInt()),
            child: Icon(icon, size: 18.sp, color: Color(0xff0052FF)),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: TextTitleSmall(text: text, color: Color(0xff636F85)),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(
    String title,
    String value, {
    bool isBold = false,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextTitleSmall(text: title, color: Color(0xff636F85)),
          TextTitleSmall(
            text: value,
            fontWeight: FontWeight.w600,
            color: isBold ? color : Color(0xff1E1E1E),
          ),
        ],
      ),
    );
  }

  Widget  _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Color(0xffF3F4F6),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          child,
        ],
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Pending':
        return Colors.orange;
      case 'Processing':
        return Colors.blue;
      case 'Shipped':
        return Colors.purple;
      case 'Delivered':
        return Colors.green;
      case 'Cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
