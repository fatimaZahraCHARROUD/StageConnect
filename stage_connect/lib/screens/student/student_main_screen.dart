import 'package:flutter/material.dart';
import '../../widgets/custom_bottom_nav.dart';
import 'offres_screen.dart';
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

  List<Widget> get _pages => [
    StudentDashboard(onProfileTap: () => setState(() => _index = 4)),
    const OffresScreen(),
    FavoritesScreen(onGoToOffers: () => setState(() => _index = 1)),
    const ApplicationsTrackingScreen(),
    StudentProfile(onBackToHome: () => setState(() => _index = 0)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: _pages[_index],
      bottomNavigationBar: CustomBottomNav(
        selectedIndex: _index,
        onItemSelected: (i) => setState(() => _index = i),
      ),
    );
  }
}