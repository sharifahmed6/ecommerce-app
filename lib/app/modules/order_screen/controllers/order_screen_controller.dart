import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../widget/order_details_bottom_sheet.dart';

class OrderScreenController extends GetxController {
  final selectedIndex = 0.obs;
  RxInt expandedIndex = (-1).obs;
  void changeIndex(int index) {
    selectedIndex.value = index;
  }
  void toggleExpand(int index) {
    if (expandedIndex.value == index) {
      expandedIndex.value = -1;
    } else {
      expandedIndex.value = index;
    }
  }
  final List<Map<String, dynamic>> orders = [
    {
      "id": "ORD-2024-001",
      "status": "Pending",
      "price": 299.99,
      "items": 3,
      "orderDate": "Dec 30, 2024, 10:30 AM",
      "customer": {
        "name": "Md Shakil",
        "email": "mdshakil@gmail.com",
        "phone": "+8801867669590",
        "address": "123 Main St, Cairo, Egypt",
      },
    },
    {
      "id": "ORD-2024-002",
      "status": "Processing",
      "price": 210.00,
      "items": 5,
      "orderDate": "Dec 29, 2024, 06:30 PM",
      "customer": {
        "name": "Rahim Uddin",
        "email": "rahim@gmail.com",
        "phone": "+8801711111111",
        "address": "Dhaka, Bangladesh",
      },
    },
    {
      "id": "ORD-2024-003",
      "status": "Shipped",
      "price": 89.99,
      "items": 2,
      "orderDate": "Dec 28, 2024, 01:15 PM",
      "customer": {
        "name": "Karim Ali",
        "email": "karim@gmail.com",
        "phone": "+8801999999999",
        "address": "Alexandria, Egypt",
      },
    },
    {
      "id": "ORD-2024-004",
      "status": "Delivered",
      "price": 450.00,
      "items": 6,
      "orderDate": "Dec 27, 2024, 04:45 PM",
      "customer": {
        "name": "Sarah Khan",
        "email": "sarah@gmail.com",
        "phone": "+201234567890",
        "address": "Giza, Egypt",
      },
    },
    {
      "id": "ORD-2024-005",
      "status": "Cancelled",
      "price": 120.00,
      "items": 1,
      "orderDate": "Dec 26, 2024, 09:10 AM",
      "customer": {
        "name": "Tanvir Hasan",
        "email": "tanvir@gmail.com",
        "phone": "+8801555555555",
        "address": "Chittagong, Bangladesh",
      },
    },
    {
      "id": "ORD-2024-006",
      "status": "Pending",
      "price": 75.50,
      "items": 2,
      "orderDate": "Dec 25, 2024, 11:00 AM",
      "customer": {
        "name": "Nusrat Jahan",
        "email": "nusrat@gmail.com",
        "phone": "+8801888888888",
        "address": "Sylhet, Bangladesh",
      },
    },
    {
      "id": "ORD-2024-007",
      "status": "Processing",
      "price": 560.00,
      "items": 8,
      "orderDate": "Dec 24, 2024, 02:20 PM",
      "customer": {
        "name": "Omar Faruk",
        "email": "omar@gmail.com",
        "phone": "+971501234567",
        "address": "Dubai, UAE",
      },
    },
    {
      "id": "ORD-2024-008",
      "status": "Shipped",
      "price": 199.99,
      "items": 3,
      "orderDate": "Dec 23, 2024, 07:40 PM",
      "customer": {
        "name": "Ayesha Rahman",
        "email": "ayesha@gmail.com",
        "phone": "+8801777777777",
        "address": "Rajshahi, Bangladesh",
      },
    },
    {
      "id": "ORD-2024-009",
      "status": "Delivered",
      "price": 340.00,
      "items": 4,
      "orderDate": "Dec 22, 2024, 05:50 PM",
      "customer": {
        "name": "Hassan Ali",
        "email": "hassan@gmail.com",
        "phone": "+201098765432",
        "address": "Nasr City, Cairo",
      },
    },
    {
      "id": "ORD-2024-010",
      "status": "Cancelled",
      "price": 95.00,
      "items": 2,
      "orderDate": "Dec 21, 2024, 08:15 AM",
      "customer": {
        "name": "Imran Hossain",
        "email": "imran@gmail.com",
        "phone": "+8801666666666",
        "address": "Barisal, Bangladesh",
      },
    },
  ];
  List get pendingOrders => orders.where((e) => e['status'] == 'Pending').toList();
  List get processingOrders => orders.where((e) => e['status'] == 'Processing').toList();
  List get shipOrders => orders.where((e) => e['status'] == 'Shipped').toList();
  List get deliveredOrders => orders.where((e) => e['status'] == 'Delivered').toList();
  List get cancelledOrders => orders.where((e) => e['status'] == 'Cancelled').toList();
  Color statusColor(String status) {
    switch (status) {
      case 'Pending':
        return Color(0xffFEF9C2);
      case 'Processing':
        return Color(0xffDBEAFE);
      case 'Shipped':
        return Color(0xffF3E8FF);
      case 'Delivered':
        return Color(0xffDCFCE7);
      case 'Cancelled':
        return Color(0xffFFE2E2);
      default:
        return Color(0xffFFE2E2);
    }
  }
  Color textColor(String status) {
    switch (status) {
      case 'Pending':
        return Color(0xff894B00);
      case 'Processing':
        return Color(0xff193CB8);
      case 'Shipped':
        return Color(0xff6E11B0);
      case 'Delivered':
        return Color(0xff016630);
      case 'Cancelled':
        return Color(0xff9F0712);
      default:
        return Color(0xffFFE2E2);
    }
  }
  Widget statusIcon(String status) {
    switch (status) {
      case 'Pending':
        return SvgPicture.asset('assets/images/watch_icon.svg');
      case 'Processing':
        return SvgPicture.asset('assets/images/processing.svg');
      case 'Shipped':
        return SvgPicture.asset('assets/images/shiped.svg');
      case 'Delivered':
        return SvgPicture.asset('assets/images/deliveryed.svg');
      case 'Cancelled':
        return SvgPicture.asset('assets/images/cancelled.svg');
      default:
        return SvgPicture.asset('assets/images/conversion_rate.png');
    }
  }
  void openOrderDetails(Map<String, dynamic> order) {
    Get.bottomSheet(
      OrderDetailsBottomSheet(order: order),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }
  final List<Map<String, dynamic>> reviewsList = [
    {
      "name": "William Jones",
      "image": "assets/images/62b2de863e5c02d1c4d27a7ec3537a08183734bc.jpg",
      "rating": 4.7,
      "time": "12 mins ago",
      "comment":
      "Lorem ipsum dolor sit amet consectetur. Ac adipiscing at sit aliquam.",
      "images": [
        "assets/images/62b2de863e5c02d1c4d27a7ec3537a08183734bc.jpg",
        "https://picsum.photos/200/150?random=2",
      ],
    },
    {
      "name": "Helie Hales",
      "image": "assets/images/conversion_rate.png",
      "rating": 4.8,
      "time": "1 day ago",
      "comment":
      "Lorem ipsum dolor sit amet consectetur. Ac adipiscing at sit aliquam.",
      "images": [],
    },
    {
      "name": "Bell James",
      "image": "assets/images/62b2de863e5c02d1c4d27a7ec3537a08183734bc.jpg",
      "rating": 4.9,
      "time": "1 week ago",
      "comment":
      "Lorem ipsum dolor sit amet consectetur. Ac adipiscing at sit aliquam.",
      "images": [],
    },
    {
      "name": "Sophia Turner",
      "image": "assets/images/62b2de863e5c02d1c4d27a7ec3537a08183734bc.jpg",
      "rating": 4.6,
      "time": "2 days ago",
      "comment":
      "Very good product quality and fast delivery.",
      "images": [
        "https://picsum.photos/200/150?random=3",
      ],
    },
    {
      "name": "Liam Brown",
      "image": "assets/images/62b2de863e5c02d1c4d27a7ec3537a08183734bc.jpg",
      "rating": 4.5,
      "time": "3 days ago",
      "comment":
      "Satisfied with the service. Recommended!",
      "images": [],
    },
    {
      "name": "Emma Watson",
      "image": "assets/images/62b2de863e5c02d1c4d27a7ec3537a08183734bc.jpg",
      "rating": 4.9,
      "time": "5 days ago",
      "comment":
      "Amazing experience. Will buy again.",
      "images": [
        "assets/images/62b2de863e5c02d1c4d27a7ec3537a08183734bc.jpg",
        "assets/images/62b2de863e5c02d1c4d27a7ec3537a08183734bc.jpg",
      ],
    },
    {
      "name": "Noah Smith",
      "image": "assets/images/62b2de863e5c02d1c4d27a7ec3537a08183734bc.jpg",
      "rating": 4.4,
      "time": "1 week ago",
      "comment":
      "Good but delivery was a bit late.",
      "images": [],
    },
    {
      "name": "Olivia Green",
      "image": "assets/images/62b2de863e5c02d1c4d27a7ec3537a08183734bc.jpg",
      "rating": 4.8,
      "time": "2 weeks ago",
      "comment":
      "Loved the packaging and quality.",
      "images": [],
    },
    {
      "name": "James Miller",
      "image": "assets/images/62b2de863e5c02d1c4d27a7ec3537a08183734bc.jpg",
      "rating": 4.3,
      "time": "3 weeks ago",
      "comment":
      "Decent product for the price.",
      "images": [],
    },
    {
      "name": "Ava Johnson",
      "image": "assets/images/62b2de863e5c02d1c4d27a7ec3537a08183734bc.jpg",
      "rating": 5.0,
      "time": "1 month ago",
      "comment":
      "Excellent! Highly recommended.",
      "images": [
        "assets/images/62b2de863e5c02d1c4d27a7ec3537a08183734bc.jpg",
      ],
    },
  ];

}
