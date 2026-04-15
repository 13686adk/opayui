import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../common/primary_pill_button.dart';

class FinanceProductCard extends StatelessWidget {
  const FinanceProductCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.buttonLabel,
    this.height = 160,
    this.isLight = true,
    this.bottomWidget,
  });

  final String title;
  final String subtitle;
  final String? buttonLabel;
  final double height;
  final bool isLight;
  final Widget? bottomWidget;

  @override
  Widget build(BuildContext context) {
    final bgColor = isLight ? AppColors.white : AppColors.surface;
    final titleColor = isLight ? AppColors.brand : AppColors.textPrimary;
    final bodyColor = isLight ? AppColors.surfaceSoft : AppColors.textSecondary;

    return Container(
      height: height,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 14,
              height: 1.4,
              color: bodyColor,
            ),
          ),
          const Spacer(),
          if (buttonLabel != null)
            PrimaryPillButton(
              label: buttonLabel!,
              onPressed: () {},
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
            ),
          if (bottomWidget != null) ...[
            const SizedBox(height: 12),
            bottomWidget!,
          ],
        ],
      ),
    );
  }
}
