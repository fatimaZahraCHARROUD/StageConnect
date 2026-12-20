import 'package:flutter/material.dart';

import '../../models/user.dart';
import '../../theme.dart';

class RoleToggle extends StatelessWidget {
  final UserType value;
  final ValueChanged<UserType> onChanged;

  const RoleToggle({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.pillBR,
        boxShadow: AppShadows.soft,
      ),
      child: Row(
        children: [
          _segment('Étudiant', Icons.school, UserType.student),
          _segment('Entreprise', Icons.apartment, UserType.entreprise),
        ],
      ),
    );
  }

  Widget _segment(String label, IconData icon, UserType type) {
    final selected = value == type;
    final color = selected ? AppColors.white : AppColors.slate;

    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(type),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: selected ? AppColors.ink : Colors.transparent,
            borderRadius: AppRadius.pillBR,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.body.copyWith(
                    color: color,
                    fontWeight: AppFonts.semiBold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
