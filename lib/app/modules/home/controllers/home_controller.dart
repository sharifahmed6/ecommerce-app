import 'package:get/get.dart';

class HomeController extends GetxController {
  var selectedHour = "24 Hr".obs;

  final hours = ["8 Hr", "16 Hr", "24 Hr"];
  /// product list
  var currentIndex = 0.obs;

  void onPageChanged(int index) {
    currentIndex.value = index;
  }
  final products = <Map<String, dynamic>>[
    {
      "name": "iPhone 14 Pro",
      "price": 999.99,
      "image":
      "assets/images/watch.png",
      "sold": "10",
    },
    {
      "name": "Samsung Galaxy S23",
      "price": 899.99,
      "image":
      "assets/images/watch.png",
      "sold": "1",
    },
    {
      "name": "MacBook Pro",
      "price": 1999.99,
      "image":
      "assets/images/watch.png",
      "sold": "5",
    },
    {
      "name": "Dell XPS 13",
      "price": 1499.99,
      "image":
      "assets/images/watch.png",
      "sold": "8",
    },
    {
      "name": "Men Jacket",
      "price": 120.00,
      "image":
      "assets/images/watch.png",
      "sold": "6",
    },
    {
      "name": "Women Dress",
      "price": 95.50,
      "image":
      "assets/images/watch.png",
      "sold": "33",
    },
    {
      "name": "Smart Watch",
      "price": 260.99,
      "image":
      "assets/images/watch.png",
      "sold": "18",
    },
    {
      "name": "Apple Watch",
      "price": 399.99,
      "image":
      "assets/images/watch.png",
      "sold": "70",
    },
    {
      "name": "HP Laptop",
      "price": 1299.99,
      "image":
      "assets/images/watch.png",
      "sold": "48",
    },
    {
      "name": "Casual T-Shirt",
      "price": 45.00,
      "image":
      "assets/images/watch.png",
      "sold": "152",
    },
  ].obs;
}
