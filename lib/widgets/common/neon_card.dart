import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_shadows.dart';

class NeonCard extends StatelessWidget {

  final Widget child;

  final EdgeInsetsGeometry? padding;

  final Color? glowColor;

  final double? width;

  final double? height;

  const NeonCard({
    super.key,
    required this.child,
    this.padding,
    this.glowColor,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: width,

      height: height,

      padding:
          padding ??
          const EdgeInsets.all(16),

      decoration: BoxDecoration(

        color: AppColors.card,

        borderRadius: BorderRadius.circular(
          AppRadius.lg,
        ),

        border: Border.all(
          color:
              glowColor ??
              AppColors.neonGreen,
          width: 1.5,
        ),

        boxShadow:
            glowColor ==
                    AppColors.neonRed
                ? AppShadows.neonRed
                : AppShadows.neonGreen,
      ),

      child: child,
    );
  }
}