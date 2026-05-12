import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mad_project/features/authentication/screens/login/login.dart';


class OnBoardingController extends GetxController {
  static OnBoardingController get instance => Get.find();

   ///Variable
  final pageController = PageController();
  Rx<int> currentPageIndex = 0.obs;

   /// Update Current Index When Page is Scroll
   void updatePageIndicator(index) => currentPageIndex.value = index;


  ///Jump to the specific Dot selected page
   void dotNavigationClick(index) {
     currentPageIndex.value = index;
     pageController.jumpTo(index);

   }


  ///Update Current Index & jump to the next Page.
   void nextPage() {
     if(
     currentPageIndex.value == 2){
       Get.offAll(const LoginScreen());

     } else
     {
       int page = currentPageIndex.value +1;
       pageController.jumpToPage(page);
     }
   }

  ///Update Current Index & Jump to the last Page.
   void skipPage() {
     currentPageIndex.value = 2;
     pageController.jumpToPage(2);

   }
 }

