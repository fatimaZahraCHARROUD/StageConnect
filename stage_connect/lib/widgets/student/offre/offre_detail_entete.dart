import 'package:flutter/material.dart';
import '../../../theme.dart';
import '../../common/initials_avatar.dart';

class OffreDetailEntete extends StatelessWidget {
  final String titre;
  final String entreprise;
  final String datePublication;
  final String type;

  const OffreDetailEntete({
    super.key,
    required this.titre,
    required this.entreprise,
    required this.datePublication,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          InitialsAvatar(
            name: entreprise,
            size: 64,
            backgroundColor: AppColors.peach,
            textColor: AppColors.coral,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            titre,
            style: AppTextStyles.sectionTitle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '$entreprise · $type · $datePublication',
            style: AppTextStyles.help,
          ),
        ],
      ),
    );
  }
}
