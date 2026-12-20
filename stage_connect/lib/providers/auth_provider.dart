import 'package:flutter/material.dart';
import 'package:stage_connect/data/data.dart';
import '../models/user.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;

  User? get currentUser => _currentUser;

  bool get isLoggedIn => _currentUser != null;
  
  bool get isEntreprise => _currentUser?.isEntreprise ?? false;
  bool get isStudent => _currentUser?.isStudent ?? false;

  String? login(String email, String password, UserType type) {
    final wrongSpace = seedUsers.any(
      (u) => u.email == email && u.password == password && u.type != type,
    );
    if (wrongSpace) {
      return type == UserType.entreprise
          ? "Ce compte n'est pas un compte entreprise."
          : "Ce compte n'est pas un compte étudiant.";
    }

    try {
      final user = seedUsers.firstWhere(
        (u) => u.email == email && u.password == password && u.type == type,
      );

      _currentUser = user;
      notifyListeners();
      return null; // Succès
    } catch (e) {
      return 'Email ou mot de passe incorrect pour ce type de compte.';
    }
  }

  String? register({
    required String nom,
    required String email,
    required String password,
    required UserType type,
    String? ecole,
    String? annee,
    String? domaine,
    String? secteur,
    String? ville,
    String? telephone,
    String? nomRecruteur,
  }) {
    if (seedUsers.any((u) => u.email == email)) {
      return 'Cet email est déjà utilisé.';
    }

    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      password: password,
      nom: nom,
      type: type,
      ecole: ecole,
      annee: annee,
      domaine: domaine,
      secteur: secteur,
      ville: ville,
      telephone: telephone,
      nomRecruteur: nomRecruteur,
    );

    seedUsers.add(newUser);

    _currentUser = newUser;
    notifyListeners();

    return null;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  void updateProfile({
    String? nom,
    String? ecole,
    String? annee,
    String? domaine,
    String? description,
    List<String>? competences,
    List<String>? langues,
    String? secteur,
    String? adresse,
    String? ville,
    String? telephone,
    String? siteWeb,
    String? nomRecruteur,
  }) {
    if (_currentUser == null) return;

    _currentUser!.update(
      nom: nom,
      ecole: ecole,
      annee: annee,
      domaine: domaine,
      description: description,
      competences: competences,
      langues: langues,
      secteur: secteur,
      adresse: adresse,
      ville: ville,
      telephone: telephone,
      siteWeb: siteWeb,
      nomRecruteur: nomRecruteur,
    );

    // MET À JOUR list local (dummyUsers)
    final index = seedUsers.indexWhere((u) => u.id == _currentUser!.id);
    if (index != -1) {
      seedUsers[index] = _currentUser!;
    }

    notifyListeners();
  }
}
