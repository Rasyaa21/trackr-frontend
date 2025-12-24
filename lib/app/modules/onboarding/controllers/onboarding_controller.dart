import 'package:get/get.dart';

class OnboardingController extends GetxController {
  final currentIndex = 0.obs;
  void onPageChanged(int index) {
    currentIndex.value = index;
  }

  bool get isLastPage => currentIndex.value == 2;

  void goToAuth() {
    Get.toNamed("/auth");
  }
}
