import 'package:get/get.dart';
import 'package:rydr/modules/auth/view/sign_view.dart';
import 'package:rydr/modules/home/view/home_view.dart';
import 'package:rydr/modules/main/main_view.dart';
import 'package:rydr/modules/member/member_view.dart';

import '../../modules/auth/view/login_view.dart';
import '../../modules/intro/view/intro_view.dart';
import '../../shared/widgets/scaffold/app_scaffold.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.appScaffold, page: () => const AppScaffold()),
    // Add your pages here
    GetPage(name: AppRoutes.login, page:() => const LoginView()),
    GetPage(name: AppRoutes.introView, page: () => IntroView()),
    GetPage(name: AppRoutes.homeView, page: ()=>HomeView()),
    GetPage(name: AppRoutes.main, page: () => MainView()),
    GetPage(name: AppRoutes.singIn, page:()=> SignInView()),
    GetPage(name: AppRoutes.memberView, page: ()=>MemberView()),
  ];
}
