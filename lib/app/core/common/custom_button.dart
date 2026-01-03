import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.onTap,
    this.icon,
    this.image,
    this.backgroundColor,
    this.textColor,
    this.iconColor,
    this.borderColor,
    this.fontSize,
    this.radius,
  });

  final String text;
  final VoidCallback? onTap;

  // optional
  final IconData? icon;
  final Widget? image;

  final Color? backgroundColor;
  final Color? textColor;
  final Color? iconColor;
  final Color? borderColor;
  final double? fontSize;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.primary, // ✅ default
          borderRadius: BorderRadius.circular(radius ?? 11.r),
          border: Border.all(
            color: borderColor ?? Colors.transparent,
          )
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ✅ ICON
            if (icon != null) ...[
              Icon(
                icon,
                color: iconColor ?? Colors.white,
                size: 22.sp,
              ),
              SizedBox(width: 10.w),
            ],

            // ✅ IMAGE / SVG
            if (image != null) ...[
              image!,
              SizedBox(width: 10.w),
            ],

            // ✅ TEXT
            Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: fontSize ?? 16.sp,
                fontWeight: FontWeight.w600,
                color: textColor ?? Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
