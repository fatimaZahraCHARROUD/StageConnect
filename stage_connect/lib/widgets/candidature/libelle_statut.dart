import 'package:stage_connect/models/candidature.dart';

String libelleStatut(StatutCandidature statut) {
  switch (statut) {
    case StatutCandidature.enExamen:
      return 'En examen';
    case StatutCandidature.entretien:
      return 'Entretien';
    case StatutCandidature.acceptee:
      return 'Acceptée';
    case StatutCandidature.refusee:
      return 'Refusée';
  }
}
