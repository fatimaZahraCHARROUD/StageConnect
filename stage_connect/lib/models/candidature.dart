import 'package:flutter/material.dart';
import '../theme.dart';

enum StatutCandidature { envoyee, entretien, acceptee, refusee }

String libelleStatut(StatutCandidature s) {
  switch (s) {
    case StatutCandidature.envoyee:   return 'Envoyée';
    case StatutCandidature.entretien: return 'Entretien';
    case StatutCandidature.acceptee:  return 'Acceptée';
    case StatutCandidature.refusee:   return 'Refusée';
  }
}
Color couleurStatut(StatutCandidature s) {
  switch (s) {
    case StatutCandidature.envoyee:
      return AppColors.info;
    case StatutCandidature.entretien:
      return AppColors.coral;
    case StatutCandidature.acceptee:
      return AppColors.success;
    case StatutCandidature.refusee:
      return AppColors.error;
  }
}
class Candidature {
  final String id;
  final String offreId;
  final String etudiantId;
  final String etudiantNom;
  final String poste;
  final DateTime dateEnvoi;
  String telephone;
  String lettreMotivation;
  StatutCandidature statut;
  DateTime? dateEntretien;

  Candidature({
    required this.id,
    required this.offreId,
    required this.etudiantId,
    required this.etudiantNom,
    required this.poste,
    required this.dateEnvoi,
    this.telephone = '',
    this.lettreMotivation = '',
    this.statut = StatutCandidature.envoyee,
    this.dateEntretien,
  });

  void update({
    String? telephone,
    String? lettreMotivation,
    StatutCandidature? statut,
    DateTime? dateEntretien,
  }) {
    this.telephone = telephone ?? this.telephone;
    this.lettreMotivation = lettreMotivation ?? this.lettreMotivation;
    this.statut = statut ?? this.statut;
    this.dateEntretien = dateEntretien ?? this.dateEntretien;
  }
}