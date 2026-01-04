import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';

import '../controllers/profile_screen_controller.dart';

class ProfileScreenView extends GetView<ProfileScreenController> {
  const ProfileScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextTitleSmall(text: "Profile",color: Color(0xff2D2D2D),fontSize: 18,fontWeight: FontWeight.w600,),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.all(16.0.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section with white background
                Container(
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          // Avatar with gradient or border
                          Container(
                            width: 80.w,
                            height: 80.h,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Color(0xFFD1D6DB),
                                width: 1.w,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'T☆ME',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF424242),
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 16),
                          // Store Info
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextTitleSmall(text: 'My Store Name',fontWeight: FontWeight.w600,fontSize: 20,),
                                SizedBox(height: 4.h),
                                TextTitleSmall(text: 'merchant@email.com',color: Color(0xff636F85),),
                                SizedBox(height: 8.h),
                                Container(
                                  padding: EdgeInsets.all(12.w),
                                  decoration: BoxDecoration(
                                    color: Color(0xFF0052FF).withAlpha(0xff0052FF).withAlpha((2.56 * 10).toInt()),
                                    borderRadius: BorderRadius.circular(100.r),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      TextTitleSmall(text: 'PRO MERCHANT',color: Color(0xff0052FF),fontSize: 10,fontWeight: FontWeight.w600,),
                                      SizedBox(width: 4),
                                      Icon(
                                        Icons.chevron_right,
                                        size: 16,
                                        color: Color(0xFF2196F3),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 8),

                // GENERAL Section
                _buildSectionHeader('GENERAL'),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6.r),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF000000).withAlpha((2.56 * 10).toInt()),
                        offset: Offset(0, 0),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: _buildMenuItem(
                    icon: Icons.store_outlined,
                    title: 'Store Settings',
                    subtitle: 'Read-only access',
                    iconBg: Color(0xFFE3F2FD),
                    iconColor: Color(0xFF2196F3),
                    onTap: (){
                      Get.toNamed(Routes.STORE_SETTING_SCREEN);
                    },
                  ),
                ),

                SizedBox(height: 8),

                // Subscriptions Section
                _buildSectionHeader('Subscriptions'),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6.r),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF000000).withAlpha((2.56 * 10).toInt()),
                        offset: Offset(0, 0),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: _buildMenuItem(
                    icon: Icons.credit_card_outlined,
                    title: 'Pricing Plans Management',
                    subtitle: 'Plans & Billing',
                    iconBg: Color(0xFFE3F2FD),
                    iconColor: Color(0xFF2196F3),
                    onTap: controller.navigateToPricingPlans,
                  ),
                ),

                SizedBox(height: 8),

                // Payments Section
                _buildSectionHeader('Payments'),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6.r),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF000000).withAlpha((2.56 * 10).toInt()),
                        offset: Offset(0, 0),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: _buildMenuItem(
                    icon: Icons.account_balance_wallet_outlined,
                    title: 'Total Earnings',
                    iconBg: Color(0xFFE3F2FD),
                    iconColor: Color(0xFF2196F3),
                    onTap: controller.navigateToTotalEarnings,
                  ),
                ),

                SizedBox(height: 8),

                // Store Policies Section
                _buildSectionHeader('Store Policies'),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6.r),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF000000).withAlpha((2.56 * 10).toInt()),
                        offset: Offset(0, 0),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildMenuItem(
                        icon: Icons.description_outlined,
                        title: 'Terms & Conditions',
                        iconBg: Color(0xFF2196F3),
                        iconColor: Colors.white,
                        onTap: controller.navigateToTerms,
                        showDivider: true,
                      ),
                      _buildMenuItem(
                        icon: Icons.privacy_tip_outlined,
                        title: 'Privacy Policy',
                        iconBg: Color(0xFF2196F3),
                        iconColor: Colors.white,
                        onTap: controller.navigateToPrivacyPolicy,
                        showDivider: true,
                      ),
                      _buildMenuItem(
                        icon: Icons.refresh,
                        title: 'Refund Policy',
                        iconBg: Color(0xFF2196F3),
                        iconColor: Colors.white,
                        onTap: controller.navigateToRefundPolicy,
                        showDivider: true,
                      ),
                      _buildMenuItem(
                        icon: Icons.help_outline,
                        title: 'FAQs',
                        iconBg: Color(0xFF2196F3),
                        iconColor: Colors.white,
                        onTap: controller.navigateToFAQs,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 8),

                // Account Section
                _buildSectionHeader('ACCOUNT'),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6.r),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF000000).withAlpha((2.56 * 10).toInt()),
                        offset: Offset(0, 0),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: _buildMenuItem(
                    icon: Icons.logout,
                    title: 'Logout',
                    iconBg: Color(0xFFFFEBEE),
                    iconColor: Color(0xFFE53935),
                    onTap: controller.logout,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      padding: EdgeInsets.fromLTRB(0, 20, 24, 8),
      child: TextTitleSmall(text: title,color: Color(0xff636F85),fontSize: 12,fontWeight: FontWeight.w500,),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    String? subtitle,
    required Color iconBg,
    required Color iconColor,
    required VoidCallback onTap,
    bool showDivider = false,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Row(
              children: [
                // Icon Container
                Container(
                  width: 44.w,
                  height: 44.h,
                  decoration: BoxDecoration(
                    color: iconBg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 22,
                    color: iconColor,
                  ),
                ),
                SizedBox(width: 16),
                // Title and Subtitle
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextTitleSmall(text: title,fontWeight: FontWeight.w600,fontSize: 16,),
                      if (subtitle != null) ...[
                        SizedBox(height: 2),
                        TextTitleSmall(text: subtitle,color: Color(0xff636F85),fontSize: 12,),
                      ],
                    ],
                  ),
                ),
                // Arrow Icon
                Icon(
                  Icons.chevron_right,
                  size: 22.sp,
                  color: Color(0xFF64748B),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
