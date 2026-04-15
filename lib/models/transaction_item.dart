import 'package:flutter/material.dart';

class TransactionItem {
  const TransactionItem({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.status,
    required this.icon,
    this.isNegative = true,
  });

  final String title;
  final String subtitle;
  final String amount;
  final String status;
  final IconData icon;
  final bool isNegative;
}
