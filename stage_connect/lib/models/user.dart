enum UserType { student, entreprise }

class User {
  String id;
  String email;
  String password;
  String nom;
  UserType type;

  // Étudiant
  String? ecole;
  String? annee;
  String? domaine;
  List<String> competences;
  List<String> langues;

  // Entreprise
  String? secteur;
  String? adresse;
  String? ville;
  String? telephone;
  String? siteWeb;
  String? nomRecruteur;

  // Commun
  String? description;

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
    this.competences = const [],
    this.langues = const [],
    this.description,
  });

  bool get isEntreprise => type == UserType.entreprise;
  bool get isStudent => type == UserType.student;

  void update({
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
    this.nom = nom ?? this.nom;
    this.ecole = ecole ?? this.ecole;
    this.annee = annee ?? this.annee;
    this.domaine = domaine ?? this.domaine;
    this.description = description ?? this.description;
    this.competences = competences ?? this.competences;
    this.langues = langues ?? this.langues;
    this.secteur = secteur ?? this.secteur;
    this.adresse = adresse ?? this.adresse;
    this.ville = ville ?? this.ville;
    this.telephone = telephone ?? this.telephone;
    this.siteWeb = siteWeb ?? this.siteWeb;
    this.nomRecruteur = nomRecruteur ?? this.nomRecruteur;
  }
}
