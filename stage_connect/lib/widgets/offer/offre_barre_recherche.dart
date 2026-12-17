import 'package:flutter/material.dart';
import '../../theme.dart';

class OffreBarreRecherche extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const OffreBarreRecherche({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Titre, entreprise, ville...',
        hintStyle: const TextStyle(color: AppColors.texteGris),
        prefixIcon: const Icon(Icons.search, color: AppColors.texteGris),
        filled: true,
        fillColor: AppColors.blanc,
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: AppColors.bordure),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: AppColors.orange),
        ),
        suffixIcon: controller.text.isEmpty
            ? null
            : IconButton(
                icon: const Icon(Icons.clear, color: AppColors.texteGris),
                onPressed: onClear,
              ),
      ),
    );
  }
}