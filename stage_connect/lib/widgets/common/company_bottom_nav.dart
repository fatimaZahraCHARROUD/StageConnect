import 'package:flutter/material.dart';
import '../../theme.dart';

class CompanyBottomNav extends StatelessWidget {
  final int selectedIndex;
  final int candidatesBadge;
  final ValueChanged<int> onItemSelected;

  const CompanyBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
    this.candidatesBadge = 0,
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
            _item(0, Icons.grid_view_rounded, 'Accueil'),
            _item(1, Icons.work, 'Offres'),
            _item(2, Icons.groups, 'Candidats', badge: candidatesBadge),
            _item(3, Icons.apartment, 'Profil'),
          ],
        ),
      ),
    );
  }

  Widget _item(int index, IconData icon, String label, {int badge = 0}) {
    final active = selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onItemSelected(index),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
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
                if (badge > 0)
                  Positioned(
                    right: -4,
                    top: -4,
                    child: Container(
                      constraints: const BoxConstraints(minWidth: 18),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.coral,
                        borderRadius: AppRadius.pillBR,
                        border: Border.all(color: AppColors.white, width: 1.5),
                      ),
                      child: Text(
                        '$badge',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.nav.copyWith(
                          color: AppColors.white,
                          fontWeight: AppFonts.bold,
                        ),
                      ),
                    ),
                  ),
              ],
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