import 'package:flutter/material.dart';
import '../../../models/offre.dart';
import '../../../theme.dart';
import '../../common/initials_avatar.dart';
import 'offre_favori_bouton.dart';

class OffreCarte extends StatelessWidget {
  final Offre offre;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onTap;
  final Widget? actions;

  const OffreCarte({
    super.key,
    required this.offre,
    required this.isFavorite,
    required this.onFavoriteToggle,
    required this.onTap,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.cardBR,
        border: Border.all(color: AppColors.border),
      ),
      child: InkWell(
        borderRadius: AppRadius.cardBR,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  InitialsAvatar(
                    name: offre.entreprise,
                    size: 40,
                    backgroundColor: AppColors.peach,
                    textColor: AppColors.coral,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          offre.titre,
                          style: AppTextStyles.label.copyWith(fontSize: 15),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${offre.entreprise} · ${offre.ville}',
                          style: AppTextStyles.help,
                        ),
                      ],
                    ),
                  ),
                  actions ??
                      OffreFavoriBouton(
                        isFavorite: isFavorite,
                        onToggle: onFavoriteToggle,
                      ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                children: [
                  _ChipInfo(offre.domaine),
                  _ChipInfo(offre.dureeLabel),
                  _ChipInfo(offre.type),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChipInfo extends StatelessWidget {
  final String text;
  const _ChipInfo(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.pillBR,
        border: Border.all(color: AppColors.ink.withValues(alpha: 0.35)),
      ),
      child: Text(
        text,
        style: AppTextStyles.help.copyWith(
          color: AppColors.ink,
          fontWeight: AppFonts.medium,
        ),
      ),
    );
  }
}
