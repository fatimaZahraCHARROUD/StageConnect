import 'package:flutter/foundation.dart';
import "../models/candidature.dart";

class CandidatureProvider extends ChangeNotifier {
  final List<Candidature> _candidatures = [];

  // Lecture seule depuis l'extérieur
  List<Candidature> get candidatures => List.unmodifiable(_candidatures);

  int get total => _candidatures.length;

  // Nombre de candidatures pour un statut donné
  int nombreParStatut(StatutCandidature statut) {
    return _candidatures.where((c) => c.statut == statut).length;
  }

  // Liste filtrée par statut
  List<Candidature> parStatut(StatutCandidature statut) {
    return _candidatures.where((c) => c.statut == statut).toList();
  }

  // Ajouter une nouvelle candidature reçue
  void ajouterCandidature(
    String nomCandidat,
    String poste, {
    StatutCandidature statut = StatutCandidature.enExamen,
    DateTime? dateEntretien,
  }) {
    final nouvelle = Candidature(
      id: '${DateTime.now().microsecondsSinceEpoch}-${_candidatures.length}',
      nomCandidat: nomCandidat,
      poste: poste,
      dateReception: DateTime.now(),
      statut: statut,
      dateEntretien: dateEntretien,
    );
    _candidatures.add(nouvelle);
    notifyListeners();
  }

  // Changer le statut d'une candidature (ex : passer en entretien)
  void changerStatut(String id, StatutCandidature nouveauStatut) {
    final index = _candidatures.indexWhere((c) => c.id == id);
    if (index == -1) return; // candidature introuvable
    _candidatures[index].statut = nouveauStatut;
    notifyListeners();
  }

  // Supprimer une candidature
  void supprimerCandidature(String id) {
    _candidatures.removeWhere((c) => c.id == id);
    notifyListeners();
  }
}
