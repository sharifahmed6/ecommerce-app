import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';

class CustomFormFeild extends StatelessWidget {
  const CustomFormFeild({
    super.key,
    required this.text,
    this.icon,
    this.imagePath,
  });

  final String text;
  final IconData? icon;
  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        prefixIcon: _prefixWidget(),
        hint: TextTitleSmall(
          text: text,
          fontSize: 15.sp,
          color: const Color(0xff000000).withAlpha((2.56 * 40).toInt()),
        ),
      ),
    );
  }

  /// prefix icon / image widget
  Widget? _prefixWidget() {
    if (icon == null && imagePath == null) return null;

    return Container(
      margin: EdgeInsets.all(3.w),
      width: 32.w,
      height: 32.w,
      decoration: BoxDecoration(
        color: const Color(0xff0052FF).withAlpha((2.56 * 12).toInt()),
        borderRadius: BorderRadius.circular(50.r),
      ),
      child: Center(
        child: icon != null
            ? Icon(
          icon,
          size: 19.sp,
          color: const Color(0xff0052FF),
        )
            : Image.asset(
          imagePath!,
          width: 18.w,
          height: 18.w,
        ),
      ),
    );
  }
}
