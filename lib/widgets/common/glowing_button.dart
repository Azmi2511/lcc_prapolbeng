import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';

class GlowingButton
    extends StatelessWidget {

  final String text;

  final VoidCallback? onPressed;

  final Color color;

  final double height;

  final double width;

  final IconData? icon;

  const GlowingButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color = AppColors.neonGreen,
    this.height = 56,
    this.width = double.infinity,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {

    return AnimatedContainer(

      duration:
          const Duration(milliseconds: 300),

      width: width,

      height: height,

      decoration: BoxDecoration(

        borderRadius: BorderRadius.circular(
          AppRadius.md,
        ),

        color: color,

        boxShadow: [

          BoxShadow(
            color: color.withOpacity(0.6),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),

      child: Material(

        color: Colors.transparent,

        child: InkWell(

          borderRadius:
              BorderRadius.circular(
            AppRadius.md,
          ),

          onTap: onPressed,

          child: Center(

            child: Row(

              mainAxisSize:
                  MainAxisSize.min,

              children: [

                if (icon != null)
                  Icon(
                    icon,
                    color: Colors.black,
                  ),

                if (icon != null)
                  const SizedBox(width: 8),

                Text(
                  text,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}