import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stage_connect/providers/auth_provider.dart';
import 'package:stage_connect/providers/offre_provider.dart';
import 'package:stage_connect/screens/entreprise/company_offers_screen.dart';

import '../models/candidature.dart';
import '../providers/candidature_provider.dart';
import '../screens/entreprise/candidature_page.dart';
import '../screens/entreprise/company_dashboard_screen.dart';
import '../screens/entreprise/company_profile_screen.dart';
import '../theme.dart';
import '../widgets/common/company_bottom_nav.dart';

class CompanyShell extends StatefulWidget {
  final int initialTab;

  const CompanyShell({super.key, this.initialTab = 0});

  @override
  State<CompanyShell> createState() => _CompanyShellState();
}

class _CompanyShellState extends State<CompanyShell> {
  late int _index = widget.initialTab;

  List<Widget> get _pages => [
    CompanyDashboardScreen(onNavigate: (i) => setState(() => _index = i)),
    const CompanyOffersScreen(),
    const CandidatsPage(),
    const CompanyProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final company = context.watch<AuthProvider>().currentUser;
    final offerProvider = context.watch<OffreProvider>();
    final candidatureProvider = context.watch<CandidatureProvider>();

    final offresActives =
        offerProvider
            .offresParEntreprise(company?.id ?? '')
            .where((o) => o.isActive)
            .toList();

    final newCount = candidatureProvider.nombreParStatutEntreprise(
      offresActives,
      StatutCandidature.envoyee,
    );

    return Scaffold(
      backgroundColor: AppColors.ivory,
      extendBody: true,
      body: _pages[_index],
      bottomNavigationBar: CompanyBottomNav(
        selectedIndex: _index,
        candidatesBadge: newCount,
        onItemSelected: (i) => setState(() => _index = i),
      ),
    );
  }
}
