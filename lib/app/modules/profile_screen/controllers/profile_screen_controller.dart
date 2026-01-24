import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';

import '../../term_condition/views/term_condition_view.dart';

class ProfileScreenController extends GetxController {
  void navigateToStoreSettings() {
    Get.snackbar('Store Settings', 'Navigating to Store Settings');
  }

  void navigateToPricingPlans() {
    Get.snackbar('Pricing Plans', 'Navigating to Pricing Plans');
  }

  void navigateToTotalEarnings() {
    Get.snackbar('Total Earnings', 'Navigating to Total Earnings');
  }

  void navigateToTerms() {
    Get.toNamed(Routes.TERM_CONDITION);
  }

  void navigateToPrivacyPolicy() {
    Get.toNamed(Routes.PRIVACY_POLICY_SCREEN);
  }

  void navigateToRefundPolicy() {
    Get.toNamed(Routes.REFUND_POLICY);
  }

  void navigateToFAQs() {
    Get.toNamed(Routes.FAQ_SCREEN);
  }

  void logout() {
    Get.defaultDialog(
      title: 'Logout',
      middleText: 'Are you sure you want to logout?',
      textConfirm: 'Yes',
      textCancel: 'No',
      confirmTextColor: Colors.white,
      onConfirm: () {
        Get.back();
        Get.snackbar('Logged Out', 'You have been logged out successfully');
      },
    );
  }
}
