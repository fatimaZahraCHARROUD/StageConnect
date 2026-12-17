import 'package:flutter/material.dart';
import '../../theme.dart';

class OffreDetailCompetences extends StatelessWidget {
  final List<String> competences;

  const OffreDetailCompetences({
    super.key,
    required this.competences,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Compétences',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.texte,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final skill in competences) Chip(label: Text(skill)),
          ],
        ),
      ],
    );
  }
}