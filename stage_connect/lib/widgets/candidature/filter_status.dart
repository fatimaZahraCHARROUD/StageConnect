import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/candidature_provider.dart';
import '../../models/candidature.dart';
import './libelle_statut.dart';
import 'puce_filtre.dart';

// Rangée horizontale de puces : Tous, En examen, Entretien, Acceptée, Refusée
class FiltreStatuts extends StatelessWidget {
  final StatutCandidature? statutChoisi; // null = "Tous"
  final ValueChanged<StatutCandidature?> onSelection;

  const FiltreStatuts({
    super.key,
    required this.statutChoisi,
    required this.onSelection,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CandidatureProvider>();

    // On prépare la liste des puces
    final List<Widget> puces = [];

    // Puce "Tous"
    puces.add(
      PuceFiltre(
        libelle: 'Tous',
        nombre: provider.total,
        actif: statutChoisi == null,
        onTap: () => onSelection(null),
      ),
    );

    // Une puce par statut
    for (final statut in StatutCandidature.values) {
      puces.add(
        PuceFiltre(
          libelle: libelleStatut(statut),
          nombre: provider.nombreParStatut(statut),
          actif: statutChoisi == statut,
          onTap: () => onSelection(statut),
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(children: puces),
    );
  }
}
