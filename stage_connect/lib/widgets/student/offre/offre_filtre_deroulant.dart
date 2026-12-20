import 'package:flutter/material.dart';
import '../../../theme.dart';

class OffreFiltreDeroulant extends StatelessWidget {
  final String label;
  final List<String> items;
  final String value;
  final ValueChanged<String?> onChanged;
  final bool black;

  const OffreFiltreDeroulant({
    super.key,
    required this.label,
    required this.items,
    required this.value,
    required this.onChanged,
    this.black = false,
  });

  @override
  Widget build(BuildContext context) {
    final bg = black ? AppColors.ink : AppColors.white;
    final fg = black ? AppColors.white : AppColors.ink;
    final border = black ? AppColors.ink : AppColors.border;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.fieldBR,
        border: Border.all(color: border),
      ),
      child: DropdownButton<String>(
        value: value,
        isExpanded: true,
        underline: const SizedBox.shrink(),
        icon: Icon(Icons.keyboard_arrow_down, color: fg),
        // Style du bouton fermé (la valeur affichée)
        style: AppTextStyles.label.copyWith(color: fg),
        selectedItemBuilder: (context) {
          return items
              .map(
                (item) => Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    item,
                    style: AppTextStyles.label.copyWith(color: fg),
                  ),
                ),
              )
              .toList();
        },
        dropdownColor: AppColors.white,
        borderRadius: AppRadius.fieldBR,
        items: items
            .map(
              (item) => DropdownMenuItem(
                value: item,
                child: Text(
                  item,
                  style: AppTextStyles.body.copyWith(color: AppColors.ink),
                ),
              ),
            )
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}