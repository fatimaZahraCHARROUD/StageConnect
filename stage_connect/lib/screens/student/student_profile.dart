import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stage_connect/widgets/common/info_row.dart';

import '../../providers/auth_provider.dart';
import '../../theme.dart';
import '../../widgets/common/initials_avatar.dart';
import '../../widgets/common/pill_chip.dart';
import '../../widgets/common/primary_button.dart';
import 'edit_student_profile_screen.dart';

class StudentProfileScreen extends StatelessWidget {
  final VoidCallback onBackToHome;
  const StudentProfileScreen({super.key, required this.onBackToHome});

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
  }

  @override
  Widget build(BuildContext context) {
    final student = context.watch<AuthProvider>().currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil', style: AppTextStyles.dashboardTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.ink),
          onPressed: onBackToHome,
        ),
      ),

      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xxl,
            AppSpacing.xxl,
            AppSpacing.xxl,
            AppSizes.navHeight + AppSpacing.section * 2,
          ),
          children: [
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
                    name: student!.nom,
                    size: 80,
                    backgroundColor: AppColors.peach,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    student.nom,
                    style: AppTextStyles.subtitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  PillChip(
                    label: _orDefault(student.domaine, 'Domaine non renseigné'),
                    backgroundColor: AppColors.peach,
                    textColor: AppColors.coral,
                  ),
                  if (_hasText(student.description)) ...[
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      student.description!,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.slate,
                      ),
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
                  InfoRow(Icons.mail_outline, 'E-mail', student.email),
                  InfoRow(Icons.school_outlined, 'École', student.ecole),
                  InfoRow(Icons.menu_book_outlined, 'Année', student.annee),
                  InfoRow(Icons.category_outlined, 'Domaine', student.domaine),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),

            const Text('Compétences', style: AppTextStyles.sectionTitle),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                for (final c in student.competences)
                  PillChip(
                    label: c,
                    backgroundColor: AppColors.white,
                    textColor: AppColors.ink,
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),

            const Text('Langues', style: AppTextStyles.sectionTitle),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                for (final l in student.langues)
                  PillChip(
                    label: l,
                    backgroundColor: AppColors.white,
                    textColor: AppColors.ink,
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),

            PrimaryButton(
              label: 'Modifier le profil',
              onPressed:
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EditStudentProfileScreen(),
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
      ),
    );
  }
}

//not null/vide
bool _hasText(String? value) => value != null && value.trim().isNotEmpty;

//correct value, sinon fallback(par defaut value)
String _orDefault(String? value, String fallback) =>
    _hasText(value) ? value!.trim() : fallback;
