import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../models/action_item.dart';
import '../common/detail_chip.dart';

class FinanceFeatureTile extends StatelessWidget {
  const FinanceFeatureTile({
    super.key,
    required this.item,
  });

  final ActionItem item;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.surfaceSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(item.icon, color: AppColors.brand, size: 24),
            ),
            if (item.badge != null)
              Positioned(
                top: -7,
                right: -8,
                child: DetailChip(
                  label: item.badge!,
                  compact: true,
                  color: AppColors.warning,
                  textColor: AppColors.white,
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: 68,
          child: Text(
            item.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12.5,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
