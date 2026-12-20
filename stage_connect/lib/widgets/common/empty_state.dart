import 'package:flutter/material.dart';
import '../../theme.dart';

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  final String? title;

  const EmptyState({
    super.key,
    required this.icon,
    required this.message,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: const BoxDecoration(
              color: AppColors.peach,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 44, color: AppColors.coral),
          ),
          const SizedBox(height: AppSpacing.lg),
          if (title != null) ...[
            Text(
              title!,
              style: AppTextStyles.sectionTitle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          Text(message, style: AppTextStyles.help, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
