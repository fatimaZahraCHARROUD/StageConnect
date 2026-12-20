import 'package:flutter/foundation.dart';
import 'package:stage_connect/data/data.dart';
import 'package:stage_connect/providers/offre_provider.dart';
import '../models/candidature.dart';
import '../models/offre.dart';

class CandidatureProvider extends ChangeNotifier {
  final OffreProvider offreProvider;

  CandidatureProvider({required this.offreProvider});
  final List<Candidature> _candidatures = buildSeedCandidatures();

  List<Candidature> get candidatures => _candidatures;
  int get total => _candidatures.length;

  int nombreParStatut(StatutCandidature s) =>
      _candidatures.where((c) => c.statut == s).length;

  List<Candidature> parStatut(StatutCandidature s) =>
      _candidatures.where((c) => c.statut == s).toList();

  List<Candidature> parEtudiant(String etudiantId) =>
      _candidatures.where((c) => c.etudiantId == etudiantId).toList();

  bool hasApplied(String etudiantId, String offreId) => _candidatures.any(
    (c) => c.etudiantId == etudiantId && c.offreId == offreId,
  );

  // Candidatures liées aux offres d'une entreprise
  List<Candidature> parEntreprise(List<Offre> offresEntreprise) {
    final ids = offresEntreprise.map((o) => o.id).toSet();
    return _candidatures.where((c) => ids.contains(c.offreId)).toList();
  }

  // Nombre de candidatures d'une entreprise par statut
  int nombreParStatutEntreprise(
    List<Offre> offresEntreprise,
    StatutCandidature s,
  ) {
    return parEntreprise(offresEntreprise).where((c) => c.statut == s).length;
  }

  /// Retourne null si succès, sinon message d'erreur.
  String? postuler({
    required Offre offre,
    required String etudiantId,
    required String etudiantNom,
    required String telephone,
    required String lettreMotivation,
  }) {
    if (hasApplied(etudiantId, offre.id)) {
      return 'Vous avez déjà postulé à cette offre.';
    }

    final existe = offreProvider.toutes.any((o) => o.id == offre.id);

    if (!existe) {
      return 'Cette offre n’existe pas.';
    }

    if (!offre.isActive) {
      return 'Cette offre n’est plus active.';
    }

    _candidatures.insert(
      0, //index 0 , au debut liste: nouvelle candidature apparaisse en premier
      Candidature(
        id: '${DateTime.now().microsecondsSinceEpoch}-${_candidatures.length}',
        offreId: offre.id,
        etudiantId: etudiantId,
        etudiantNom: etudiantNom,
        poste: offre.titre,
        dateEnvoi: DateTime.now(),
        telephone: telephone,
        lettreMotivation: lettreMotivation,
      ),
    );
    notifyListeners();
    return null;
  }

  void changerStatut(String id, StatutCandidature s) {
    for (final c in _candidatures) {
      if (c.id == id) {
        c.statut = s;
        // Si on passe en entretien et qu'aucune date n'est définie → mettre une date par défaut
        if (s == StatutCandidature.entretien && c.dateEntretien == null) {
          final now = DateTime.now();
          c.dateEntretien = DateTime(now.year, now.month, now.day + 1, 10, 0);
        }
        notifyListeners();
        return;
      }
    }
  }

  void updateCandidature({
    required String id,
    String? telephone,
    String? lettreMotivation,
    StatutCandidature? statut,
    DateTime? dateEntretien,
  }) {
    final index = _candidatures.indexWhere((c) => c.id == id);
    if (index == -1) return;

    _candidatures[index].update(
      telephone: telephone,
      lettreMotivation: lettreMotivation,
      statut: statut,
      dateEntretien: dateEntretien,
    );
    notifyListeners();
  }

  void supprimer(String id) {
    _candidatures.removeWhere((c) => c.id == id);
    notifyListeners();
  }
}
