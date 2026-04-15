import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../models/action_item.dart';

class ActionShortcutTile extends StatelessWidget {
  const ActionShortcutTile({
    super.key,
    required this.item,
  });

  final ActionItem item;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.surfaceSoft,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(item.icon, color: AppColors.brand, size: 26),
          ),
          const SizedBox(height: 12),
          Text(
            item.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
