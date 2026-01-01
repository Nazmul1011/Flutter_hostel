import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';

class ExpenseModel {
  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final String category;
  final DateTime date;

  ExpenseModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.category,
    required this.date,
  });

  // Get icon based on category
  IconData get icon {
    switch (category) {
      case 'Food':
        return Remix.restaurant_line;
      case 'Utilities':
        return Remix.flashlight_line;
      case 'Staff':
        return Remix.briefcase_line;
      case 'Common Expenses':
        return Remix.tools_line;
      default:
        return Remix.shopping_cart_2_line;
    }
  }

  // Get color based on category
  Color get color {
    switch (category) {
      case 'Food':
        return Colors.blue;
      case 'Utilities':
        return Colors.orange;
      case 'Staff':
        return Colors.green;
      case 'Common Expenses':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  factory ExpenseModel.fromJson(Map<String, dynamic> json) {
    return ExpenseModel(
      id: json['id'],
      title: json['title'],
      subtitle: json['subtitle'],
      amount: json['amount'].toDouble(),
      category: json['category'],
      date: DateTime.parse(json['date']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
    };
  }
}
