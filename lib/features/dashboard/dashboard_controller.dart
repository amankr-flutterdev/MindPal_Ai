import 'package:get/get.dart';

class DashboardController extends GetxController {
  final selectedTab = 0.obs;
  final showDemoNotice = true.obs;

  void selectTab(int index) {
    selectedTab.value = index;
    if (index == 1) Get.toNamed('/weekly-statistics');
    if (index == 2) Get.toNamed('/scroll-battle');
    if (index == 3) Get.toNamed('/user-profile');
    selectedTab.value = 0;
  }

  void dismissDemoNotice() => showDemoNotice.value = false;
}
