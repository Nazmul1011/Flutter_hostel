import 'package:rydr/core/services/base_api_service.dart';
import 'package:rydr/core/services/base_api_response.dart';
import '../model/home_dashboard_model.dart';

class HomeService extends BaseService {
  Future<BaseApiResponse<HomeDashboardModel>> getDashboardData({
    required int year,
    required int month,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    Map<String, dynamic> data = _getDummyData(year, month);

    return BaseApiResponse(
      success: true,
      message: "Data fetched successfully",
      data: HomeDashboardModel.fromJson(data),
    );
  }

  Map<String, dynamic> _getDummyData(int year, int month) {
    if (year == 2025) {
      switch (month) {
        case 6: // June
          return {
            "user_name": "Roberta",
            "collected": 12000.0,
            "expenses": 4000.0,
            "pending": 1000.0,
            "occupied_beds": 80,
            "vacant_beds": 20,
            "total_beds": 100
          };
        case 7: // July
          return {
            "user_name": "Roberta",
            "collected": 13500.0,
            "expenses": 4200.0,
            "pending": 800.0,
            "occupied_beds": 85,
            "vacant_beds": 15,
            "total_beds": 100
          };
        case 8: // August
          return {
            "user_name": "Roberta",
            "collected": 11000.0,
            "expenses": 3800.0,
            "pending": 1500.0,
            "occupied_beds": 75,
            "vacant_beds": 25,
            "total_beds": 100
          };
        case 9: // September
          return {
            "user_name": "Roberta",
            "collected": 14000.0,
            "expenses": 4500.0,
            "pending": 500.0,
            "occupied_beds": 90,
            "vacant_beds": 10,
            "total_beds": 100
          };
        case 10: // October
          return {
            "user_name": "Roberta",
            "collected": 12500.0,
            "expenses": 4500.0,
            "pending": 1200.0,
            "occupied_beds": 85,
            "vacant_beds": 15,
            "total_beds": 100
          };
        case 11: // November
          return {
            "user_name": "Roberta",
            "collected": 15000.0,
            "expenses": 5000.0,
            "pending": 200.0,
            "occupied_beds": 95,
            "vacant_beds": 5,
            "total_beds": 100
          };
        case 12: // December
          return {
            "user_name": "Roberta",
            "collected": 16000.0,
            "expenses": 6000.0,
            "pending": 0.0,
            "occupied_beds": 98,
            "vacant_beds": 2,
            "total_beds": 100
          };
      }
    }
    
    // Default data for other months/years
    return {
      "user_name": "Roberta",
      "collected": 12500.0,
      "expenses": 4500.0,
      "pending": 1200.0,
      "occupied_beds": 85,
      "vacant_beds": 15,
      "total_beds": 100
    };
  }

  Future<BaseApiResponse<List<double>>> getYearlyComparison(int year) async {
    await Future.delayed(const Duration(seconds: 1));
    // Dummy data for 12 months
    final data = [
      12000.0, 15000.0, 11000.0, 18000.0, 13000.0, 16000.0,
      14000.0, 19000.0, 12500.0, 17000.0, 15500.0, 20000.0
    ];
    return BaseApiResponse(
      success: true,
      message: "Yearly data fetched",
      data: data,
    );
  }

  Future<BaseApiResponse<void>> updateOccupancy({
    required int occupied,
    required int vacant,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return BaseApiResponse(
      success: true,
      message: "Occupancy updated successfully",
      data: null,
    );
  }
}
