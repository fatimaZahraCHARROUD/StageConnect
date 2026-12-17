import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/favorite_provider.dart';
import 'providers/application_provider.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/welcome_screen.dart';
import './providers/candidature_provider.dart';
import './models/candidature.dart';
import 'theme.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ChangeNotifierProvider(create: (_) => ApplicationProvider()),
        ChangeNotifierProvider(create: (_) => _seedCandidatures()),
        // Les autres providers viendront de l'équipe (offer, application)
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
