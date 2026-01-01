import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:remixicon/remixicon.dart';
import 'package:rydr/modules/main/main_navigation_controller.dart';
import 'package:rydr/shared/helpers/responsive.dart';

class AppDrawer extends GetView<MainNavigationController> {
  final String name;
  final String phone;
  final String pic;
  final String localPic;

  const AppDrawer({
    super.key,
    this.name = "Guest User",
    this.phone = "",
    this.pic = "",
    this.localPic = "",
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        child: ListTileTheme(
          textColor: Colors.white,
          iconColor: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                width: 128.0,
                height: 128.0,
                margin: const EdgeInsets.only(
                  top: 24.0,
                  bottom: 64.0,
                ),
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(
                  color: Colors.black26,
                  shape: BoxShape.circle,
                ),
                child: Image.asset(
                  'assets/images/launcher_logo_1.png', // Fallback image
                  fit: BoxFit.cover,
                ),
              ),
              ListTile(
                onTap: () {
                  controller.switchTab(0);
                  controller.drawerController.hideDrawer();
                },
                leading: const Icon(RemixIcons.money_dollar_circle_line),
                title: Text(
                  'Payments',
                  style: GoogleFonts.mulish(),
                ),
              ),
              ListTile(
                onTap: () {
                  controller.switchTab(1);
                  controller.drawerController.hideDrawer();
                },
                leading: const Icon(RemixIcons.file_list_3_line),
                title: Text(
                  'Expenses',
                  style: GoogleFonts.mulish(),
                ),
              ),
              ListTile(
                onTap: () {
                  controller.switchTab(2);
                  controller.drawerController.hideDrawer();
                },
                leading: const Icon(RemixIcons.group_line),
                title: Text(
                  'Residents',
                  style: GoogleFonts.mulish(),
                ),
              ),
              ListTile(
                onTap: () {
                  controller.switchTab(3);
                  controller.drawerController.hideDrawer();
                },
                leading: const Icon(RemixIcons.settings_3_line),
                title: Text(
                  'Settings',
                  style: GoogleFonts.mulish(),
                ),
              ),
              const Spacer(),
              DefaultTextStyle(
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white54,
                ),
                child: Container(
                  margin: const EdgeInsets.symmetric(
                    vertical: 16.0,
                  ),
                  child: const Text('Terms of Service | Privacy Policy'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
