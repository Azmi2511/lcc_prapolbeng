import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/timer_provider.dart';

class LiveTimerSection extends StatelessWidget {
  const LiveTimerSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TimerProvider>();
    
    final int totalSeconds = provider.timer.remainingSeconds;
    final int minutes = totalSeconds ~/ 60;
    final int seconds = totalSeconds % 60;
    final String formattedTime = 
        '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

    Color timerColor = const Color(0xFF10FAD4);
    if (provider.isDanger()) {
      timerColor = Colors.redAccent;
    } else if (provider.isWarning()) {
      timerColor = Colors.orangeAccent;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'SISA WAKTU',
          style: TextStyle(
            color: Color(0xFFD38E70),
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          formattedTime,
          style: TextStyle(
            color: timerColor,
            fontSize: 130,
            fontWeight: FontWeight.bold,
            height: 1.1,
            shadows: [
              Shadow(
                blurRadius: 30.0,
                color: timerColor.withOpacity(0.6),
                offset: const Offset(0, 0),
              ),
            ],
          ),
        ),
      ],
    );
  }
}