 import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';

import '../../../core/common/text_title_small.dart';
import '../controllers/edit_profile_controller.dart';

class EditProfileView extends GetView<EditProfileController> {
  const EditProfileView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
        appBar: AppBar(
          title: TextTitleSmall(text: 'Edit Profile',fontSize: 18,fontWeight: FontWeight.w600,),
          leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Image.asset('assets/images/back_button.png'),
          ),
        ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _label('Email'),
                      _inputField(
                        hint: 'Enter your email',
                        icon: Icons.email_outlined,
                      ),

                      _label('Phone Number'),
                      _inputField(
                        hint: 'Enter your Number',
                        icon: Icons.phone_outlined,
                      ),

                      _label('Store Link'),
                      _inputField(
                        hint: 'Enter your Store Link',
                        icon: Icons.link_outlined,
                      ),

                      _label('City'),
                      _inputField(
                        hint: 'e.g. New York',
                        suffixIcon: Icons.location_on_outlined,
                      ),

                      _label('Store Name'),
                      _inputField(
                        hint: 'Enter your Store Name',
                        suffixIcon: Icons.shop,
                      ),
                    ],
                  ),
                ),
              ),

              /// Update button
             Padding(
               padding: const EdgeInsets.only(bottom: 20.0),
               child: CustomButton(text: 'Update'),
             ),
            ],
          ),
        ),
      ),
    );
  }

  /// ---------------- Widgets ----------------

  Widget _label(String text) {
    return Padding(
      padding: EdgeInsets.only(top: 14.h, bottom: 6.h),
      child: TextTitleSmall(text: text,fontSize: 16,fontWeight: FontWeight.w500,),
    );
  }

  Widget _inputField({
    required String hint,
     IconData? icon,
    IconData? suffixIcon,
  }) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.inter(fontSize: 14.sp, color: Color(0xff636F85)),
        prefixIcon: Icon(icon, size: 18.sp,color: Color(0xff64748B),),
        suffixIcon:
        suffixIcon != null ? Icon(suffixIcon, size: 18.sp,color: Color(0xff64748B),) : null,
        contentPadding:
        EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: const Color(0xffE5E7EB)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: const Color(0xffE5E7EB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: const BorderSide(color: Color(0xff0052FF)),
        ),
      ),
    );
  }
}
