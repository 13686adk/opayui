import 'package:flutter/material.dart';

class MenuItemData {
  const MenuItemData({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.badge,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String? badge;
}
