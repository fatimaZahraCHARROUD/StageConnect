import 'package:flutter/material.dart';
import '../models/user.dart';
import '../data/dummy_data.dart'; // Assure-toi que ce fichier contient bien la liste dummyUsers

class AuthProvider extends ChangeNotifier {
  User? _currentUser;

  // Getter pour récupérer l'utilisateur connecté
  User? get currentUser => _currentUser;

  // Getter pour savoir si quelqu'un est connecté
  bool get isLoggedIn => _currentUser != null;
  bool get isEntreprise => _currentUser?.isEntreprise ?? false;
  bool get isStudent => _currentUser?.isStudent ?? false;

  // ================= LOGIN =================
  String? login(String email, String password, UserType type) {
    final wrongSpace = dummyUsers.any(
      (u) => u.email == email && u.password == password && u.type != type,
    );
    if (wrongSpace) {
      return type == UserType.entreprise
          ? "Ce compte n'est pas un compte entreprise."
          : "Ce compte n'est pas un compte étudiant.";
    }

    try {
      // Cherche un utilisateur qui correspond exactement à l'email, mot de passe ET type
      final user = dummyUsers.firstWhere(
        (u) => u.email == email && u.password == password && u.type == type,
      );

      _currentUser = user;
      notifyListeners();
      return null; // Succès
    } catch (e) {
      return 'Email ou mot de passe incorrect pour ce type de compte.';
    }
  }

  // ================= REGISTER =================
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
    // 1. Vérifier si l'email existe déjà
    if (dummyUsers.any((u) => u.email == email)) {
      return 'Cet email est déjà utilisé.';
    }

    // 2. Créer le nouvel utilisateur avec les attributs spécifiques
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

    // 3. L'ajouter à notre "base de données" locale
    dummyUsers.add(newUser);

    // 4. Connecter automatiquement l'utilisateur après inscription
    _currentUser = newUser;
    notifyListeners();

    return null; // Succès
  }

  // ================= LOGOUT =================
  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  // ================= UPDATE PROFILE =================

  void updateProfile({
    String? nom,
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

    // 1. On crée l'utilisateur mis à jour
    final updatedUser = _currentUser!.copyWith(
      nom: nom,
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

    // 2. On remplace l'utilisateur actuel
    _currentUser = updatedUser;

    // 3. ON MET À JOUR LA BASE DE DONNÉES (dummyUsers)
    final index = dummyUsers.indexWhere((u) => u.id == updatedUser.id);
    if (index != -1) {
      dummyUsers[index] = updatedUser;
    }

    notifyListeners();
  }
}
