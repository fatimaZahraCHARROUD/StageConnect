enum StatutCandidature { enExamen, entretien, acceptee, refusee }

class Candidature {
  final String id;
  final String nomCandidat;
  final String poste;
  final DateTime dateReception;
  StatutCandidature statut;
  DateTime? dateEntretien;

  Candidature({
    required this.id,
    required this.nomCandidat,
    required this.poste,
    required this.dateReception,
    this.statut = StatutCandidature.enExamen,
    this.dateEntretien,
  });
}
