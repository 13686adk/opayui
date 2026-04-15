import 'package:flutter/material.dart';

class ActionItem {
  const ActionItem({
    required this.title,
    required this.icon,
    this.badge,
  });

  final String title;
  final IconData icon;
  final String? badge;
}
