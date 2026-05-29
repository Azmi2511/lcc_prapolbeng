import 'package:flutter/material.dart';

class LockedOverlay extends StatelessWidget {
  const LockedOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF151312).withOpacity(0.90),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.lock_outline_rounded,
              size: 80,
              color: Colors.white38,
            ),
            SizedBox(height: 24),
            Text(
              'BUZZER\nTERKUNCI',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                color: Colors.white38,
                letterSpacing: 4.0,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}