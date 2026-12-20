import 'package:flutter/material.dart';

import '../../../models/candidature.dart';
import 'puce_filtre.dart';

class FiltreStatuts extends StatelessWidget {
  final StatutCandidature? statutChoisi;
  final ValueChanged<StatutCandidature?> onSelection;
  final List<Candidature> candidatures;

  const FiltreStatuts({
    super.key,
    required this.statutChoisi,
    required this.onSelection,
    required this.candidatures,
  });

  @override
  Widget build(BuildContext context) {
    int count(StatutCandidature s) =>
        candidatures.where((c) => c.statut == s).length;

    final puces = <Widget>[
      PuceFiltre(
        libelle: 'Tous',
        nombre: candidatures.length,
        actif: statutChoisi == null,
        onTap: () => onSelection(null),
      ),
      for (final statut in StatutCandidature.values)
        PuceFiltre(
          libelle: libelleStatut(statut),
          nombre: count(statut),
          actif: statutChoisi == statut,
          onTap: () => onSelection(statut),
        ),
    ];

    return Wrap(spacing: 8, runSpacing: 8, children: puces);
  }
}
