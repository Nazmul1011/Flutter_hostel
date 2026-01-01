import 'package:rydr/modules/Residents/view/residents_view.dart';
import 'package:rydr/modules/payments/view/payments_view.dart';

abstract class AppRoutes {
  static const appRoot = '/appRoot';
  static const appScaffold = '/appScaffold';
  // Add your routes here
// auth
  static const login ='/login';
  static const introView='/intro';
  static const singIn='/singIn';


  // Home / Dashboard
  static const homeView ='/homeView';
  static const main = '/main';

  //Expense
  static const expenseView='/expenseView';

 //Payments
  static const paymentsView='/paymentsView';

  //Settings
  static const settingsView='/settingsView';

  //Residents
  static const residentsView='/residentsView';
  //Member
  static const memberView='/memberView';


}
