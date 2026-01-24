import 'package:get/get.dart';

class FaqScreenController extends GetxController {
  final expandedIndex = (-1).obs;

  void toggle(int index) {
    expandedIndex.value =
    expandedIndex.value == index ? -1 : index;
  }
}
