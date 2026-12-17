import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/candidature.dart';
import '../providers/candidature_provider.dart';
import '../screens/enterprise/candidature_page.dart';
import '../screens/entreprise/company_dashboard_screen.dart';
import '../screens/entreprise/company_profile_screen.dart';
import '../theme.dart';
import '../widgets/empty_state.dart';

class CompanyTabs {
  CompanyTabs._();

  static const int home = 0;
  static const int offers = 1;
  static const int candidates = 2;
  static const int profile = 3;
}

class CompanyShell extends StatefulWidget {
  final int initialTab;

  const CompanyShell({super.key, this.initialTab = CompanyTabs.home});

  @override
  State<CompanyShell> createState() => _CompanyShellState();
}

class _CompanyShellState extends State<CompanyShell> {
  late int _index = widget.initialTab;

  void _switchTab(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final newCount = context.watch<CandidatureProvider>().nombreParStatut(
      StatutCandidature.enExamen,
    );

    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _index,
        children: [
          CompanyDashboardScreen(onNavigate: _switchTab),
          // TODO(Epou): replace with CompanyOffersScreen when merged
          const _ComingSoonTab(
            title: 'Mes offres',
            message: 'La gestion des offres arrive bientôt.',
            icon: Icons.work_outline,
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: _CompanyNavBar.reservedHeight),
            child: CandidatsPage(poste: 'Toutes les offres'),
          ),
          const CompanyProfileScreen(),
        ],
      ),
      bottomNavigationBar: _CompanyNavBar(
        currentIndex: _index,
        candidatesBadge: newCount,
        onTap: _switchTab,
      ),
    );
  }
}

class _CompanyNavBar extends StatelessWidget {
  static const double reservedHeight = AppSizes.navHeight + AppSpacing.xxl * 2;

  final int currentIndex;
  final int candidatesBadge;
  final ValueChanged<int> onTap;

  const _CompanyNavBar({
    required this.currentIndex,
    required this.candidatesBadge,
    required this.onTap,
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
            _item(CompanyTabs.home, Icons.grid_view_rounded, 'Accueil'),
            _item(CompanyTabs.offers, Icons.work, 'Offres'),
            _item(
              CompanyTabs.candidates,
              Icons.groups,
              'Candidats',
              badge: candidatesBadge,
            ),
            _item(CompanyTabs.profile, Icons.apartment, 'Profil'),
          ],
        ),
      ),
    );
  }

  Widget _item(int index, IconData icon, String label, {int badge = 0}) {
    final active = currentIndex == index;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onTap(index),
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

class _ComingSoonTab extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;

  const _ComingSoonTab({
    required this.title,
    required this.message,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: AppSpacing.screen,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.dashboardTitle),
            const SizedBox(height: AppSpacing.section),
            EmptyState(message: message, icon: icon),
          ],
        ),
      ),
    );
  }
}
