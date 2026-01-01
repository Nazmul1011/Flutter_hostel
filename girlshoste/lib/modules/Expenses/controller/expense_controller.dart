import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rydr/core/controllers/base_controller.dart';
import 'package:rydr/modules/home/controller/home_controller.dart';
import 'package:rydr/shared/widgets/snack_bar/app_snack_bar.dart';
import '../model/expense_model.dart';
import '../services/expense_service.dart';

class ExpenseController extends GetxController with BaseController {
  final ExpenseService _service = ExpenseService();
  
  final RxList<ExpenseModel> expenses = <ExpenseModel>[].obs;
  final RxList<ExpenseModel> filteredExpenses = <ExpenseModel>[].obs;
  final RxString selectedCategory = 'All'.obs;
  
  final RxDouble totalMonthlyExpense = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    // Listen to date changes in HomeController
    if (Get.isRegistered<HomeController>()) {
      final homeController = Get.find<HomeController>();
      ever(homeController.selectedDate, (_) {
        fetchExpenses();
      });
    }
    fetchExpenses();
  }

  Future<void> fetchExpenses() async {
    setLoading(true);
    try {
      int? year;
      int? month;
      
      if (Get.isRegistered<HomeController>()) {
        final date = Get.find<HomeController>().selectedDate.value;
        year = date.year;
        month = date.month;
      }

      final response = await _service.getExpenses(year: year, month: month);
      if (response.success && response.data != null) {
        expenses.assignAll(response.data!);
        
        // Calculate total monthly expense
        totalMonthlyExpense.value = expenses.fold(0.0, (sum, item) => sum + item.amount);
        
        filterExpenses(selectedCategory.value);
      } else {
        showError(response.message);
      }
    } catch (e) {
      showError("Failed to fetch expenses");
    } finally {
      setLoading(false);
    }
  }

  void filterExpenses(String category) {
    selectedCategory.value = category;
    if (category == 'All') {
      filteredExpenses.assignAll(expenses);
    } else {
      filteredExpenses.assignAll(
        expenses.where((e) => e.category == category || 
                             (category == 'Common Expenses' && e.category == 'Common Expenses') ||
                             (category == 'Guardian Expenses' && e.category == 'Guardian Expenses') ||
                             (category == 'Staff' && e.category == 'Staff')
                      ).toList()
      );
    }
  }

  Future<void> addExpense({
    required String title,
    required double amount,
    required String category,
  }) async {
    setLoading(true);
    try {
      DateTime expenseDate = DateTime.now();
      if (Get.isRegistered<HomeController>()) {
        expenseDate = Get.find<HomeController>().selectedDate.value;
      }

      final newExpense = ExpenseModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        subtitle: '$category • Just now',
        amount: amount,
        category: category,
        date: expenseDate,
      );

      final response = await _service.addExpense(newExpense);
      
      if (response.success) {
        expenses.insert(0, newExpense);
        filterExpenses(selectedCategory.value);
        totalMonthlyExpense.value += amount;
        
        // Sync with Home Controller
        if (Get.isRegistered<HomeController>()) {
          Get.find<HomeController>().addExpense(amount);
        }

        Get.back(); // Close modal
        showSnack(
          content: "Expense added successfully",
          status: SnackBarStatus.success,
        );
      } else {
        showError(response.message);
      }
    } catch (e) {
      showError("Failed to add expense");
    } finally {
      setLoading(false);
    }
  }
}
