import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rydr/shared/widgets/spacer/app_spacer.dart';
import 'package:rydr/shared/widgets/text_form_field/app_text_form_field.dart';

import '../../../shared/helpers/responsive.dart';
import '../../../shared/widgets/material_button/app_material_button.dart';
import '../../../shared/widgets/scaffold/app_scaffold.dart';
import '../controller/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    R.init(context);

    return AppScaffold(
      verticalPadding: 40,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(R.space(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome Back",
                    style: GoogleFonts.poppins(
                      fontSize: R.font(30),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: R.height(10)),
                  Text(
                    "Manage your hostel and manage expenses efficiently.",
                    style: GoogleFonts.poppins(
                      fontSize: R.font(14),
                      fontWeight: FontWeight.w400,
                      height: 1.4,
                    ),
                  ),
                ],

              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: R.space(16),vertical: R.space(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // 🔑 FIX
                children: [
                  Text(
                    'PHONE NUMBER*',
                    style: GoogleFonts.mulish(
                      color: const Color(0xFF4E4E4E),
                      fontSize: R.font(12),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: R.height(10)),
                  AppTextFormField(
                    type: FormFieldType.phone,
                  ),
                ],
              ),
            ),
          ),


          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: R.space(16),vertical: R.space(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // 🔑 FIX
                children: [
                  Text(
                    'PASSWORD*',
                    style: GoogleFonts.mulish(
                      color: const Color(0xFF4E4E4E),
                      fontSize: R.font(12),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: R.height(10)),
                  AppTextFormField(
                    type: FormFieldType.password,
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: addSpacer(R.height(40)),
          ),
          SliverToBoxAdapter(
            child: Obx(
                  () => Padding(
                    padding: EdgeInsets.symmetric(horizontal: R.space(16)),
                    child: Center(
                                    child: AppMaterialButton(
                    label: 'Log in',
                    isDisabled: controller.isLoading.value,
                    isLoading: controller.isLoading.value,
                    onPressed: controller.submitLogin,
                   
                                    ),
                                  ),
                  ),
            ),
          )

        ],
      ),
    );
  }
}
