import 'package:flutter/foundation.dart';
import '../data/data.dart';
import '../data/reference_data.dart';
import '../models/offre.dart';

class OffreProvider extends ChangeNotifier {
  //creer copie mutable(modifiable)nde seedoffers pour supprimer wotrk
  final List<Offre> _offres = List<Offre>.from(seedOffres);

  String _recherche = '';
  String _domaineChoisi = ReferenceData.tous;
  String _dureeChoisie = ReferenceData.toutes;

  String get recherche => _recherche;
  String get domaineChoisi => _domaineChoisi;
  String get dureeChoisie => _dureeChoisie;
  List<Offre> get toutes => _offres;

  List<String> get domaines => [ReferenceData.tous, ...ReferenceData.domaines];
  static const List<String> durees = ReferenceData.durees;

  List<Offre> get offresFiltrees {
    return _offres.where((o) {
      if (!o.isActive) return false;
      final q = _recherche.trim().toLowerCase();
      final matchQ =
          q.isEmpty ||
          o.titre.toLowerCase().contains(q) ||
          o.entreprise.toLowerCase().contains(q) ||
          o.ville.toLowerCase().contains(q);
      final matchD =
          _domaineChoisi == ReferenceData.tous || o.domaine == _domaineChoisi;
      final matchDur = _matchDuree(o.dureeMois);
      return matchQ && matchD && matchDur;
    }).toList();
  }

  bool _matchDuree(int m) {
    switch (_dureeChoisie) {
      case '<= 2 mois':
        return m <= 2;
      case '3 - 4 mois':
        return m >= 3 && m <= 4;
      case '>= 5 mois':
        return m >= 5;
      default:
        return true;
    }
  }

  void setRecherche(String v) {
    _recherche = v;
    notifyListeners();
  }

  void choisirDomaine(String d) {
    _domaineChoisi = d;
    notifyListeners();
  }

  void choisirDuree(String d) {
    _dureeChoisie = d;
    notifyListeners();
  }

  void reinitialiserFiltres() {
    _recherche = '';
    _domaineChoisi = ReferenceData.tous;
    _dureeChoisie = ReferenceData.toutes;
    notifyListeners();
  }

  List<Offre> offresParEntreprise(String entrepriseId) =>
      _offres.where((o) => o.entrepriseId == entrepriseId).toList();

  int activeCount(String entrepriseId) =>
      _offres.where((o) => o.entrepriseId == entrepriseId && o.isActive).length;

  int closedCount(String entrepriseId) =>
      _offres
          .where((o) => o.entrepriseId == entrepriseId && !o.isActive)
          .length;

  void addOffre(Offre offre) {
    _offres.insert(0, offre);
    notifyListeners();
  }

  void updateOffre({
    required String id,
    String? titre,
    String? entreprise,
    String? ville,
    String? domaine,
    int? dureeMois,
    String? type,
    List<String>? competences,
    String? description,
    List<String>? missions,
    String? profilRecherche,
    String? dateLimite,
    String? modeTravail,
    bool? isActive,
  }) {
    final index = _offres.indexWhere((o) => o.id == id);
    if (index == -1) return;

    _offres[index].update(
      titre: titre,
      entreprise: entreprise,
      ville: ville,
      domaine: domaine,
      dureeMois: dureeMois,
      type: type,
      competences: competences,
      description: description,
      missions: missions,
      profilRecherche: profilRecherche,
      dateLimite: dateLimite,
      modeTravail: modeTravail,
      isActive: isActive,
    );

    notifyListeners();
  }

  void toggleOffreActive(String id) {
    final index = _offres.indexWhere((o) => o.id == id);
    if (index == -1) return;

    _offres[index].update(isActive: !_offres[index].isActive);
    notifyListeners();
  }

  void removeOffre(String id) {
    _offres.removeWhere((o) => o.id == id);
    notifyListeners();
  }
}
