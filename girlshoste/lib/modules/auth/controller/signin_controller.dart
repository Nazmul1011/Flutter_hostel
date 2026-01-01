import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../core/controllers/base_controller.dart';
import '../../../core/routes/app_routes.dart';
import '../../../shared/mixins/text_controller_mixin.dart';

class SingInController extends GetxController with BaseController {
  // final AuthService authService = AuthService();
  final GetStorage _storage = GetStorage();
  static const String _savedPhoneKey = 'saved_phone';

  final selectedCountryCode = "+44".obs;
  final phoneController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    // No auto-fill logic
  }

  void clearFields() {
    phoneController.clear();
    selectedCountryCode.value = "+44";
  }

  Future<void> submitLogin() async {
    // -----------------------------
    // DUMMY SIGN-IN ANIMATION LOGIC
    // -----------------------------
    setLoading(true); // BaseController: should update isLoading
    await Future.delayed(const Duration(milliseconds: 900)); // fake network delay
    setLoading(false);
    await Future.delayed(const Duration(milliseconds: 300)); // Allow button to expand back

    // Navigate to Home after dummy loading
    // Navigate to MainView (which contains BottomNav and Drawer)
    Get.offNamed(AppRoutes.login);

    // Real code

    // final phone = phoneController.text.trim();
    // if (phone.isEmpty) {
    //   showError("Please enter your phone number");
    //   return;
    // }
    // final fullNumber = "${selectedCountryCode.value}$phone";

    // final request = LoginRequestModel(
    //   phoneOrEmail: fullNumber,
    //   service: "united-chauffeur",
    // );

    // setLoading(true);
    // final result = await authService.login(payload: request);
    // setLoading(false);
    //
    // if (!result.success || result.data == null) {
    //   showError(result.message);
    //   return;
    // }

    // Do not save phone number persistently

    // Get.offNamed(
    //   AppRoutes.otpVerify,
    //   arguments: {
    //     "user_id": result.data!.userId,
    //     "phone": fullNumber,
    //   },
    // );
  }
}
