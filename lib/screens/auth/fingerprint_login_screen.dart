import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_responsive.dart';
import '../../constants/app_spacing.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common/app_logo.dart';
import '../../widgets/common/primary_pill_button.dart';
import '../main/main_shell.dart';

class FingerprintLoginScreen extends StatelessWidget {
  const FingerprintLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final compact = AppResponsive.isCompactHeight(context);
    final pagePadding = AppResponsive.pagePadding(context);

    return Scaffold(
      backgroundColor: AppColors.loginBackground,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: AppResponsive.maxContentWidth(context),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: pagePadding),
              child: Column(
                children: [
                  SizedBox(height: compact ? 56 : 96),

                  // Brand area
                  const AppLogo(iconSize: 36, fontSize: 44),
                  SizedBox(height: compact ? 40 : 64),

                  // Account avatar and masked details
                  Container(
                    width: 122,
                    height: 122,
                    decoration: const BoxDecoration(
                      color: AppColors.black,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    '$kDisplayName($kMaskedPhone)',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      letterSpacing: 0.2,
                    ),
                  ),

                  SizedBox(height: compact ? 88 : 126),

                  // Fingerprint sign-in call to action
                  Icon(
                    Icons.fingerprint_rounded,
                    size: compact ? 88 : 100,
                    color: AppColors.white.withOpacity(0.92),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  const Text(
                    'Click to log in with Fingerprint',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      color: AppColors.brand,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  SizedBox(
                    width: 246,
                    child: PrimaryPillButton(
                      label: 'Verify Fingerprint',
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute<void>(
                            builder: (_) => const MainShell(),
                          ),
                        );
                      },
                      padding: const EdgeInsets.symmetric(
                        horizontal: 26,
                        vertical: 18,
                      ),
                    ),
                  ),

                  const Spacer(),

                  // Secondary login options
                  const Text.rich(
                    TextSpan(
                      text: 'Switch Account',
                      style: TextStyle(
                        color: AppColors.brand,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                      children: [
                        TextSpan(
                          text: '   |   ',
                          style: TextStyle(color: AppColors.textMuted),
                        ),
                        TextSpan(text: 'Login with Password'),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
