import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/bindings/global_bindings.dart';
import 'core/routes/app_pages.dart';
import 'core/routes/app_routes.dart';
import 'core/themes/app_theme.dart';
import 'shared/widgets/scaffold/app_scaffold.dart';

class GirlsHostel extends StatelessWidget {
  const GirlsHostel({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'girlshostel',
      theme: appTheme(context),
      initialBinding: GlobalBindings(),
      initialRoute: AppRoutes.main,
      getPages: AppPages.pages,
    );
  }
}
