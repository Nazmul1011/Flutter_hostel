class HomeDashboardModel {
  final String userName;
  final double collected;
  final double expenses;
  final double pending;
  final int occupiedBeds;
  final int vacantBeds;
  final int totalBeds;

  HomeDashboardModel({
    required this.userName,
    required this.collected,
    required this.expenses,
    required this.pending,
    required this.occupiedBeds,
    required this.vacantBeds,
    required this.totalBeds,
  });

  factory HomeDashboardModel.fromJson(Map<String, dynamic> json) {
    return HomeDashboardModel(
      userName: json['user_name'] ?? '',
      collected: (json['collected'] ?? 0).toDouble(),
      expenses: (json['expenses'] ?? 0).toDouble(),
      pending: (json['pending'] ?? 0).toDouble(),
      occupiedBeds: json['occupied_beds'] ?? 0,
      vacantBeds: json['vacant_beds'] ?? 0,
      totalBeds: json['total_beds'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_name': userName,
      'collected': collected,
      'expenses': expenses,
      'pending': pending,
      'occupied_beds': occupiedBeds,
      'vacant_beds': vacantBeds,
      'total_beds': totalBeds,
    };
  }
}
