import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_responsive.dart';
import '../../constants/app_spacing.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common/app_section_card.dart';
import '../../widgets/common/detail_chip.dart';
import '../../widgets/rewards/bonus_offer_tile.dart';
import '../../widgets/rewards/reward_icon_tile.dart';
import '../../widgets/rewards/voucher_strip.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pagePadding = AppResponsive.pagePadding(context);

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 290,
              decoration: const BoxDecoration(
                color: AppColors.greenHeader,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(36),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: AppResponsive.maxContentWidth(context),
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    pagePadding,
                    AppSpacing.md,
                    pagePadding,
                    AppSpacing.xl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Rewards page header
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Rewards',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.textSecondary,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.more_horiz_rounded),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // Top-level cashback summary
                      const Row(
                        children: [
                          Expanded(
                            child: _MetricTile(
                              title: 'Cashback',
                              value: '₦ 5.00',
                              trailing: Icon(
                                Icons.chevron_right_rounded,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: _MetricTile(
                              title: 'Voucher',
                              value: '2',
                              badgeLabel: 'N130',
                              prefixIcon: Icons.confirmation_num_outlined,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),

                      // Shortcut reward categories
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: rewardCategories
                              .map(
                                (item) => Padding(
                                  padding: const EdgeInsets.only(right: 12),
                                  child: RewardIconTile(item: item),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      const Text(
                        'Hot Vouchers',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Voucher offers
                      ...hotVouchers.map(
                        (voucher) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: VoucherStrip(voucher: voucher),
                        ),
                      ),

                      const SizedBox(height: AppSpacing.md),
                      const Text(
                        'Daily Bonus',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Daily bonus list
                      AppSectionCard(
                        child: Column(
                          children: [
                            BonusOfferTile(
                              item: dailyBonusItems[0],
                              highlight: '+Up to 6%',
                            ),
                            const SizedBox(height: 18),
                            BonusOfferTile(
                              item: dailyBonusItems[1],
                              highlight: '+Up to 5%',
                            ),
                            const SizedBox(height: 18),
                            BonusOfferTile(
                              item: dailyBonusItems[2],
                              highlight: '+Up to 3.5%',
                            ),
                            const SizedBox(height: 18),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'View All',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 20,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.title,
    required this.value,
    this.trailing,
    this.badgeLabel,
    this.prefixIcon,
  });

  final String title;
  final String value;
  final Widget? trailing;
  final String? badgeLabel;
  final IconData? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (badgeLabel != null) ...[
              const SizedBox(width: 8),
              DetailChip(
                label: badgeLabel!,
                compact: true,
                color: Color(0xFFD8F8EF),
                textColor: AppColors.brandDeep,
              ),
            ],
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            if (prefixIcon != null) ...[
              Icon(prefixIcon, size: 22, color: AppColors.textPrimary),
              const SizedBox(width: 8),
            ],
            Text(
              value,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 4),
              trailing!,
            ],
          ],
        ),
      ],
    );
  }
}
