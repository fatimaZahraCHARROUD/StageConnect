import 'package:flutter/foundation.dart';
import 'package:stage_connect/data/data.dart';
import '../models/favorite.dart';
import '../models/offre.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<Favorite> _favorites = [];

  FavoriteProvider() {
    final offres = seedOffres.where((o) => o.id == 'o1');
    for (final o in offres) {
      _favorites.add(Favorite(offre: o));
    }
  }
  List<Favorite> get favorites => _favorites;
  int get total => _favorites.length;

  bool isFavorite(String offreId) =>
      _favorites.any((f) => f.offre.id == offreId);

  void toggle(Offre offre) {
    if (isFavorite(offre.id)) {
      _favorites.removeWhere((f) => f.offre.id == offre.id);
    } else {
      _favorites.insert(0, Favorite(offre: offre));
    }
    notifyListeners();
  }

  void remove(String offreId) {
    _favorites.removeWhere((f) => f.offre.id == offreId);
    notifyListeners();
  }
}
