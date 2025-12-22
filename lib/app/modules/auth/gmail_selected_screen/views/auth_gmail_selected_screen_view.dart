import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/auth_gmail_selected_screen_controller.dart';

class AuthGmailSelectedScreenView
    extends GetView<AuthGmailSelectedScreenController> {
  const AuthGmailSelectedScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.all(16.0.w),
          child: Column(
            children: [
              Row(
                spacing: 30.w,
                children: [
                  Text('Preferred Language',style: GoogleFonts.poppins(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff263238)
                  ),),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(
                            color: const Color(0xff000000).withAlpha(38),
                            width: 1.w,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(
                            color: const Color(0xff000000).withAlpha(38),
                            width: 1.w,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(
                            color: const Color(0xff000000).withAlpha(38),
                            width: 1.w,
                          ),
                        ),
                      ),
                      icon: const Icon(Icons.keyboard_arrow_down_outlined),
                      initialValue: controller.selectedLanguage.value,
                        items:  ['English','Spanish','Arabic'].map((lang) {
                          return DropdownMenuItem(
                            value: lang,
                            child: Text(lang),
                          );
                        }).toList(),
                        onChanged: ( value){
                          controller.selectedLanguage.value = value!;
                        }

                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
