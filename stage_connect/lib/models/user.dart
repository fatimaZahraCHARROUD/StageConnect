enum UserType { student, entreprise }

class User {
  final String id;
  final String email;
  final String password;
  final String nom;
  final UserType type;

  // Attributs Étudiant
  final String? ecole;
  final String? annee;
  final String? domaine;
  final List<String> competences;
  final List<String> langues;
  final String? description;

  // Attributs Entreprise
  final String? secteur;
  final String? adresse;
  final String? ville;
  final String? telephone;
  final String? siteWeb;
  final String? nomRecruteur;

  User({
    required this.id,
    required this.email,
    required this.password,
    required this.nom,
    required this.type,
    this.ecole,
    this.annee,
    this.domaine,
    this.secteur,
    this.adresse,
    this.ville,
    this.telephone,
    this.siteWeb,
    this.nomRecruteur,
    this.competences = const [], // Liste vide par défaut
    this.langues = const [], // Liste vide par défaut
    this.description,
  });

  bool get isEntreprise => type == UserType.entreprise;
  bool get isStudent => type == UserType.student;

  // Utile pour mettre à jour le profil
  User copyWith({
    String? nom,
    String? ecole,
    String? annee,
    String? domaine,
    String? secteur,
    String? adresse,
    String? ville,
    String? telephone,
    String? siteWeb,
    String? nomRecruteur,
    List<String>? competences,
    List<String>? langues,
    String? description,
  }) {
    return User(
      id: id,
      email: email,
      password: password,
      nom: nom ?? this.nom,
      type: type,
      ecole: ecole ?? this.ecole,
      annee: annee ?? this.annee,
      domaine: domaine ?? this.domaine,
      secteur: secteur ?? this.secteur,
      adresse: adresse ?? this.adresse,
      ville: ville ?? this.ville,
      telephone: telephone ?? this.telephone,
      siteWeb: siteWeb ?? this.siteWeb,
      nomRecruteur: nomRecruteur ?? this.nomRecruteur,
      // On ajoute les nouveaux champs ici :
      competences: competences ?? this.competences,
      langues: langues ?? this.langues,
      description: description ?? this.description,
    );
  }
}
