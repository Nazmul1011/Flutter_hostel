import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/themes/app_colors.dart';
import '../../../shared/helpers/responsive.dart';
import '../../../shared/widgets/material_button/app_material_button.dart';
import '../../../shared/widgets/scaffold/app_scaffold.dart';
import '../../../shared/widgets/spacer/app_spacer.dart';
import '../controller/intro_controller.dart';


class IntroView extends GetView<IntroController> {
  const IntroView({super.key});

  @override
  Widget build(BuildContext context) {
    R.init(context);

    return Obx(() => Scaffold(
      backgroundColor: controller.backgroundColors[controller.currentIndex.value],
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                itemCount: controller.introImages.length,
                onPageChanged: controller.onPageChanged,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      SizedBox(height: R.height(40)),
                      // IMAGE
                      Expanded(
                        flex: 3,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: R.space(20)),
                          child: Image.asset(
                            controller.introImages[index],
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      SizedBox(height: R.height(40)),

                      // TEXT CONTENT
                      Expanded(
                        flex: 2,
                        child: Column(
                          children: [
                            buildCarouselTitle(_getTitleForIndex(index)),
                            SizedBox(height: R.height(16)),
                            buildCarouselSubTitle(_getSubtitleForIndex(index)),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // FIXED DOTS
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                controller.introImages.length,
                (i) => _dot(i == controller.currentIndex.value),
              ),
            )),

            SizedBox(height: R.height(40)),

            // BOTTOM BAR
            Padding(
              padding: EdgeInsets.fromLTRB(R.space(24), 0, R.space(24), R.space(24)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // SKIP BUTTON
                  TextButton(
                    onPressed: controller.skip,
                    child: Text(
                      'SKIP',
                      style: GoogleFonts.poppins(
                        fontSize: R.font(14),
                        fontWeight: FontWeight.w600,
                        color: Colors.black54,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),

                  // NEXT / START BUTTON
                  Obx(() => SizedBox(
                    width: R.width(120),
                    child: AppMaterialButton(
                      isLoading: controller.isLoading.value,
                      label: controller.isLastPage ? 'START' : 'NEXT',
                      height: R.height(48),
                      borderRadius: R.radius(24),
                      backgroundColor: Colors.black,
                      textColor: Colors.white,
                      onPressed: controller.nextPage,
                    ),
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    ));
  }

  // TITLE
  Widget buildCarouselTitle(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: R.space(30)),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: GoogleFonts.poppins(
          fontSize: R.font(24),
          fontWeight: FontWeight.w700,
          color: Colors.black87,
          height: 1.2,
        ),
      ),
    );
  }

  // SUBTITLE
  Widget buildCarouselSubTitle(String subTitle) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: R.space(40)),
      child: Text(
        subTitle,
        textAlign: TextAlign.center,
        style: GoogleFonts.poppins(
          fontSize: R.font(14),
          fontWeight: FontWeight.w400,
          color: Colors.black54,
          height: 1.5,
        ),
      ),
    );
  }

  // DOTS
  Widget _dot(bool active) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: EdgeInsets.symmetric(horizontal: R.space(4)),
      width: active ? R.width(24) : R.width(8),
      height: R.height(8),
      decoration: BoxDecoration(
        color: active ? Colors.black : Colors.black26,
        borderRadius: BorderRadius.circular(R.radius(4)),
      ),
    );
  }

  // TITLE TEXT
  String _getTitleForIndex(int index) {
    switch (index) {
      case 0:
        return 'Track your work and get the result';
      case 1:
        return 'Stay organized with team';
      case 2:
        return 'Get notified when work happens';
      default:
        return '';
    }
  }

  // SUBTITLE TEXT
  String _getSubtitleForIndex(int index) {
    switch (index) {
      case 0:
        return 'Remember to keep track of your professional accomplishments.';
      case 1:
        return 'But understanding the contributions our colleagues make to our teams and companies';
      case 2:
        return 'Take control of notifications, collaborate live or on your own time';
      default:
        return '';
    }
  }
}
