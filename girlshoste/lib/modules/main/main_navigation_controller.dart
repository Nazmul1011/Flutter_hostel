import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:get/get.dart';
import 'package:rydr/core/controllers/base_controller.dart';
import 'package:rydr/modules/Expenses/view/expense_view.dart';
import 'package:rydr/modules/Residents/view/residents_view.dart';
import 'package:rydr/modules/home/view/home_view.dart';
import 'package:rydr/modules/payments/view/payments_view.dart';

import '../settings/view/settings_view.dart';


class MainNavigationController extends GetxController with BaseController {
  final bottomNavIndex = 0.obs;
  final drawerController = AdvancedDrawerController();

  @override
  void onInit() {
    super.onInit();
    // Controllers are already initialized in GlobalBindings
    // Get.put(SavedPlacesController());
    // Get.put(ServicesController());
    // Get.put(ProfileController());
    // Get.put(ActivityController());
  }

  final pages = [
    HomeView(),
    ExpenseView(),
    ResidentsView(),
    SettingsView (),
  ];

  void switchTab(int index) {
    bottomNavIndex.value = index;
  }

  void openDrawer() {
    drawerController.showDrawer();
  }
}





