import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';

class CustomFormFeild extends StatelessWidget {
   CustomFormFeild({
    super.key,
    required this.text,
    this.icon,
    this.imagePath,
     this.obsecureIcon,
     this.controller,
     this.obscureText = false,
     this.onChange,
     this.imageColors,
     this.maxLine,
  });

  final String text;
  final IconData? icon;
  final String? imagePath;
   final bool obscureText;
   IconData? obsecureIcon;
   TextEditingController? controller;
   final VoidCallback? onChange;
   Color? imageColors;
   int? maxLine;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      maxLines: maxLine,
      decoration: InputDecoration(
        suffixIcon: GestureDetector(
          onTap: onChange,
            child: Icon(obsecureIcon,color: const Color(0xff64748B),)
        ),
        prefixIcon: _prefixWidget(),
        hint: TextTitleSmall(text: text, color: const Color(0xff636F85)),
        contentPadding: EdgeInsets.all(16.w),
      ),
    );
  }

  /// prefix icon / image widget
  Widget? _prefixWidget() {
    if (icon == null && imagePath == null) return null;

    return Container(
      margin: EdgeInsets.all(3.w),
      width: 10.w,
      height: 10.h,
      decoration: BoxDecoration(
        color: imageColors ?? Colors.transparent,
        borderRadius: BorderRadius.circular(50.r),
      ),
      child: Center(
        child: icon != null
            ? Icon(
          icon,
          size: 20.sp,
          color: const Color(0xff636F85),
        )
            : Image.asset(
          imagePath!,
          width: 19.w,
          height: 19.w,
        ),
      ),
    );
  }
}
