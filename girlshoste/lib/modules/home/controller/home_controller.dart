import 'package:get/get.dart';
import 'package:rydr/core/controllers/base_controller.dart';
import 'package:rydr/shared/widgets/snack_bar/app_snack_bar.dart';
import '../model/home_dashboard_model.dart';
import '../services/home_service.dart';

import '../../Expenses/services/expense_service.dart';

class HomeController extends GetxController with BaseController {
  final HomeService _service = HomeService();
  final ExpenseService _expenseService = ExpenseService();
  final Rx<HomeDashboardModel?> dashboardData = Rx<HomeDashboardModel?>(null);
  final Rx<DateTime> selectedDate = DateTime.now().obs;

  @override
  void onInit() {
    super.onInit();
    fetchDashboardData();
  }

  void updateDate(DateTime date) {
    selectedDate.value = date;
    fetchDashboardData();
  }

  Future<void> fetchDashboardData() async {
    setLoading(true);
    try {
      // Fetch dashboard data
      final dashboardResponse = await _service.getDashboardData(
        year: selectedDate.value.year,
        month: selectedDate.value.month,
      );

      // Fetch expenses to get the correct total
      final expensesResponse = await _expenseService.getExpenses(
        year: selectedDate.value.year,
        month: selectedDate.value.month,
      );
      double totalExpenses = 0.0;
      if (expensesResponse.success && expensesResponse.data != null) {
        totalExpenses = expensesResponse.data!.fold(0.0, (sum, item) => sum + item.amount);
      }

      if (dashboardResponse.success && dashboardResponse.data != null) {
        final data = dashboardResponse.data!;
        // Override expenses with the calculated total
        dashboardData.value = HomeDashboardModel(
          userName: data.userName,
          collected: data.collected,
          expenses: totalExpenses,
          pending: data.pending,
          occupiedBeds: data.occupiedBeds,
          vacantBeds: data.vacantBeds,
          totalBeds: data.totalBeds,
        );
      } else {
        showError(dashboardResponse.message);
      }
    } catch (e) {
      showError("Failed to fetch data");
    } finally {
      setLoading(false);
    }
  }

  final RxList<double> yearlyData = <double>[].obs;
  final RxBool isYearlyLoading = false.obs;

  Future<void> fetchYearlyComparison(int year) async {
    isYearlyLoading.value = true;
    try {
      final response = await _service.getYearlyComparison(year);
      if (response.success && response.data != null) {
        yearlyData.assignAll(response.data!);
      } else {
        showError(response.message);
      }
    } catch (e) {
      showError("Failed to fetch yearly data");
    } finally {
      isYearlyLoading.value = false;
    }
  }

  Future<void> updateOccupancy(int occupied, int vacant) async {
    if (dashboardData.value == null) return;
    
    setLoading(true);
    try {
      final response = await _service.updateOccupancy(
        occupied: occupied,
        vacant: vacant,
      );
      
      if (response.success) {
        // Optimistic update
        final currentData = dashboardData.value!;
        dashboardData.value = HomeDashboardModel(
          userName: currentData.userName,
          collected: currentData.collected,
          expenses: currentData.expenses,
          pending: currentData.pending,
          occupiedBeds: occupied,
          vacantBeds: vacant,
          totalBeds: occupied + vacant,
        );
        
        Get.back(); // Close dialog
        showSnack(
          content: "Occupancy updated successfully",
          status: SnackBarStatus.success,
        );
      } else {
        showError(response.message);
      }
    } catch (e) {
      showError("Failed to update occupancy");
    } finally {
      setLoading(false);
    }
  }

  void addExpense(double amount) {
    if (dashboardData.value == null) return;

    final currentData = dashboardData.value!;
    dashboardData.value = HomeDashboardModel(
      userName: currentData.userName,
      collected: currentData.collected,
      expenses: currentData.expenses + amount,
      pending: currentData.pending,
      occupiedBeds: currentData.occupiedBeds,
      vacantBeds: currentData.vacantBeds,
      totalBeds: currentData.totalBeds,
    );
  }
}
