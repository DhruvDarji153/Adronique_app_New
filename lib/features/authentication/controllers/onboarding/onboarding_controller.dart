import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:my_app/features/authentication/screens/login/login.dart';

class OnBoardingController extends GetxController{
  static OnBoardingController get intance => Get.find();


  final storage = GetStorage();
  /// Variables
  final pageController = PageController();
  RxInt currentIndex = 0.obs;

/// Update Current index when page scroll
void updatePageIndicator(index) {
  currentIndex.value = index;
}

/// Jump to specific dot selected page scroll
void dotNavigationClick(index){
  currentIndex.value = index;
  pageController.jumpToPage(index);
}

/// Update Current index and jump to the next page
void nextPage(){
  if(currentIndex == 2){
    storage.write('isFirstTime', false);
    Get.offAll(()=> LoginScreen());
    return;
  }
  currentIndex.value = currentIndex.value + 1;
  pageController.jumpToPage(currentIndex.value);
}

/// Update current index and jump to the last page
void skipPage() {
 currentIndex.value = 2;
 pageController.jumpToPage(currentIndex.value);
}
}