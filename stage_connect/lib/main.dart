import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/welcome_screen.dart';
import './providers/candidature_provider.dart';
import './models/candidature.dart';
import './screens/enterprise/candidature_page.dart';
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(
          create: (_) {
            final provider = CandidatureProvider();
            // Quelques données d'exemple pour tester la page
            provider.ajouterCandidature('Awa Diallo', 'Ingénieur QA mobile');
            provider.ajouterCandidature('Koffi Mensah', 'Ingénieur QA mobile');
            provider.changerStatut('2', StatutCandidature.acceptee);
            return provider;
          },
        ),
        // Les autres providers viendront de l'équipe (offer, application)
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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const CandidatsPage(poste:'Ingénieur QA mobile'),
      routes: {
        //'/': (_) => const LoginScreen(),
      },
    );
  }
}










































































