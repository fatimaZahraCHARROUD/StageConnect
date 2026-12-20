import 'package:flutter/material.dart';
import '../../theme.dart';

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  final bool isLast;

  const InfoRow(
    this.icon,
    this.label,
    this.value, {
    super.key,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final missing = value == null || value!.trim().isEmpty;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      decoration: BoxDecoration(
        border:
            isLast
                ? null
                : const Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: const BoxDecoration(
              color: AppColors.ivory,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.slate, size: 20),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.help),
                Text(
                  missing ? 'Non renseigné' : value!.trim(),
                  style:
                      missing
                          ? AppTextStyles.body.copyWith(color: AppColors.slate)
                          : AppTextStyles.label,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}