import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';

class HomeBalanceCard extends StatelessWidget {
  const HomeBalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.brand,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
            child: Column(
              children: [
                Row(
                  children: const [
                    Icon(
                      Icons.verified_user_rounded,
                      size: 18,
                      color: AppColors.brandDeep,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Available Balance',
                        style: TextStyle(
                          color: AppColors.brandDeep,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.remove_red_eye_outlined,
                      color: AppColors.brandDeep,
                      size: 18,
                    ),
                    SizedBox(width: 12),
                    Text(
                      'Transaction History',
                      style: TextStyle(
                        color: AppColors.brandDeep,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.brandDeep,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Expanded(
                      child: Row(
                        children: [
                          Text(
                            '₦7,318.53',
                            style: TextStyle(
                              color: AppColors.surfaceMuted,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(width: 6),
                          Icon(
                            Icons.chevron_right_rounded,
                            color: AppColors.surfaceMuted,
                          ),
                        ],
                      ),
                    ),
                    FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.surfaceSoft,
                        foregroundColor: AppColors.brand,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: const Text(
                        '+ Add Money',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: const BoxDecoration(
              color: AppColors.brandDeep,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
            ),
            child: Row(
              children: const [
                Icon(Icons.store_rounded, color: AppColors.brand, size: 18),
                SizedBox(width: 10),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      text: "Business Service - Today's Sales: ",
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                      children: [
                        TextSpan(
                          text: '₦1,500.00',
                          style: TextStyle(
                            color: AppColors.brand,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.brand,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
