import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../models/reward_voucher.dart';
import '../common/primary_pill_button.dart';

class VoucherStrip extends StatelessWidget {
  const VoucherStrip({
    super.key,
    required this.voucher,
  });

  final RewardVoucher voucher;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.brandDeep,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            child: Text(
              voucher.value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Container(
            width: 1,
            height: 44,
            color: AppColors.divider,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  voucher.title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  voucher.availableText,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          PrimaryPillButton(
            label: 'Use',
            onPressed: () {},
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          ),
        ],
      ),
    );
  }
}
