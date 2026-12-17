import 'package:flutter/material.dart';
import '../style_guide.dart';

/// CTA pilule 64 px (corail ou encre).
class SCButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool dark;
  final bool loading;

  const SCButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.dark = false,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 64,
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: dark ? SC.encre : SC.corail,
          disabledBackgroundColor: SC.ardoise,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          shape: const StadiumBorder(),
        ),
        child:
            loading
                ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: SC.blanc,
                    strokeWidth: 2.5,
                  ),
                )
                : Text(
                  label,
                  style: const TextStyle(
                    color: SC.blanc,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
      ),
    );
  }
}

/// Badge pilule (statuts, type de stage...).
class SCBadge extends StatelessWidget {
  final String text;
  final Color color;

  const SCBadge({super.key, required this.text, this.color = SC.corail});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(SC.rPilule),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Bouton retour rond.
class SCBackButton extends StatelessWidget {
  final VoidCallback? onTap;
  const SCBackButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.maybePop(context),
      child: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          color: SC.blanc,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.arrow_back, color: SC.encre, size: 20),
      ),
    );
  }
}

/// Champ de saisie (radius 20, fond blanc).
class SCField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hint;
  final IconData? icon;
  final int maxLines;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const SCField({
    super.key,
    required this.label,
    required this.controller,
    required this.hint,
    this.icon,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: SC.libelle),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          validator: validator,
          style: SC.texte,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: SC.ardoise, fontSize: 14),
            prefixIcon:
                icon == null ? null : Icon(icon, color: SC.ardoise, size: 20),
            filled: true,
            fillColor: SC.blanc,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 18,
              horizontal: 20,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(SC.rChamp),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(SC.rChamp),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(SC.rChamp),
              borderSide: const BorderSide(color: SC.corail, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(SC.rChamp),
              borderSide: const BorderSide(color: SC.erreur, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(SC.rChamp),
              borderSide: const BorderSide(color: SC.erreur, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}

/// État vide réutilisable.
class SCEmptyState extends StatelessWidget {
  final IconData icon;
  final String titre;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SCEmptyState({
    super.key,
    required this.icon,
    required this.titre,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(SC.margeEcran),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: const BoxDecoration(
                color: SC.pechePale,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 50, color: SC.corail),
            ),
            const SizedBox(height: 24),
            Text(titre, style: SC.sousTitre, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(message, style: SC.aide, textAlign: TextAlign.center),
            if (actionLabel != null) ...[
              const SizedBox(height: 24),
              SCButton(label: actionLabel!, onPressed: onAction),
            ],
          ],
        ),
      ),
    );
  }
}
