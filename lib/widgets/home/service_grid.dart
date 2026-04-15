import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../models/action_item.dart';
import '../common/detail_chip.dart';

class ServiceGrid extends StatelessWidget {
  const ServiceGrid({
    super.key,
    required this.items,
  });

  final List<ActionItem> items;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 18,
        crossAxisSpacing: 14,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (context, index) {
        final item = items[index];

        return Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceSoft,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    item.icon,
                    size: 26,
                    color: AppColors.white,
                  ),
                ),
                if (item.badge != null)
                  Positioned(
                    top: -7,
                    right: -12,
                    child: DetailChip(
                      label: item.badge!,
                      compact: true,
                      color: item.badge == 'Hot'
                          ? AppColors.warning
                          : const Color(0xFFF7A9A9),
                      textColor: AppColors.white,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              item.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        );
      },
    );
  }
}
