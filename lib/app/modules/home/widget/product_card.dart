import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductCard extends StatelessWidget {
  final String title;
  final String value;
  final String percent;
  final Widget image;
  final bool isNegative;

  const ProductCard({
    required this.title,
    required this.value,
    required this.percent,
    required this.image,
    this.isNegative = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 12.r,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18.r,
            backgroundColor: Colors.grey.shade100,
            child: image,
          ),
          Text(value,
              style:
              TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold)),
          SizedBox(height: 4.h),
          Text(title,
              style:
              TextStyle(color: Colors.grey, fontSize: 13.sp)),
          SizedBox(height: 6.h),
          Text(
            percent,
            style: TextStyle(
              color: isNegative ? Colors.red : Colors.green,
              fontSize: 12.r,
            ),
          ),
        ],
      ),
    );
  }
}