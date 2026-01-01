import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../core/routes/app_routes.dart';

class IntroController extends GetxController {
  final CarouselSliderController carouselController = CarouselSliderController();
  final PageController pageController = PageController();
  RxInt currentIndex = 0.obs;
  bool get isLastPage => currentIndex.value == introImages.length - 1;

  final RxList<String> introImages = <String>[
    'assets/images/intro-image-1.3.png',
    'assets/images/intro-image-1.2.png',
    'assets/images/intro-image-1.1.png',
  ].obs;

  final List<Color> backgroundColors = [
    const Color(0xFFE5E1D5), // Beige
    const Color(0xFFFDE8E1), // Soft Pink
    const Color(0xFFE1F5E9), // Soft Green
  ];

  final RxBool isLoading = false.obs;

  void onPageChanged(int index) {
    currentIndex.value = index;
  }

  void nextPage() {
    if (isLastPage) {
      testAnimationOnPressed();
    } else {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void skip() {
    pageController.animateToPage(
      introImages.length - 1,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  Future<void> testAnimationOnPressed() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 900));
    isLoading.value = false;
    await Future.delayed(const Duration(milliseconds: 300));
    GetStorage().write('has_seen_intro', true);
    Get.offAllNamed(AppRoutes.singIn);
  }
}