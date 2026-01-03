import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mhd221_app/app/core/common/image_url.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';
import '../../../../core/common/text_title.dart';
import '../controllers/auth_gmail_selected_screen_controller.dart';

class AuthGmailSelectedScreenView
    extends GetView<AuthGmailSelectedScreenController> {
  const AuthGmailSelectedScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(14.0.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                _selectedLanguageDropdownButon(),
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xff000000).withAlpha(56),
                        offset: Offset(2, 2),
                        blurRadius: 80,
                        spreadRadius: -50,
                      ),
                    ],
                  ),
                  child: SvgPicture.asset(ImageUrl.loginScreen),
                ),
                TextTitle(text: 'Your Mini Stores Partner'),
                SizedBox(height: screenHeight * 0.02),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 0),
                  child: TextTitleSmall(text: '🎁 New users get 25 free tokens + first month free!',textAlign: TextAlign.center,fontSize: 16,color: Color(0xff263238),),
                ),
                SizedBox(height: screenHeight * 0.02),
                _socialMediaCard(
                  text: 'Continue with Google',
                  icon: Icons.email_outlined,
                  onTap: () {},
                ),
                SizedBox(height: screenHeight * 0.02),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Divider(
                        color: Color(0xff000000).withAlpha((2.56 * 15).toInt()),
                      ),
                    ),
                    SizedBox(width: screenHeight * 0.02),
                    TextTitleSmall(
                      text: 'OR',
                      color: Color(0xff000000).withAlpha((2.56 * 66).toInt()),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(width: screenHeight * 0.02),
                    Expanded(
                      flex: 2,
                      child: Divider(
                        color: Color(0xff000000).withAlpha((2.56 * 15).toInt()),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.02),
                _socialMediaCard(
                  text: 'Continue with Facebook',
                  imagePath: ImageUrl.facebookLogo,
                  onTap: () {},
                ),
                SizedBox(height: screenHeight * 0.019),
                _socialMediaCard(
                  text: 'Continue with Google',
                  imagePath: ImageUrl.googleLogo,
                  onTap: () {},
                ),
                SizedBox(height: screenHeight * 0.019),
                _socialMediaCard(
                  text: 'Continue  with Apple',
                  icon: Icons.apple,
                  onTap: () {},
                ),
                SizedBox(height: screenHeight * 0.05),
                RichText(
                  text: TextSpan(
                    text: 'Already a member? ',
                    style: GoogleFonts.poppins(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(
                        0xff000000,
                      ).withAlpha((2.56 * 66).toInt()),
                    ),
                    children: [
                      TextSpan(
                        text: 'Login',
                        style: GoogleFonts.poppins(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xff0052FF),
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                             Get.toNamed(Routes.AUTH_LOGIN_SCREEN);
                          },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _selectedLanguageDropdownButon() {
    return Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    'Preferred Language',
                    style: GoogleFonts.poppins(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff263238),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: DropdownButtonFormField<String>(
                    elevation: 0,
                    dropdownColor: Colors.white,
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
                    items: ['English', 'Spanish', 'Arabic'].map((lang) {
                      return DropdownMenuItem(value: lang, child: Text(lang));
                    }).toList(),
                    onChanged: (value) {
                      controller.selectedLanguage.value = value!;
                    },
                  ),
                ),
              ],
            );
  }

  Widget _socialMediaCard({
    required String text,
    VoidCallback? onTap,
    IconData? icon,
    String? imagePath,
    Color? textColor,
    Color? iconColor,
    Color? borderColor,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(
            color: borderColor ?? const Color(0xff000000).withOpacity(0.15),
          ),
          borderRadius: BorderRadius.circular(11.r),
          boxShadow: [
            BoxShadow(
              color: const Color(0xff000000).withOpacity(0.12),
              offset: const Offset(20, 20),
              blurRadius: 50,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// ICON
            if (icon != null)
              Icon(icon, size: 25.sp, color: iconColor ?? Color(0xff000000)),

            /// IMAGE
            if (imagePath != null)
              Image.asset(imagePath, width: 24.w, height: 24.w),

            SizedBox(width: 10.w),

            TextTitleSmall(
              text: text,
              fontWeight: FontWeight.w500,
              color: textColor ?? Colors.black.withOpacity(0.66),
            ),
          ],
        ),
      ),
    );
  }
}
