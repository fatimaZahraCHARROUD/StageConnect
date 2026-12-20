import 'package:flutter/material.dart';

import '../../theme.dart';

class StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final int value;
  final String caption;
  final bool dark;
  final VoidCallback? onTap;

  const StatCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.value,
    required this.caption,
    this.dark = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppSpacing.kpiCard,
        decoration: BoxDecoration(
          color: dark ? AppColors.ink : AppColors.white,
          borderRadius: AppRadius.cardBR,
          boxShadow: dark ? null : AppShadows.soft,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: AppRadius.pillBR,
              ),
              child: Icon(icon, color: iconColor, size: 18),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              '$value',
              style: AppTextStyles.dashboardTitle.copyWith(
                color: dark ? AppColors.white : AppColors.ink,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              caption,
              style: AppTextStyles.body.copyWith(color: AppColors.slate),
            ),
          ],
        ),
      ),
    );
  }
}
