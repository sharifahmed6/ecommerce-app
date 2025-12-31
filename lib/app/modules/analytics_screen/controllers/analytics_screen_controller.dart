import 'package:get/get.dart';

class AnalyticsScreenController extends GetxController {
  final totalRevenue = 4280.0.obs;
  final revenueChange = 25.0.obs;
  final totalOrders = 86.obs;
  final ordersChange = 25.0.obs;
  final salesOverview = 12450.0.obs;
  final avgDailySales = 1778.0.obs;
  final newBuyers = 56.obs;
  final yesterdayOrders = 23.obs;

  final salesData = <double>[
    35, 48, 52, 28, 45, 38, 62,
  ].obs;

  // Dropdown related
  final selectedDays = 'Last 7 Days'.obs;
  final dayOptions = ['Last 7 Days'];

  void changeDays(String value) {
    selectedDays.value = value;
    loadDataForDays(value);
  }

  void loadDataForDays(String days) {
    // Example: Different data for different periods
    if (days == 'Last 7 Days') {
      salesData.value = [35, 48, 52, 28, 45, 38, 62];
      totalRevenue.value = 4280.0;
      totalOrders.value = 86;
    } else if (days == 'Last 14 Days') {
      salesData.value = [40, 45, 50, 35, 48, 42, 60, 55, 52, 50, 48, 54, 60, 58];
      totalRevenue.value = 8560.0;
      totalOrders.value = 172;
    } else if (days == 'Last 30 Days') {
      salesData.value = [45, 50, 55, 40, 52, 48, 65, 60, 58, 55, 52, 58, 65, 62,40, 45, 50, 35, 48, 42, 60, 55, 52, 50, 48, 54, 60, 58,20,5];
      totalRevenue.value = 18400.0;
      totalOrders.value = 368;
    }
  }
}
