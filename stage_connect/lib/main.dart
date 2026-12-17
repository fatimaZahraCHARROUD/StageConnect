import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/offer.dart';
import 'providers/auth_provider.dart';
import 'providers/candidature_provider.dart';
import 'providers/offer_provider.dart';
import 'screens/auth/welcome_screen.dart';
import 'theme.dart';
import 'models/candidature.dart';

const List<Offre> _sampleOffres = [
  Offre(
    id: '1',
    titre: 'Développeur Mobile Flutter',
    entreprise: 'TechCorp',
    ville: 'Casablanca',
    domaine: 'Développement Mobile',
    dureeMois: 4,
    type: 'Stage PFE',
    description: 'Développement d’une application mobile cross-platform avec Flutter.',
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
        ChangeNotifierProvider(
          create: (_) {
            final provider = CandidatureProvider();
            provider.ajouterCandidature('Awa Diallo', 'Ingénieur QA mobile');
            provider.ajouterCandidature('Koffi Mensah', 'Ingénieur QA mobile');
            provider.changerStatut('2', StatutCandidature.acceptee);
            return provider;
          },
        ),
        ChangeNotifierProvider(
          create: (_) => OffreProvider(_sampleOffres),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StageConnect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.orange),
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
    );
  }
}