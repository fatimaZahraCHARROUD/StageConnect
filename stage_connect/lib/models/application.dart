import 'offer.dart';

/// Candidature côté étudiant.
enum StatutApplication { envoyee, entretien, acceptee, refusee }

String libelleStatutApplication(StatutApplication s) {
  switch (s) {
    case StatutApplication.envoyee:
      return 'Envoyée';
    case StatutApplication.entretien:
      return 'Entretien';
    case StatutApplication.acceptee:
      return 'Acceptée';
    case StatutApplication.refusee:
      return 'Refusée';
  }
}

class Application {
  final String id;
  final Offer offer;
  final DateTime dateEnvoi;
  final String telephone;
  final String lettreMotivation;
  final String cvNom;
  StatutApplication statut;

  Application({
    required this.id,
    required this.offer,
    required this.dateEnvoi,
    required this.telephone,
    required this.lettreMotivation,
    required this.cvNom,
    this.statut = StatutApplication.envoyee,
  });
}
