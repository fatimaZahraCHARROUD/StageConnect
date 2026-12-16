import 'package:flutter/foundation.dart';
import '../models/favorite.dart';
import '../models/offer.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<Favorite> _favorites = [];

  List<Favorite> get favorites => List.unmodifiable(_favorites);
  int get total => _favorites.length;

  bool isFavorite(String offerId) =>
      _favorites.any((f) => f.offer.id == offerId);

  /// Ajoute l'offre si absente, la retire sinon.
  void toggle(Offer offer) {
    final index = _favorites.indexWhere((f) => f.offer.id == offer.id);
    if (index == -1) {
      _favorites.insert(0, Favorite(offer: offer));
    } else {
      _favorites.removeAt(index);
    }
    notifyListeners();
  }

  void remove(String offerId) {
    _favorites.removeWhere((f) => f.offer.id == offerId);
    notifyListeners();
  }
}
