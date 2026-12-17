import 'package:flutter/foundation.dart';
import '../models/offer.dart';

class OffreProvider extends ChangeNotifier {
  final List<Offre> _offres;
  String _recherche = '';
  String _domaineChoisi = 'Tous';
  String _dureeChoisie = 'Toutes';

  OffreProvider(this._offres);

  String get recherche => _recherche;
  String get domaineChoisi => _domaineChoisi;
  String get dureeChoisie => _dureeChoisie;

  List<String> get domaines {
    final set = <String>{'Tous'};
    for (final offre in _offres) {
      set.add(offre.domaine);
    }
    return set.toList();
  }

  static const List<String> durees = [
    'Toutes',
    '<= 2 mois',
    '3 - 4 mois',
    '>= 5 mois',
  ];

  List<Offre> get offresFiltrees {
    return _offres.where((offre) {
      final q = _recherche.trim().toLowerCase();
      final matchRecherche = q.isEmpty ||
          offre.titre.toLowerCase().contains(q) ||
          offre.entreprise.toLowerCase().contains(q) ||
          offre.ville.toLowerCase().contains(q);

      final matchDomaine =
          _domaineChoisi == 'Tous' || offre.domaine == _domaineChoisi;

      final matchDuree = _matchDuree(offre.dureeMois);

      return matchRecherche && matchDomaine && matchDuree;
    }).toList();
  }

  bool _matchDuree(int mois) {
    switch (_dureeChoisie) {
      case '<= 2 mois':
        return mois <= 2;
      case '3 - 4 mois':
        return mois >= 3 && mois <= 4;
      case '>= 5 mois':
        return mois >= 5;
      default:
        return true;
    }
  }

  void setRecherche(String value) {
    _recherche = value;
    notifyListeners();
  }

  void choisirDomaine(String domaine) {
    _domaineChoisi = domaine;
    notifyListeners();
  }

  void choisirDuree(String duree) {
    _dureeChoisie = duree;
    notifyListeners();
  }

  void reinitialiserFiltres() {
    _recherche = '';
    _domaineChoisi = 'Tous';
    _dureeChoisie = 'Toutes';
    notifyListeners();
  }
}