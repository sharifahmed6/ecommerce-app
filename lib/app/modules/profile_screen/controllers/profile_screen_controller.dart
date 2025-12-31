import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
    Get.snackbar('Terms & Conditions', 'Navigating to Terms & Conditions');
  }

  void navigateToPrivacyPolicy() {
    Get.snackbar('Privacy Policy', 'Navigating to Privacy Policy');
  }

  void navigateToRefundPolicy() {
    Get.snackbar('Refund Policy', 'Navigating to Refund Policy');
  }

  void navigateToFAQs() {
    Get.snackbar('FAQs', 'Navigating to FAQs');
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
