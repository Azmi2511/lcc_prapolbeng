import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../providers/buzzer_provider.dart';
import '../../../providers/timer_provider.dart';

class GiantBuzzerSection extends StatelessWidget {
  final String teamId;

  const GiantBuzzerSection({super.key, required this.teamId});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BuzzerProvider>();
    final timeProvider = context.watch<TimerProvider>();
    final isEnabled = provider.canPress();

    return GestureDetector(
      onTap: () async {
        if (!isEnabled) return;

        HapticFeedback.heavyImpact();
        final success = await provider.pressBuzzer(teamId);

        if (success) {
          HapticFeedback.vibrate();
          if (context.mounted) {
            await timeProvider.pauseTimer();
          }
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        height: 320,
        decoration: BoxDecoration(
          color: isEnabled
              ? const Color(0xFF0E5A44).withOpacity(0.3)
              : Colors.transparent,
          border: Border.all(
            color: isEnabled ? const Color(0xFF10FAD4) : Colors.white12,
            width: 3,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: isEnabled
              ? [
                  BoxShadow(
                    color: const Color(0xFF10FAD4).withOpacity(0.2),
                    blurRadius: 40,
                    spreadRadius: 5,
                  ),
                ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.notifications_active_outlined,
              size: 80,
              color: isEnabled ? const Color(0xFF10FAD4) : Colors.white38,
            ),
            const SizedBox(height: 24),
            Text(
              'TEKAN\nBUZZER!',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isEnabled ? const Color(0xFF10FAD4) : Colors.white38,
                fontSize: 28,
                fontWeight: FontWeight.w900,
                letterSpacing: 3.0,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
