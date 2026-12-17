import 'package:flutter/material.dart';

import '../theme.dart';

class FieldLabel extends StatelessWidget {
  final String text;

  const FieldLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.xs,
        bottom: AppSpacing.sm,
      ),
      child: Text(text, style: AppTextStyles.label),
    );
  }
}

class AppTextField extends StatefulWidget {
  final String label;
  final String? hint;
  final IconData? icon;
  final TextEditingController? controller;
  final String? initialValue;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool isPassword;
  final bool readOnly;
  final int maxLines;

  const AppTextField({
    super.key,
    required this.label,
    this.hint,
    this.icon,
    this.controller,
    this.initialValue,
    this.validator,
    this.keyboardType,
    this.isPassword = false,
    this.readOnly = false,
    this.maxLines = 1,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(widget.label),
        Container(
          decoration: const BoxDecoration(
            borderRadius: AppRadius.fieldBR,
            boxShadow: AppShadows.soft,
          ),
          child: TextFormField(
            controller: widget.controller,
            initialValue: widget.initialValue,
            validator: widget.validator,
            keyboardType: widget.keyboardType,
            obscureText: widget.isPassword && _obscure,
            readOnly: widget.readOnly,
            maxLines: widget.isPassword ? 1 : widget.maxLines,
            style:
                widget.readOnly
                    ? AppTextStyles.body.copyWith(color: AppColors.slate)
                    : AppTextStyles.body,
            decoration: InputDecoration(
              hintText: widget.hint,
              prefixIcon:
                  widget.icon == null
                      ? null
                      : Icon(widget.icon, color: AppColors.slate),
              suffixIcon:
                  widget.isPassword
                      ? IconButton(
                        icon: Icon(
                          _obscure
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppColors.slate,
                        ),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      )
                      : null,
            ),
          ),
        ),
      ],
    );
  }
}

class AppDropdownField extends StatelessWidget {
  final String label;
  final String hint;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final String? Function(String?)? validator;

  const AppDropdownField({
    super.key,
    required this.label,
    required this.items,
    required this.onChanged,
    this.hint = 'Choisir',
    this.value,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label),
        Container(
          decoration: const BoxDecoration(
            borderRadius: AppRadius.fieldBR,
            boxShadow: AppShadows.soft,
          ),
          child: DropdownButtonFormField<String>(
            initialValue: value,
            isExpanded: true,
            icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.slate),
            style: AppTextStyles.body,
            borderRadius: AppRadius.fieldBR,
            dropdownColor: AppColors.white,
            hint: Text(
              hint,
              style: AppTextStyles.body.copyWith(color: AppColors.slate),
            ),
            items:
                items
                    .map(
                      (item) =>
                          DropdownMenuItem(value: item, child: Text(item)),
                    )
                    .toList(),
            onChanged: onChanged,
            validator: validator,
          ),
        ),
      ],
    );
  }
}
