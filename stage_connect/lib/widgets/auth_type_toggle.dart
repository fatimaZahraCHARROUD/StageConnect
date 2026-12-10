import 'package:flutter/material.dart';
import '../models/user.dart';

class AuthTypeToggle extends StatelessWidget {
  final UserType selectedType;
  final ValueChanged<UserType> onChanged;

  const AuthTypeToggle({
    super.key,
    required this.selectedType,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildToggleItem(
              title: 'Étudiant',
              icon: Icons.school,
              type: UserType.student,
            ),
          ),
          Expanded(
            child: _buildToggleItem(
              title: 'Entreprise',
              icon: Icons.business,
              type: UserType.entreprise,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleItem({required String title, required IconData icon, required UserType type}) {
    final isSelected = selectedType == type;
    return GestureDetector(
      onTap: () => onChanged(type),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1E1E1E) : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? Colors.white : Colors.grey, size: 16),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}