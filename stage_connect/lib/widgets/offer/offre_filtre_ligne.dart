import 'package:flutter/material.dart';
import '../../theme.dart';

class OffreFiltreLigne extends StatelessWidget {
  final List<String> items;
  final String selectedItem;
  final ValueChanged<String> onSelected;

  const OffreFiltreLigne({
    super.key,
    required this.items,
    required this.selectedItem,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final item in items) ...[
            GestureDetector(
              onTap: () => onSelected(item),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: selectedItem == item ? AppColors.orange : AppColors.blanc,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: selectedItem == item
                        ? AppColors.orange
                        : AppColors.bordure,
                  ),
                ),
                child: Text(
                  item,
                  style: TextStyle(
                    color: selectedItem == item
                        ? AppColors.blanc
                        : AppColors.texte,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}