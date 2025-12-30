import 'package:get/get.dart';

class NotificationScreenController extends GetxController {
  final List<Map<String, dynamic>> notificationData = [
    {
      "section": "Today",
      "items": [
        {
          "title": "New order from John Doe.",
          "time": "5 mins ago",
          "isRead": false,
        },
        {
          "title": "New order from James Smith.",
          "time": "18 mins ago",
          "isRead": false,
        },
        {
          "title": "New order from Miekie Bella.",
          "time": "19 mins ago",
          "isRead": true,
        },
      ],
    },
    {
      "section": "Yesterday",
      "items": [
        {
          "title": "New order from John Gigg.",
          "time": "1 day ago",
          "isRead": false,
        },
      ],
    },
  ];
  RxList<Map<String, dynamic>> notifications =
      <Map<String, dynamic>>[].obs;
  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
    notifications.assignAll(notificationData);
  }

}
