import 'package:flutter/foundation.dart';
import '../models/application.dart';
import '../models/offer.dart';

class ApplicationProvider extends ChangeNotifier {
  final List<Application> _applications = [];

  List<Application> get applications => List.unmodifiable(_applications);
  int get total => _applications.length;

  bool hasApplied(String offerId) =>
      _applications.any((a) => a.offer.id == offerId);

  int nombreParStatut(StatutApplication statut) =>
      _applications.where((a) => a.statut == statut).length;

  List<Application> parStatut(StatutApplication? statut) {
    if (statut == null) return applications;
    return _applications.where((a) => a.statut == statut).toList();
  }

  /// Retourne un message d'erreur, ou null si succès.
  String? postuler({
    required Offer offer,
    required String telephone,
    required String lettreMotivation,
    required String cvNom,
  }) {
    if (hasApplied(offer.id)) {
      return 'Vous avez déjà postulé à cette offre.';
    }
    _applications.insert(
      0,
      Application(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        offer: offer,
        dateEnvoi: DateTime.now(),
        telephone: telephone,
        lettreMotivation: lettreMotivation,
        cvNom: cvNom,
      ),
    );
    notifyListeners();
    return null;
  }

  /// Utile pour tester / pour la liaison avec l'espace entreprise.
  void changerStatut(String id, StatutApplication statut) {
    final index = _applications.indexWhere((a) => a.id == id);
    if (index == -1) return;
    _applications[index].statut = statut;
    notifyListeners();
  }

  void retirer(String id) {
    _applications.removeWhere((a) => a.id == id);
    notifyListeners();
  }
}
