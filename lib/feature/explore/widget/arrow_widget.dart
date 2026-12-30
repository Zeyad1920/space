import 'package:flutter/material.dart';
import 'package:space_assim/core/styles/app_color.dart';

class ArrowWidget extends StatelessWidget {
  const ArrowWidget({
    super.key,
    required this.icon,
    this.onPressed,
  });

  final IconData icon;
  final VoidCallback? onPressed; // null = disabled

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        backgroundColor: AppColors.redColor,
        foregroundColor: AppColors.whiteColor,
        disabledBackgroundColor: AppColors.redColor.withOpacity(0.4),
        disabledForegroundColor: Colors.white54,
      ),
    );
  }
}