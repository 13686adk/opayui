import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../models/menu_item_data.dart';
import '../common/primary_pill_button.dart';

class BonusOfferTile extends StatelessWidget {
  const BonusOfferTile({
    super.key,
    required this.item,
    required this.highlight,
  });

  final MenuItemData item;
  final String highlight;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(item.icon, color: AppColors.surfaceMuted),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  text: item.title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                  children: [
                    TextSpan(
                      text: '  $highlight',
                      style: const TextStyle(
                        color: AppColors.brand,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 5),
              Text(
                item.subtitle,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        PrimaryPillButton(
          label: 'Go',
          onPressed: () {},
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        ),
      ],
    );
  }
}
