import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class TextTitle extends StatelessWidget {
  const TextTitle({super.key, required this.text, this.color});
final String text;
final Color? color;
  @override
  Widget build(BuildContext context) {
    return Text(
        text,
      style: GoogleFonts.poppins(
            fontSize: 21.sp,
            fontWeight: FontWeight.w600,
            color: color ?? Color(0xff263238),
          ),
    );
  }
}
