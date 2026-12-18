import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/offer.dart';
import 'models/candidature.dart';
import 'providers/auth_provider.dart';
import 'providers/candidature_provider.dart';
import 'providers/offer_provider.dart';
import 'providers/favorite_provider.dart';
import 'providers/application_provider.dart';
import 'screens/auth/welcome_screen.dart';
import 'theme.dart';

const List<Offre> _sampleOffres = [
  Offre(
    id: '1',
    titre: 'Développeur Mobile Flutter',
    entreprise: 'TechCorp',
    ville: 'Casablanca',
    domaine: 'Développement Mobile',
    dureeMois: 4,
    type: 'Stage PFE',
    description:
        'Développement d’une application mobile cross-platform avec Flutter.',
    competences: ['Flutter', 'Dart', 'Git'],
    datePublication: 'Il y a 2j',
  ),
  Offre(
    id: '2',
    titre: 'Data Analyst Junior',
    entreprise: 'DataMind',
    ville: 'Rabat',
    domaine: 'Data & IA',
    dureeMois: 2,
    type: 'Stage d\'été',
    description: 'Analyse de données et création de tableaux de bord.',
    competences: ['Python', 'SQL', 'Pandas'],
    datePublication: 'Il y a 5j',
  ),
];

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => OfferProvider()),
        ChangeNotifierProvider(create: (_) => OffreProvider(_sampleOffres)),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => ApplicationProvider()),
        ChangeNotifierProvider(create: (_) => _seedCandidatures()),
      ],
      child: const MyApp(),
    ),
  );
}

CandidatureProvider _seedCandidatures() {
  final provider = CandidatureProvider();
  final now = DateTime.now();
  DateTime inDays(int days, int hour, int minute) =>
      DateTime(now.year, now.month, now.day + days, hour, minute);

  provider.ajouterCandidature('Awa Diallo', 'Ingénieur QA mobile');
  provider.ajouterCandidature(
    'Koffi Mensah',
    'Ingénieur QA mobile',
    statut: StatutCandidature.acceptee,
  );
  provider.ajouterCandidature(
    'Omar Tahiri',
    'Développeur Flutter',
    statut: StatutCandidature.entretien,
    dateEntretien: inDays(1, 10, 0),
  );
  provider.ajouterCandidature(
    'Imane Chraibi',
    'Data analyst paiements',
    statut: StatutCandidature.entretien,
    dateEntretien: inDays(3, 14, 30),
  );
  provider.ajouterCandidature('Yasmine Benali', 'Développeur Flutter');
  provider.ajouterCandidature('Hamza Idrissi', 'UI/UX Designer');
  provider.ajouterCandidature(
    'Salma Ouali',
    'Data analyst paiements',
    statut: StatutCandidature.refusee,
  );
  return provider;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StageConnect',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const WelcomeScreen(),
    );
  }
}
