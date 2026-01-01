import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:remixicon/remixicon.dart';
import 'package:rydr/shared/widgets/app_bar/app_bar.dart';
import 'package:rydr/shared/widgets/scaffold/app_scaffold.dart';
import 'package:rydr/shared/helpers/responsive.dart';
import 'package:rydr/core/themes/app_colors.dart';
import '../../home/controller/home_controller.dart';
import '../controller/expense_controller.dart';
import '../model/expense_model.dart';

class ExpenseView extends GetView<ExpenseController> {
  const ExpenseView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      horizontalPadding: 0,
      appBar: TheAppBar(
        title: 'Expenses',
        forceMaterialTransparency: false,
        titleTextStyle: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: R.font(20),
          fontWeight: FontWeight.w600,
        ),
        backgroundColor: AppColors.primaryColor,
        showBackArrow: false,
        leadingWidget: IconButton(onPressed: (){
          Get.back();
        }, icon:Icon(Remix.arrow_left_s_line,size: 30,color:Colors.white,)),
        actions: [
          GestureDetector(
            onTap: () {
              // Notification logic
            },
            child: Container(
              padding: EdgeInsets.all(R.space(8)),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Remix.notification_4_line,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          SizedBox(width: R.width(20)),
        ],
      ),
      body: Container(
        color: Colors.grey[50],
        child: Column(
          children: [
            // Header with gradient background
            Container(
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(62),
                  bottomRight: Radius.circular(62),
                ),
              ),
              child: Column(
                children: [
                  // Total Expense Display
                    Padding(
                      padding: EdgeInsets.fromLTRB(R.space(20), 0, R.space(20), R.space(24)),
                      child: Column(
                        children: [
                          Text(
                            'Total Expense (October)',
                            style: GoogleFonts.mulish(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: R.font(14),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: R.height(8)),
                          Obx(() => Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '৳',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: R.font(24),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                controller.totalMonthlyExpense.value.toStringAsFixed(0),
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: R.font(40),
                                  fontWeight: FontWeight.bold,
                                  height: 1.2,
                                ),
                              ),
                              Text(
                                '.${(controller.totalMonthlyExpense.value % 1 * 100).toStringAsFixed(0).padLeft(2, '0')}',
                                style: GoogleFonts.poppins(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: R.font(20),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          )),
                          SizedBox(height: R.height(16)),
                          Obx(() {
                            final homeController = Get.find<HomeController>();
                            return Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: R.space(16),
                                vertical: R.space(8),
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    DateFormat('MMM yyyy').format(homeController.selectedDate.value),
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontSize: R.font(13),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: R.width(4)),
                                  const Icon(
                                    Remix.arrow_down_s_line,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ),


            SizedBox(height: R.height(10)),

            // Category Tabs
            Container(
              // height: R.height(100),
              width: R.height(350),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(1),
                  )
                ]
                // border: Border.all(color: AppColors.secondaryColor,width: 5),
              ),
              padding: EdgeInsets.all(R.space(4)),
              child: Obx(() => Row(
                children: [
                  Expanded(child: _buildTab('Mess Guardian')),
                  Expanded(child: _buildTab('Common Exp.')),
                ],
              )),
            ),

            SizedBox(height: R.height(10),),

            // Filter Chips
            Container(
              padding: EdgeInsets.only(bottom: R.space(16)),
              child: SizedBox(
                height: R.height(40),
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: R.space(20)),
                  children: [
                    _buildFilterChip('All', null),
                    SizedBox(width: R.width(10)),
                    _buildFilterChip('Food', null),
                    SizedBox(width: R.width(10)),
                    _buildFilterChip('Utilities', null),
                    SizedBox(width: R.width(10)),
                    _buildFilterChip('Repair', null),
                    SizedBox(width: R.width(10)),
                    _buildFilterChip('Staff', null),
                  ],
                ),
              ),
            ),

            // Expense List
            Expanded(
              child: Container(
                color: Colors.grey[50],
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (controller.filteredExpenses.isEmpty) {
                    return Center(
                      child: Text(
                        "No expenses found",
                        style: GoogleFonts.mulish(color: Colors.grey),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: EdgeInsets.fromLTRB(R.space(20), R.space(16), R.space(20), R.space(100)),
                    itemCount: controller.filteredExpenses.length,
                    itemBuilder: (context, index) {
                      final expense = controller.filteredExpenses[index];
                      bool showDateHeader = false;

                      if (index == 0) {
                        showDateHeader = true;
                      } else {
                        // Compare dates to show header if different day
                        showDateHeader = expense.date?.day != controller.filteredExpenses[index - 1].date?.day;
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (showDateHeader) ...[
                            Padding(
                              padding: EdgeInsets.only(
                                left: R.space(4),
                                bottom: R.space(12),
                                top: index == 0 ? 0 : R.space(20),
                              ),
                              child: Text(
                                _getDateLabel(expense.date),
                                style: GoogleFonts.poppins(
                                  color: Colors.grey[400],
                                  fontSize: R.font(12),
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ],
                          _buildExpenseItem(expense),
                        ],
                      );
                    },
                  );
                }),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: R.height(140)),
        child: FloatingActionButton(
          onPressed: () => _showAddExpenseModal(context),
          backgroundColor: AppColors.primaryColor,
          child: const Icon(Remix.add_line, color: Colors.white),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  String _getDateLabel(DateTime? date) {
    if (date == null) return 'UNKNOWN';

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final expenseDate = DateTime(date.year, date.month, date.day);

    if (expenseDate == today) {
      return 'TODAY';
    } else if (expenseDate == yesterday) {
      return 'YESTERDAY';
    } else {
      return DateFormat('MMM dd').format(date).toUpperCase();
    }
  }

  Widget _buildTab(String title) {
    bool isSelected = controller.selectedCategory.value == title;
    return GestureDetector(
      onTap: () => controller.filterExpenses(title),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: R.space(10)),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.secondaryColor: Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ]
              : [],
        ),
        child: Center(
          child: Text(
            title,
            style: GoogleFonts.poppins(
              color: isSelected ?AppColors.primaryColor: Colors.grey[600],
              fontSize: R.font(14),
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, IconData? icon) {
    bool isSelected = controller.selectedCategory.value == label;

    return GestureDetector(
      onTap: () => controller.filterExpenses(label),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: R.space(16), vertical: R.space(8)),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black87 : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.black87 : Colors.grey[300]!,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            color: isSelected ? Colors.white : Colors.grey[700],
            fontSize: R.font(13),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildExpenseItem(ExpenseModel expense) {
    return Container(
      margin: EdgeInsets.only(bottom: R.space(12)),
      padding: EdgeInsets.all(R.space(14)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(R.space(12)),
            decoration: BoxDecoration(
              color: expense.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              expense.icon,
              color: expense.color,
              size: 22,
            ),
          ),
          SizedBox(width: R.width(14)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  expense.title,
                  style: GoogleFonts.poppins(
                    color: Colors.black87,
                    fontSize: R.font(15),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: R.height(3)),
                Text(
                  expense.subtitle,
                  style: GoogleFonts.mulish(
                    color: Colors.grey[500],
                    fontSize: R.font(12),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '-৳${expense.amount.toStringAsFixed(0)}',
                style: GoogleFonts.poppins(
                  color: Colors.black87,
                  fontSize: R.font(16),
                  fontWeight: FontWeight.w700,
                ),
              ),
              // if (expense.paymentMethod != null) ...[
              //   SizedBox(height: R.height(2)),
              //   Text(
              //     expense.paymentMethod!,
              //     style: GoogleFonts.mulish(
              //       color: Colors.grey[400],
              //       fontSize: R.font(11),
              //       fontWeight: FontWeight.w500,
              //     ),
              //   ),
              // ],
            ],
          ),
        ],
      ),
    );
  }

  void _showAddExpenseModal(BuildContext context) {
    final titleController = TextEditingController();
    final amountController = TextEditingController();

    String selectedCategory = 'Food';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: EdgeInsets.all(R.space(24)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Add New Expense',
                    style: GoogleFonts.poppins(
                      fontSize: R.font(20),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Remix.close_line),
                  ),
                ],
              ),
              SizedBox(height: R.height(24)),

              Text(
                'Amount',
                style: GoogleFonts.mulish(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: R.height(8)),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                style: GoogleFonts.poppins(
                  fontSize: R.font(24),
                  fontWeight: FontWeight.bold,
                ),
                decoration: InputDecoration(
                  prefixText: '৳ ',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey[200]!),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey[200]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: AppColors.primaryColor),
                  ),
                ),
              ),

              SizedBox(height: R.height(20)),

              Text(
                'Expense Name',
                style: GoogleFonts.mulish(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: R.height(8)),
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  hintText: 'e.g. Weekly Groceries',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey[200]!),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey[200]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: AppColors.primaryColor),
                  ),
                ),
              ),

              SizedBox(height: R.height(24)),

              Text(
                'Category',
                style: GoogleFonts.mulish(
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: R.height(12)),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildCategoryOption('Food', Remix.restaurant_line, Colors.orange, selectedCategory == 'Food', () {
                      setState(() {
                        selectedCategory = 'Food';
                      });
                    }),
                    SizedBox(width: R.width(12)),
                    _buildCategoryOption('Utilities', Remix.flashlight_line, Colors.blue, selectedCategory == 'Utilities', () {
                      setState(() {
                        selectedCategory = 'Utilities';
                      });
                    }),
                    SizedBox(width: R.width(12)),
                    _buildCategoryOption('Staff', Remix.briefcase_line, Colors.green, selectedCategory == 'Staff', () {
                      setState(() {
                        selectedCategory = 'Staff';
                      });
                    }),
                    SizedBox(width: R.width(12)),
                    _buildCategoryOption('Common Expenses', Remix.tools_line, Colors.purple, selectedCategory == 'Common Expenses', () {
                      setState(() {
                        selectedCategory = 'Common Expenses';
                      });
                    }),
                  ],
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: R.height(56),
                child: ElevatedButton(
                  onPressed: () {
                    if (titleController.text.isNotEmpty && amountController.text.isNotEmpty) {
                      controller.addExpense(
                        title: titleController.text,
                        amount: double.tryParse(amountController.text) ?? 0.0,
                        category: selectedCategory,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Add Expense',
                    style: GoogleFonts.poppins(
                      fontSize: R.font(16),
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).viewInsets.bottom + 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryOption(String label, IconData icon, Color color, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: R.space(16), vertical: R.space(12)),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.grey[200]!,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            SizedBox(width: R.width(8)),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}