import 'package:get/get.dart';

class HomeController extends GetxController {
  var selectedHour = "24 Hr".obs;

  final hours = ["8 Hr", "16 Hr", "24 Hr"];
  /// product list
  var currentIndex = 0.obs;

  void onPageChanged(int index) {
    currentIndex.value = index;
  }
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
  final products = <Map<String, dynamic>>[
    {
      "name": "iPhone 14 Pro",
      "price": 999.99,
      "image":
      "assets/images/cloth.jpg",
      "sold": "10",
    },
    {
      "name": "Samsung Galaxy S23",
      "price": 899.99,
      "image":
      "assets/images/cloth.jpg",
      "sold": "1",
    },
    {
      "name": "MacBook Pro",
      "price": 1999.99,
      "image":
      "assets/images/cloth.jpg",
      "sold": "5",
    },
    {
      "name": "Dell XPS 13",
      "price": 1499.99,
      "image":
      "assets/images/cloth.jpg",
      "sold": "8",
    },
    {
      "name": "Men Jacket",
      "price": 120.00,
      "image":
      "assets/images/cloth.jpg",
      "sold": "6",
    },
    {
      "name": "Women Dress",
      "price": 95.50,
      "image":
      "assets/images/cloth.jpg",
      "sold": "33",
    },
    {
      "name": "Smart Watch",
      "price": 260.99,
      "image":
      "assets/images/cloth.jpg",
      "sold": "18",
    },
    {
      "name": "Apple Watch",
      "price": 399.99,
      "image":
      "assets/images/cloth.jpg",
      "sold": "70",
    },
    {
      "name": "HP Laptop",
      "price": 1299.99,
      "image":
      "assets/images/cloth.jpg",
      "sold": "48",
    },
    {
      "name": "Casual T-Shirt",
      "price": 45.00,
      "image":
      "assets/images/cloth.jpg",
      "sold": "152",
    },
  ].obs;
}
