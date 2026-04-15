import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_responsive.dart';
import '../../constants/app_spacing.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common/app_section_card.dart';
import '../../widgets/finance/finance_feature_tile.dart';
import '../../widgets/finance/finance_product_card.dart';

class FinanceScreen extends StatelessWidget {
  const FinanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pagePadding = AppResponsive.pagePadding(context);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isNarrow = screenWidth < 380;

    return Scaffold(
      body: SafeArea(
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
                  // Screen title and settings action
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Finance',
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
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.settings_outlined),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Savings and loan tab selectors
                  Row(
                    children: [
                      Column(
                        children: const [
                          Text(
                            'Savings',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 8),
                          SizedBox(
                            width: 42,
                            child: Divider(
                              color: AppColors.white,
                              thickness: 2,
                              height: 2,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 32),
                      Row(
                        children: const [
                          Text(
                            'Loan',
                            style: TextStyle(
                              fontSize: 18,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 8),
                          _MiniBadge(label: 'Hot'),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Finance balance card
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.brand,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
                          child: Column(
                            children: const [
                              Row(
                                children: [
                                  Text(
                                    'Total Balance',
                                    style: TextStyle(
                                      color: AppColors.brandDeep,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Icon(
                                    Icons.remove_red_eye_outlined,
                                    color: AppColors.brandDeep,
                                    size: 18,
                                  ),
                                  Spacer(),
                                  Text(
                                    'Interest Credited Today',
                                    style: TextStyle(
                                      color: AppColors.brandDeep,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 14),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Expanded(
                                    child: Text(
                                      '₦ 62,318.53',
                                      style: TextStyle(
                                        color: AppColors.surfaceMuted,
                                        fontSize: 22,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '+₦ 1.13',
                                    style: TextStyle(
                                      color: AppColors.surfaceMuted,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  SizedBox(width: 4),
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    color: AppColors.surfaceMuted,
                                  ),
                                ],
                              ),
                              SizedBox(height: 14),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: Color(0x55FFFFFF),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(999)),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 8,
                                    ),
                                    child: Text(
                                      'Estimate interest ₦685 /month, Beats 94% of others',
                                      style: TextStyle(
                                        color: AppColors.brandDeep,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: const BoxDecoration(
                            color: AppColors.brandDeep,
                            borderRadius: BorderRadius.vertical(
                              bottom: Radius.circular(22),
                            ),
                          ),
                          child: const Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'View Assets Breakdown',
                                  style: TextStyle(
                                    color: AppColors.brand,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: AppColors.brand,
                                  size: 18,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Finance tools row
                  AppSectionCard(
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      runAlignment: WrapAlignment.spaceBetween,
                      spacing: 12,
                      runSpacing: 18,
                      children: financeTools
                          .map((item) => FinanceFeatureTile(item: item))
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Promotional banner
                  Container(
                    height: 138,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2C1200), Color(0xFF9D6200)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Stack(
                      children: [
                        const Positioned(
                          left: 18,
                          top: 18,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Millionaire saving challenge',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Under ₦3000 daily, ₦1M in 2026',
                                style: TextStyle(
                                  color: AppColors.gold,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          right: 22,
                          top: 22,
                          child: Row(
                            children: List.generate(
                              4,
                              (index) => Container(
                                width: 28,
                                height: 40,
                                margin: const EdgeInsets.only(left: 6),
                                decoration: BoxDecoration(
                                  color: AppColors.gold,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 18,
                          bottom: 18,
                          child: FilledButton(
                            onPressed: () {},
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFF8E3A1),
                              foregroundColor: const Color(0xFF3A2400),
                            ),
                            child: const Text(
                              'START SAVING NOW',
                              style: TextStyle(fontWeight: FontWeight.w800),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Product cards
                  if (isNarrow)
                    Column(
                      children: [
                        FinanceProductCard(
                          title: 'Find a Target',
                          subtitle: 'Join 8M+ members\nsaving together.',
                          buttonLabel: 'Join Now',
                          height: 220,
                          bottomWidget: Align(
                            alignment: Alignment.bottomRight,
                            child: Icon(
                              Icons.groups_rounded,
                              color: AppColors.brand.withOpacity(0.7),
                              size: 58,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        const FinanceProductCard(
                          title: 'SafeBox',
                          subtitle: 'Flexible savings with\nup to 15% p.a.',
                        ),
                        const SizedBox(height: 14),
                        const FinanceProductCard(
                          title: 'Fixed',
                          subtitle: 'Save for the rainy day',
                        ),
                      ],
                    )
                  else
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: FinanceProductCard(
                            title: 'Find a Target',
                            subtitle: 'Join 8M+ members\nsaving together.',
                            buttonLabel: 'Join Now',
                            height: 230,
                            bottomWidget: Align(
                              alignment: Alignment.bottomRight,
                              child: Icon(
                                Icons.groups_rounded,
                                color: AppColors.brand.withOpacity(0.7),
                                size: 58,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            children: [
                              FinanceProductCard(
                                title: 'SafeBox',
                                subtitle: 'Flexible savings with\nup to 15% p.a.',
                              ),
                              SizedBox(height: 14),
                              FinanceProductCard(
                                title: 'Fixed',
                                subtitle: 'Save for the rainy day',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: AppSpacing.lg),
                  const Center(
                    child: Text(
                      'OWealth and Savings are Powered by OPay MicroFinance Bank Ltd.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MiniBadge extends StatelessWidget {
  const _MiniBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.warning,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.white,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
