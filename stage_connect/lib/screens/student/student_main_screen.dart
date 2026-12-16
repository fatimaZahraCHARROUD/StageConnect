import 'package:flutter/material.dart';
import '../../widgets/custom_bottom_nav.dart';
import 'student_dashboard.dart';
import 'student_profile.dart';
import 'favorites_screen.dart';
import 'applications_tracking_screen.dart';

class StudentMainScreen extends StatefulWidget {
  const StudentMainScreen({super.key});

  @override
  State<StudentMainScreen> createState() => _StudentMainScreenState();
}

class _StudentMainScreenState extends State<StudentMainScreen> {
  int _index = 0;

  // We make this a getter so we can pass the callback to the Dashboard
  List<Widget> get _pages => [
    StudentDashboard(onProfileTap: () => setState(() => _index = 4)),
    const Center(child: Text('Liste des offres (Marwa)')),
    FavoritesScreen(onGoToOffers: () => setState(() => _index = 1)), // ← jdid
    const ApplicationsTrackingScreen(), // ← jdid
    StudentProfile(onBackToHome: () => setState(() => _index = 0)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Very light grey background
      body: _pages[_index],
      bottomNavigationBar: CustomBottomNav(
        selectedIndex: _index,
        onItemSelected: (i) => setState(() => _index = i),
      ),
    );
  }
}
