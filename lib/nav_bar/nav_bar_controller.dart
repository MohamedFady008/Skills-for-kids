import 'package:get/get.dart';

class NavigationController extends GetxController {
  var selectedIndex = 0.obs;

  void navigate(int index) {
    selectedIndex.value = index;
  }
}
