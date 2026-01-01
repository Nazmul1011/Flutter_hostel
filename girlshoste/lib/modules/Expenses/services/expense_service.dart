import 'package:flutter/material.dart';
import 'package:rydr/core/services/base_api_response.dart';
import 'package:rydr/core/services/base_api_service.dart';
import '../model/expense_model.dart';
import 'package:remixicon/remixicon.dart';

class ExpenseService extends BaseService {
  Future<BaseApiResponse<List<ExpenseModel>>> getExpenses({int? year, int? month}) async {
    await Future.delayed(const Duration(seconds: 1));
    
    final targetDate = DateTime(year ?? DateTime.now().year, month ?? DateTime.now().month);
    
    // Generate different data based on the month to simulate real data
    final List<ExpenseModel> dummyData = [];

    if (targetDate.month % 2 == 0) {
      // Even months (e.g., August, October, December)
      dummyData.addAll([
        ExpenseModel(
          id: '1',
          title: 'Weekly Groceries',
          subtitle: 'Kitchen Supplies • 2:30 PM',
          amount: 125.50,
          category: 'Food',
          date: DateTime(targetDate.year, targetDate.month, 5, 14, 30),
        ),
        ExpenseModel(
          id: '2',
          title: 'Gas Refill',
          subtitle: 'Utilities • 11:00 AM',
          amount: 45.00,
          category: 'Utilities',
          date: DateTime(targetDate.year, targetDate.month, 12, 11, 0),
        ),
        ExpenseModel(
          id: '3',
          title: 'Plumber Visit',
          subtitle: 'Maintenance • Room 102',
          amount: 80.00,
          category: 'Common Expenses',
          date: DateTime(targetDate.year, targetDate.month, 20, 10, 0),
        ),
      ]);
    } else {
      // Odd months (e.g., September, November)
      dummyData.addAll([
        ExpenseModel(
          id: '4',
          title: 'Staff Daily Allowance',
          subtitle: 'Staff • Security Guard',
          amount: 20.00,
          category: 'Staff',
          date: DateTime(targetDate.year, targetDate.month, 2, 9, 0),
        ),
         ExpenseModel(
          id: '5',
          title: 'Water Delivery',
          subtitle: 'Food • 20 Gallons',
          amount: 40.00,
          category: 'Food',
          date: DateTime(targetDate.year, targetDate.month, 15, 16, 0),
        ),
        ExpenseModel(
          id: '6',
          title: 'Internet Bill',
          subtitle: 'Utilities • Monthly',
          amount: 60.00,
          category: 'Utilities',
          date: DateTime(targetDate.year, targetDate.month, 1, 10, 0),
        ),
      ]);
    }

    return BaseApiResponse(
      success: true,
      message: "Expenses fetched successfully",
      data: dummyData,
    );
  }

  Future<BaseApiResponse<ExpenseModel>> addExpense(ExpenseModel expense) async {
    await Future.delayed(const Duration(seconds: 1));
    return BaseApiResponse(
      success: true,
      message: "Expense added successfully",
      data: expense,
    );
  }
}
