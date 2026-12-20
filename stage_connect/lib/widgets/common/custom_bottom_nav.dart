import 'package:flutter/material.dart';
import '../../theme.dart';

class CustomBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const CustomBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(
        AppSizes.navMargin,
        0,
        AppSizes.navMargin,
        AppSpacing.lg,
      ),
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSizes.navHeight),
        padding: AppSpacing.navBar,
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: AppRadius.navBR,
          boxShadow: AppShadows.strong,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _item(0, Icons.home_outlined, 'Accueil'),
            _item(1, Icons.work_outline, 'Offres'),
            _item(2, Icons.favorite_border, 'Favoris'),
            _item(3, Icons.description_outlined, 'Suivi'),
          ],
        ),
      ),
    );
  }

  Widget _item(int index, IconData icon, String label) {
    final active = selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onItemSelected(index),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: active ? 56 : 40,
              height: active ? 40 : 32,
              decoration: BoxDecoration(
                color: active ? AppColors.coral : Colors.transparent,
                borderRadius: AppRadius.pillBR,
              ),
              child: Icon(
                icon,
                color: active ? AppColors.white : AppColors.slate,
                size: 24,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              label,
              style: AppTextStyles.nav.copyWith(
                fontSize: 12,
                color: active ? AppColors.ink : AppColors.slate,
                fontWeight: active ? AppFonts.bold : AppFonts.medium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
