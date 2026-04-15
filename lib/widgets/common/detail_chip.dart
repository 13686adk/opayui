import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';

class DetailChip extends StatelessWidget {
  const DetailChip({
    super.key,
    required this.label,
    this.color = AppColors.brand,
    this.textColor = AppColors.surfaceMuted,
    this.compact = false,
  });

  final String label;
  final Color color;
  final Color textColor;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: compact ? 10 : 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
