import 'package:flutter/material.dart';
import 'package:stage_connect/screens/student/applications_tracking_screen.dart';
import 'package:stage_connect/screens/student/favorites_screen.dart';
import 'package:stage_connect/screens/student/offres_screen.dart';
import 'package:stage_connect/screens/student/student_dashboard.dart';
import 'package:stage_connect/screens/student/student_profile.dart';
import 'package:stage_connect/theme.dart';
import '../widgets/common/custom_bottom_nav.dart';

class StudentShell extends StatefulWidget {
  const StudentShell({super.key});

  @override
  State<StudentShell> createState() => _StudentShellState();
}

class _StudentShellState extends State<StudentShell> {
  int _index = 0;

  List<Widget> get _pages => [
    StudentDashboard(onProfileTap: () => setState(() => _index = 4)),
    const OffresScreen(),
    FavoritesScreen(onGoToOffers: () => setState(() => _index = 1)),
    const ApplicationsTrackingScreen(),
    StudentProfileScreen( onBackToHome: () => setState(() => _index = 0),
),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      extendBody: true,
      body: _pages[_index],
      bottomNavigationBar: CustomBottomNav(
        selectedIndex: _index,
        onItemSelected: (i) => setState(() => _index = i),
      ),
    );
  }
}
