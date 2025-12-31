import 'package:get/get.dart';

class ProductScreenController extends GetxController {
final selectedIndex = 0.obs;
void changeIndex(int index) {
  selectedIndex.value = index;
}
final List<Map<String, dynamic>> products = [
  {
    "id": 1,
    "title": "Lorem Ipsum Pro",
    "image": "assets/images/cloth.jpg",
    "price": 50.99,
    "rating": 5.0,
    "reviews": 234,
    "status": "in_stock",
  },
  {
    "id": 2,
    "title": "Minimal Cotton Tee",
    "image": "assets/images/cloth.jpg",
    "price": 45.00,
    "rating": 4.8,
    "reviews": 198,
    "status": "in_stock",
  },
  {
    "id": 3,
    "title": "Classic White Sneakers",
    "image": "assets/images/cloth.jpg",
    "price": 79.99,
    "rating": 4.9,
    "reviews": 321,
    "status": "in_stock",
  },
  {
    "id": 4,
    "title": "Urban Black Sneakers",
    "image": "assets/images/cloth.jpg",
    "price": 69.99,
    "rating": 4.7,
    "reviews": 156,
    "status": "out_of_stock",
  },
  {
    "id": 5,
    "title": "Premium Linen Shirt",
    "image": "assets/images/cloth.jpg",
    "price": 59.50,
    "rating": 4.6,
    "reviews": 102,
    "status": "out_of_stock",
  },
  {
    "id": 6,
    "title": "Casual Denim Jacket",
    "image": "assets/images/cloth.jpg",
    "price": 120.00,
    "rating": 4.8,
    "reviews": 87,
    "status": "draft",
  },
  {
    "id": 7,
    "title": "Slim Fit Chinos",
    "image": "assets/images/cloth.jpg",
    "price": 55.25,
    "rating": 4.5,
    "reviews": 64,
    "status": "draft",
  },
  {
    "id": 8,
    "title": "Sporty Running Shoes",
    "image": "assets/images/cloth.jpg",
    "price": 89.99,
    "rating": 4.9,
    "reviews": 412,
    "status": "in_stock",
  },
  {
    "id": 9,
    "title": "Oversized Summer Tee",
    "image": "assets/images/cloth.jpg",
    "price": 39.99,
    "rating": 4.4,
    "reviews": 58,
    "status": "draft",
  },
  {
    "id": 10,
    "title": "Leather Office Shoes",
    "image": "assets/images/cloth.jpg",
    "price": 99.99,
    "rating": 4.8,
    "reviews": 211,
    "status": "out_of_stock",
  },
];

}
