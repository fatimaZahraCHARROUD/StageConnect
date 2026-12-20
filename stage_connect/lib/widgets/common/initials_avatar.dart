import 'package:flutter/material.dart';

import '../../theme.dart';

String initialsOf(String name) {
  final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
  return parts.take(2).map((p) => p[0].toUpperCase()).join();
}

class InitialsAvatar extends StatelessWidget {
  final String name;
  final double size;
  final Color backgroundColor;
  final Color textColor;

  const InitialsAvatar({
    super.key,
    required this.name,
    this.size = 48,
    this.backgroundColor = AppColors.white,
    this.textColor = AppColors.coral,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: backgroundColor, shape: BoxShape.circle),
      child: Text(
        initialsOf(name),
        style: AppTextStyles.label.copyWith(
          color: textColor,
          fontSize: size * 0.36,
          fontWeight: AppFonts.bold,
        ),
      ),
    );
  }
}
