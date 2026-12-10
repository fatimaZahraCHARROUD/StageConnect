import 'package:flutter/material.dart';

class CustomBottomNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const CustomBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = Colors.deepOrange.shade300;

    return Container(
      height: 75,
      margin: const EdgeInsets.fromLTRB(
        16,
        0,
        16,
        16,
      ), // Floats slightly above the bottom
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildNavItem(Icons.home_outlined, 'Accueil', 0),
          _buildNavItem(Icons.work_outline, 'Offres', 1),
          _buildNavItem(
            Icons.favorite_border,
            'Favoris',
            2,
          ), // Now a normal small icon
          _buildNavItem(Icons.description_outlined, 'Suivi', 3),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = selectedIndex == index;

    return GestureDetector(
      behavior: HitTestBehavior.opaque, // Makes the whole area clickable
      onTap: () => onItemSelected(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            // If selected, make it solid orange, otherwise grey
            color:
                isSelected ? Colors.deepOrange.shade300 : Colors.grey.shade500,
            size: 26,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.black : Colors.grey.shade500,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              fontSize: 12,
            ),
          ),
          // Small underline for the active tab
          Container(
            margin: const EdgeInsets.only(top: 2),
            height: 3,
            width: 20,
            decoration: BoxDecoration(
              color:
                  isSelected ? Colors.deepOrange.shade300 : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}
