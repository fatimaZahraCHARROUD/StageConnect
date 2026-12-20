import 'package:flutter/material.dart';

import '../../theme.dart';

class PillChip extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color textColor;

  const PillChip({
    super.key,
    required this.label,
    this.backgroundColor = AppColors.ink,
    this.textColor = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.badge,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: AppRadius.pillBR,
      ),
      child: Text(label, style: AppTextStyles.label.copyWith(color: textColor)),
    );
  }
}
