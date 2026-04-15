import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_responsive.dart';
import '../../constants/app_spacing.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common/app_section_card.dart';
import '../../widgets/common/primary_pill_button.dart';
import '../../widgets/profile/profile_option_tile.dart';
import '../auth/fingerprint_login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pagePadding = AppResponsive.pagePadding(context);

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
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_rounded),
                        color: AppColors.textPrimary,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Settings',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppSectionCard(
                    child: Column(
                      children: List.generate(
                        profileSettingsGeneralItems.length,
                        (index) => ProfileOptionTile(
                          item: profileSettingsGeneralItems[index],
                          showDivider: index != profileSettingsGeneralItems.length - 1,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppSectionCard(
                    child: Column(
                      children: List.generate(
                        profileSettingsSupportItems.length,
                        (index) => ProfileOptionTile(
                          item: profileSettingsSupportItems[index],
                          showDivider: index != profileSettingsSupportItems.length - 1,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Center(
                    child: PrimaryPillButton(
                      label: 'Sign Out',
                      backgroundColor: Colors.red.shade600,
                      foregroundColor: AppColors.white,
                      onPressed: () {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (_) => const FingerprintLoginScreen(),
                          ),
                          (route) => false,
                        );
                      },
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 18,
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
