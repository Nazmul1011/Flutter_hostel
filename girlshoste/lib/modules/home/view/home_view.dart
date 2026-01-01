import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:remixicon/remixicon.dart';
import 'package:rydr/modules/home/controller/home_controller.dart';
import 'package:rydr/modules/home/view/widgets/comparison_chart.dart';
import 'package:rydr/shared/widgets/app_bar/app_bar.dart';
import 'package:rydr/shared/widgets/scaffold/app_scaffold.dart';

import '../../../shared/helpers/responsive.dart';
import '../../main/main_navigation_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;

    return AppScaffold(
      appBar: TheAppBar(
        showBackArrow: false,
        leadingWidth: 300,
        leadingWidget: Padding(
          padding: EdgeInsets.symmetric(horizontal: R.space(16)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 44,
                width: 44,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/app-logo.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: R.width(10)),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hello Yamil!",
                    style: GoogleFonts.poppins(
                      fontSize: R.font(16),
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: R.height(2)),
                  Text(
                    "Welcome to your hostel",
                    style: GoogleFonts.mulish(
                      fontSize: R.font(12),
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Remix.search_line, color: Colors.black87),
            onPressed: () {
              Get.find<MainNavigationController>().openDrawer();
            },
          ),
          Stack(
            children: [
              IconButton(
                icon: Icon(Remix.notification_3_line, color: Colors.black87),
                onPressed: () {},
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: R.width(8)),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = controller.dashboardData.value;
        if (data == null) {
          return const Center(child: Text("No data available"));
        }

        // Calculate net amount (Collected - Expenses - Pending)
        final collected = data.collected;
        final expenses = data.expenses;
        final pending = data.pending;
        final netAmount = collected - expenses - pending;
        final isSettled = false; // This could be part of the model or local state if needed

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(R.space(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Greeting Section
                // Text(
                //   "Hello, ${data.userName}",
                //   style: GoogleFonts.poppins(
                //     fontSize: R.font(28),
                //     fontWeight: FontWeight.bold,
                //     color: Colors.black87,
                //   ),
                // ),
                // SizedBox(height: R.height(4)),
                // Text(
                //   "Here's what's happening today.",
                //   style: GoogleFonts.mulish(
                //     fontSize: R.font(14),
                //     color: Colors.grey[600],
                //   ),
                // ),
                // SizedBox(height: R.height(20)),

                // Month Selector
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        _showDatePicker(context);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: R.space(16),
                          vertical: R.space(10),
                        ),
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Row(
                          children: [
                            Obx(() => Text(
                              DateFormat('MMM yyyy').format(controller.selectedDate.value),
                              style: GoogleFonts.poppins(
                                fontSize: R.font(14),
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            )),
                            SizedBox(width: R.width(8)),
                            Icon(
                              Remix.arrow_down_s_line,
                              color: Colors.white,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: R.width(12)),
                    GestureDetector(
                      onTap: () {
                        _showComparisonChart(context);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: R.space(16),
                          vertical: R.space(10),
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 12,
                              spreadRadius: 1,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Text(
                              "Compare",
                              style: GoogleFonts.poppins(
                                fontSize: R.font(14),
                                fontWeight: FontWeight.w500,
                                color: Colors.grey[700],
                              ),
                            ),
                            SizedBox(width: R.width(8)),
                            Icon(
                              Remix.add_line,
                              color: Colors.grey[700],
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: R.height(20)),

                // Revenue Card
                Container(
                  padding: EdgeInsets.all(R.space(20)),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [primaryColor, primaryColor.withOpacity(0.8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.3),
                        blurRadius: 15,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "COLLECTED",
                            style: GoogleFonts.poppins(
                              fontSize: R.font(12),
                              fontWeight: FontWeight.w600,
                              color: Colors.white.withOpacity(0.9),
                              letterSpacing: 1.2,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: R.space(10),
                              vertical: R.space(4),
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              "+12%",
                              style: GoogleFonts.poppins(
                                fontSize: R.font(12),
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: R.height(12)),
                      Text(
                        "\$${collected.toStringAsFixed(0)}",
                        style: GoogleFonts.poppins(
                          fontSize: R.font(36),
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: R.height(4)),
                      Text(
                        "Total revenue this month",
                        style: GoogleFonts.mulish(
                          fontSize: R.font(13),
                          color: Colors.white.withOpacity(0.85),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: R.height(16)),

                // Expenses and Pending Cards
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Get.find<MainNavigationController>().switchTab(1);
                        },
                        child: Container(
                          padding: EdgeInsets.all(R.space(16)),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 12,
                                spreadRadius: 1,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: EdgeInsets.all(R.space(10)),
                                decoration: BoxDecoration(
                                  color: Colors.orange[100],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  Remix.arrow_down_line,
                                  color: Colors.orange[700],
                                  size: 20,
                                ),
                              ),
                              SizedBox(height: R.height(12)),
                              Text(
                                "Expenses",
                                style: GoogleFonts.mulish(
                                  fontSize: R.font(13),
                                  color: Colors.grey[600],
                                ),
                              ),
                              SizedBox(height: R.height(4)),
                              Text(
                                "\$${expenses.toStringAsFixed(0)}",
                                style: GoogleFonts.poppins(
                                  fontSize: R.font(24),
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: R.height(4)),
                              Text(
                                "+5% vs last mo",
                                style: GoogleFonts.mulish(
                                  fontSize: R.font(11),
                                  color: Colors.orange[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: R.width(12)),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(R.space(16)),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 12,
                              spreadRadius: 1,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.all(R.space(10)),
                              decoration: BoxDecoration(
                                color: Colors.amber[100],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Remix.emotion_line,
                                color: Colors.amber[700],
                                size: 20,
                              ),
                            ),
                            SizedBox(height: R.height(12)),
                            Text(
                              "Pending",
                              style: GoogleFonts.mulish(
                                fontSize: R.font(13),
                                color: Colors.grey[600],
                              ),
                            ),
                            SizedBox(height: R.height(4)),
                            Text(
                              "\$${pending.toStringAsFixed(0)}",
                              style: GoogleFonts.poppins(
                                fontSize: R.font(24),
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: R.height(4)),
                            Text(
                              "-2% vs last mo",
                              style: GoogleFonts.mulish(
                                fontSize: R.font(11),
                                color: Colors.green[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: R.height(16)),

                // Net Amount Card (After Expenses & Pending)
                Container(
                  padding: EdgeInsets.all(R.space(20)),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 12,
                        spreadRadius: 1,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),

                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(R.space(10)),
                                  decoration: BoxDecoration(
                                    color: netAmount >= 0 ? Colors.green[100] : Colors.red[100],
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    netAmount >= 0 ? Remix.arrow_up_line : Remix.arrow_down_line,
                                    color: netAmount >= 0 ? Colors.green[700] : Colors.red[700],
                                    size: 20,
                                  ),
                                ),
                                SizedBox(width: R.width(12)),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Net Amount",
                                        style: GoogleFonts.mulish(
                                          fontSize: R.font(13),
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                      Text(
                                        "After Expenses & Pending",
                                        style: GoogleFonts.mulish(
                                          fontSize: R.font(11),
                                          color: Colors.grey[500],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: R.height(12)),
                            Text(
                              "\$${netAmount.toStringAsFixed(0)}",
                              style: GoogleFonts.poppins(
                                fontSize: R.font(32),
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: R.height(12)),
                            GestureDetector(
                              onTap: () {
                                // TODO: Implement settlement logic
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: R.space(20),
                                  vertical: R.space(12),
                                ),
                                decoration: BoxDecoration(
                                  color: isSettled ? Colors.green : Colors.grey[300],
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: isSettled
                                      ? [
                                    BoxShadow(
                                      color: Colors.green.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: Offset(0, 4),
                                    ),
                                  ]
                                      : null,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      isSettled ? Remix.checkbox_circle_fill : Remix.checkbox_blank_circle_line,
                                      color: isSettled ? Colors.white : Colors.grey[600],
                                      size: 20,
                                    ),
                                    SizedBox(width: R.width(8)),
                                    Text(
                                      isSettled ? "Settled" : "Mark as Settled",
                                      style: GoogleFonts.poppins(
                                        fontSize: R.font(14),
                                        fontWeight: FontWeight.w600,
                                        color: isSettled ? Colors.white : Colors.grey[700],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: R.height(24)),

                // Occupancy Status Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Occupancy Status",
                      style: GoogleFonts.poppins(
                        fontSize: R.font(18),
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: R.height(16)),

                // Occupancy Card
                Container(
                  padding: EdgeInsets.all(R.space(20)),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 12,
                        spreadRadius: 1,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Circular Progress
                      SizedBox(
                        width: 120,
                        height: 120,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 120,
                              height: 120,
                              child: CircularProgressIndicator(
                                value: data.occupiedBeds / data.totalBeds,
                                strokeWidth: 12,
                                backgroundColor: Colors.grey[300],
                                valueColor:
                                AlwaysStoppedAnimation<Color>(primaryColor),
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "${((data.occupiedBeds / data.totalBeds) * 100).toStringAsFixed(0)}%",
                                  style: GoogleFonts.poppins(
                                    fontSize: R.font(32),
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                Text(
                                  "OCCUPIED",
                                  style: GoogleFonts.mulish(
                                    fontSize: R.font(11),
                                    color: Colors.grey[600],
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: R.width(24)),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: primaryColor,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(width: R.width(8)),
                                Text(
                                  "Occupied",
                                  style: GoogleFonts.mulish(
                                    fontSize: R.font(14),
                                    color: Colors.grey[700],
                                  ),
                                ),
                                Spacer(),
                                Text(
                                  "${data.occupiedBeds}",
                                  style: GoogleFonts.poppins(
                                    fontSize: R.font(16),
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: R.height(12)),
                            Row(
                              children: [
                                Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[400],
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(width: R.width(8)),
                                Text(
                                  "Vacant",
                                  style: GoogleFonts.mulish(
                                    fontSize: R.font(14),
                                    color: Colors.grey[700],
                                  ),
                                ),
                                Spacer(),
                                Text(
                                  "${data.vacantBeds}",
                                  style: GoogleFonts.poppins(
                                    fontSize: R.font(16),
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: R.height(16)),
                            Divider(color: Colors.grey[300]),
                            SizedBox(height: R.height(8)),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Total Beds",
                                  style: GoogleFonts.mulish(
                                    fontSize: R.font(13),
                                    color: Colors.grey[600],
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    _showUpdateOccupancyDialog(context);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(R.space(8)),
                                    decoration: BoxDecoration(
                                      color: primaryColor,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Remix.add_line,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  void _showDatePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(R.space(16)),
          height: 400,
          child: Column(
            children: [
              Text(
                "Select Date",
                style: GoogleFonts.poppins(
                  fontSize: R.font(18),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: R.height(16)),
              Expanded(
                child: Row(
                  children: [
                    // Year Selector
                    Expanded(
                      flex: 1,
                      child: ListView.builder(
                        itemCount: 10, // Show last 10 years
                        itemBuilder: (context, index) {
                          final year = DateTime.now().year - index;
                          return Obx(() {
                            final isSelected = controller.selectedDate.value.year == year;
                            return ListTile(
                              title: Text(
                                year.toString(),
                                style: GoogleFonts.poppins(
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  color: isSelected ? Theme.of(context).primaryColor : Colors.black,
                                ),
                              ),
                              onTap: () {
                                final newDate = DateTime(year, controller.selectedDate.value.month);
                                controller.updateDate(newDate);
                                // Don't close, let user pick month
                              },
                            );
                          });
                        },
                      ),
                    ),
                    // Month Selector
                    Expanded(
                      flex: 2,
                      child: GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 1.5,
                        ),
                        itemCount: 12,
                        itemBuilder: (context, index) {
                          final month = index + 1;
                          final monthName = DateFormat('MMM').format(DateTime(2024, month));
                          return Obx(() {
                            final isSelected = controller.selectedDate.value.month == month;
                            return GestureDetector(
                              onTap: () {
                                final newDate = DateTime(controller.selectedDate.value.year, month);
                                controller.updateDate(newDate);
                                Navigator.pop(context);
                              },
                              child: Container(
                                margin: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: isSelected ? Theme.of(context).primaryColor : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  monthName,
                                  style: GoogleFonts.poppins(
                                    color: isSelected ? Colors.white : Colors.black,
                                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                  ),
                                ),
                              ),
                            );
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showComparisonChart(BuildContext context) {
    controller.fetchYearlyComparison(DateTime.now().year);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(R.space(16)),
          height: 500,
          child: Column(
            children: [
              Text(
                "Yearly Comparison",
                style: GoogleFonts.poppins(
                  fontSize: R.font(18),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: R.height(24)),
              Expanded(
                child: Obx(() {
                  if (controller.isYearlyLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (controller.yearlyData.isEmpty) {
                    return const Center(child: Text("No data available"));
                  }
                  return ComparisonChart(data: controller.yearlyData);
                }),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showUpdateOccupancyDialog(BuildContext context) {
    final TextEditingController occupiedController = TextEditingController(
      text: controller.dashboardData.value?.occupiedBeds.toString() ?? '',
    );
    final TextEditingController vacantController = TextEditingController(
      text: controller.dashboardData.value?.vacantBeds.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            "Update Occupancy",
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: occupiedController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Occupied Beds",
                  hintText: "Enter number of occupied beds",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: R.height(16)),
              TextField(
                controller: vacantController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Vacant Beds",
                  hintText: "Enter number of vacant beds",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                final occupied = int.tryParse(occupiedController.text);
                final vacant = int.tryParse(vacantController.text);
                
                if (occupied != null && vacant != null) {
                  controller.updateOccupancy(occupied, vacant);
                } else {
                  Get.snackbar("Error", "Invalid input");
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text("Update", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}