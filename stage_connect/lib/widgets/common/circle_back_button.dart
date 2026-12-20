import 'package:flutter/material.dart';

import '../../theme.dart';

class CircleBackButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const CircleBackButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.backButton,
      height: AppSizes.backButton,
      decoration: const BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
        boxShadow: AppShadows.soft,
      ),
      child: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.ink),
        onPressed: onPressed ?? () => Navigator.maybePop(context),
      ),
    );
  }
}
