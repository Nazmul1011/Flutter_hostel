import 'package:get/get.dart';
import 'package:rydr/modules/auth/controller/login_controller.dart';
import 'package:rydr/modules/auth/controller/signin_controller.dart';
import 'package:rydr/modules/home/controller/home_controller.dart';
import 'package:rydr/modules/main/main_navigation_controller.dart';
import 'package:rydr/modules/Expenses/controller/expense_controller.dart';

import '../../modules/intro/controller/intro_controller.dart';
import '../../modules/main/main_navigation_controller.dart';

class GlobalBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => IntroController(), fenix: true);
    Get.lazyPut(()=> LoginController(), fenix: true);
    Get.lazyPut(() => SingInController(), fenix: true);
    Get.lazyPut(() => MainNavigationController(), fenix: true);
    Get.lazyPut(() => HomeController(), fenix: true);
    Get.lazyPut(() => ExpenseController(), fenix: true);
    // Add global controllers here
  }
}
