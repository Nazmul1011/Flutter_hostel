import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:remixicon/remixicon.dart';

import '../../../shared/helpers/responsive.dart';
import '../../main/main_navigation_controller.dart';


class BottomNavBar extends GetView<MainNavigationController> {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        height: R.height(90) + MediaQuery.of(context).padding.bottom,
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(R.space(26)),
            topRight: Radius.circular(R.space(26)),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: R.space(25),
              offset: Offset(0, -R.space(6)),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _item(RemixIcons.home_4_fill, "Home", 0),
            _item(RemixIcons.file_list_3_line, "Expenses", 1),
            _item(RemixIcons.group_line, "Residents", 2),
            _item(RemixIcons.settings_3_line, "Settings", 3),
          ],
        ),
      );
    });
  }

  Widget _item(IconData icon, String label, int index) {
    bool isSelected = controller.bottomNavIndex.value == index;

    return InkWell(
      onTap: () => controller.switchTab(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: R.font(26),
            color: isSelected ? Color(0xFF49ad8c) : Colors.grey,
          ),

          SizedBox(height: R.space(4)),

          Text(
            label,
            style: GoogleFonts.mulish(
              fontSize: R.font(12),
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ?Color(0xFF49ad8c) : Colors.grey,
            ),
          ),

          SizedBox(height: R.space(6)),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: isSelected ? R.height(5) : 0,
            width: isSelected ? R.width(40) : 0,
            decoration: BoxDecoration(
              color: Color(0xFF49ad8c),
              borderRadius: BorderRadius.circular(R.space(30)),
            ),
          ),
        ],
      ),
    );
  }
}
