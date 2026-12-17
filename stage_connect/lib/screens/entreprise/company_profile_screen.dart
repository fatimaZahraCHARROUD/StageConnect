import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../theme.dart';
import '../../widgets/initials_avatar.dart';
import '../../widgets/pill_chip.dart';
import '../../widgets/primary_button.dart';
import '../auth/login_screen.dart';
import 'edit_company_profile_screen.dart';

class CompanyProfileScreen extends StatelessWidget {
  const CompanyProfileScreen({super.key});

  Future<void> _confirmLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            backgroundColor: AppColors.white,
            title: const Text('Se déconnecter ?'),
            content: const Text(
              'Vous devrez vous reconnecter pour accéder à votre espace.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text(
                  'Annuler',
                  style: TextStyle(color: AppColors.slate),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: const Text('Se déconnecter'),
              ),
            ],
          ),
    );

    if (confirmed != true || !context.mounted) return;

    context.read<AuthProvider>().logout();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => const LoginScreen(initialType: UserType.entreprise),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final company = context.watch<AuthProvider>().currentUser;
    if (company == null) return const SizedBox.shrink();

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xxl,
          AppSpacing.xxl,
          AppSpacing.xxl,
          AppSizes.navHeight + AppSpacing.section * 2,
        ),
        children: [
          const Text('Profil', style: AppTextStyles.dashboardTitle),
          const SizedBox(height: AppSpacing.xxl),

          Container(
            padding: AppSpacing.heroCard,
            decoration: const BoxDecoration(
              color: AppColors.white,
              borderRadius: AppRadius.navBR,
              boxShadow: AppShadows.soft,
            ),
            child: Column(
              children: [
                InitialsAvatar(
                  name: company.nom,
                  size: 80,
                  backgroundColor: AppColors.peach,
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  company.nom,
                  style: AppTextStyles.subtitle,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.sm),
                PillChip(
                  label: _orDefault(company.secteur, 'Secteur non renseigné'),
                  backgroundColor: AppColors.peach,
                  textColor: AppColors.coral,
                ),
                if (_hasText(company.description)) ...[
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    company.description!,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body.copyWith(color: AppColors.slate),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),

          const Text('Informations', style: AppTextStyles.sectionTitle),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xl,
              vertical: AppSpacing.sm,
            ),
            decoration: const BoxDecoration(
              color: AppColors.white,
              borderRadius: AppRadius.cardBR,
              boxShadow: AppShadows.soft,
            ),
            child: Column(
              children: [
                _InfoRow(
                  Icons.badge_outlined,
                  'Recruteur',
                  company.nomRecruteur,
                ),
                _InfoRow(Icons.mail_outline, 'E-mail', company.email),
                _InfoRow(Icons.phone_outlined, 'Téléphone', company.telephone),
                _InfoRow(Icons.location_city_outlined, 'Ville', company.ville),
                _InfoRow(Icons.place_outlined, 'Adresse', company.adresse),
                _InfoRow(
                  Icons.language,
                  'Site web',
                  company.siteWeb,
                  isLast: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.section),

          PrimaryButton(
            label: 'Modifier le profil',
            onPressed:
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const EditCompanyProfileScreen(),
                  ),
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: AppSizes.buttonHeight,
            child: OutlinedButton.icon(
              onPressed: () => _confirmLogout(context),
              icon: const Icon(Icons.logout),
              label: const Text('Se déconnecter'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.coral,
                side: const BorderSide(color: AppColors.coral, width: 1.5),
                shape: const StadiumBorder(),
                textStyle: AppTextStyles.button,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

bool _hasText(String? value) => value != null && value.trim().isNotEmpty;

String _orDefault(String? value, String fallback) =>
    _hasText(value) ? value!.trim() : fallback;

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  final bool isLast;

  const _InfoRow(this.icon, this.label, this.value, {this.isLast = false});

  @override
  Widget build(BuildContext context) {
    final missing = !_hasText(value);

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
