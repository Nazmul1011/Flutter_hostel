import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:get_storage/get_storage.dart';
import 'package:rydr/modules/home/view/app_drawer.dart';
import 'package:rydr/shared/helpers/responsive.dart';

import '../home/view/bottom_navigation_bar.dart';
import 'main_navigation_controller.dart';


class MainView extends GetView<MainNavigationController> {
  MainView({super.key});

  final box = GetStorage();
  // ProfileController get profileController => Get.find<ProfileController>();


  @override
  Widget build(BuildContext context) {
    R.init(context); // Initialize Responsive helper
    final userName = box.read("profile_name") ?? "Guest User";
    final userPic = box.read("profile_picture") ?? "";
    final userPhone = box.read("profile_phone") ?? "";

    return Obx(() {
      final index = controller.bottomNavIndex.value;

      return AdvancedDrawer(
        controller: controller.drawerController,
        animationDuration: const Duration(milliseconds: 110),
        backdropColor: const Color.fromRGBO(68, 68, 68, 1),
        childDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
        ),

        drawer: AppDrawer(
          name: userName,
          phone: userPhone,
          pic: userPic,
          localPic: "", // profileController.localImagePath.value,
        ),

        child: Scaffold(
          extendBody: true,
          body: IndexedStack(
            index: index,
            children: controller.pages,
          ),

          bottomNavigationBar: BottomNavBar(),
        ),
      );
    });
  }
}


