import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_responsive.dart';
import '../../constants/app_spacing.dart';
import '../../data/dummy_data.dart';
import '../../widgets/cards/bank_card_preview.dart';
import '../../widgets/cards/benefit_row.dart';
import '../../widgets/common/app_section_card.dart';
import '../../widgets/common/detail_chip.dart';
import '../../widgets/common/primary_pill_button.dart';

class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pagePadding = AppResponsive.pagePadding(context);
    final isNarrow = MediaQuery.sizeOf(context).width < 360;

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
                  // Cards screen header
                  Row(
                    children: const [
                      Expanded(
                        child: Text(
                          'Cards',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Text(
                        'Q&A',
                        style: TextStyle(
                          color: AppColors.brand,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Card tabs
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: isNarrow ? 20 : 36,
                    runSpacing: 10,
                    children: const [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Virtual Card',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(width: 8),
                              DetailChip(
                                label: '20% OFF',
                                compact: true,
                                color: AppColors.warning,
                                textColor: AppColors.white,
                              ),
                            ],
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
                      Text(
                        'Physical Card',
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Scrollable card previews
                  SizedBox(
                    height: 190,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: const [
                        BankCardPreview(
                          background: [Color(0xFF0DB38C), AppColors.brand],
                          label: 'Virtual Card',
                          brand: 'Verve',
                        ),
                        SizedBox(width: 16),
                        BankCardPreview(
                          background: [Color(0xFFB67B00), Color(0xFFF1B907)],
                          label: 'Premium',
                          brand: 'Visa',
                        ),
                        SizedBox(width: 16),
                        BankCardPreview(
                          background: [Color(0xFF3D485A), Color(0xFF111111)],
                          label: 'Travel',
                          brand: 'Mastercard',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Benefit list
                  AppSectionCard(
                    child: Column(
                      children: [
                        const DetailChip(
                          label: 'OPay Verve Classic',
                          compact: false,
                          color: AppColors.brandDeep,
                          textColor: AppColors.textPrimary,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        ...List.generate(
                          cardBenefits.length,
                          (index) => Padding(
                            padding: EdgeInsets.only(
                              bottom: index == cardBenefits.length - 1 ? 0 : 18,
                            ),
                            child: BenefitRow(item: cardBenefits[index]),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // Purchase CTA
                  const Center(
                    child: Text(
                      'Discount expires in 2 Days 15h',
                      style: TextStyle(
                        color: AppColors.brand,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    child: PrimaryPillButton(
                      label: 'Get It for just ₦800 ₦1000',
                      onPressed: () {},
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
