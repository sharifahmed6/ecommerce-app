import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class TextTitleSmall extends StatelessWidget {
  const TextTitleSmall({
    super.key,
    required this.text,
    this.color,
    this.fontWeight,
    this.textAlign,
    this.fontSize,
  });

  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: GoogleFonts.poppins(
        fontSize: (fontSize ?? 14).sp, // default + ScreenUtil
        fontWeight: fontWeight ?? FontWeight.w400,
        color: color ?? Color(0xff000000),
      ),
    );
  }
}
