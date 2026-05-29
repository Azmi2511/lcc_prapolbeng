import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/buzzer_provider.dart';

class BuzzerStateBanner extends StatelessWidget {
  final String teamId;

  const BuzzerStateBanner({
    super.key,
    required this.teamId,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BuzzerProvider>();

    String text = 'MENUNGGU';
    Color color = Colors.grey;
    Color bgColor = Colors.grey.withOpacity(0.1);

    if (provider.canPress()) {
      text = 'AKTIF';
      color = const Color(0xFF10FAD4);
      bgColor = const Color(0xFF0E5A44);
    } else if (provider.isWinner(teamId)) {
      text = 'MENANG';
      color = const Color(0xFFF4D03F);
      bgColor = const Color(0xFFF4D03F).withOpacity(0.2);
    } else if (provider.isLocked() && !provider.isWinner(teamId)) {
      text = 'TERKUNCI';
      color = Colors.redAccent;
      bgColor = Colors.redAccent.withOpacity(0.2);
    }

    return Column(
      children: [
        const Text(
          'STATUS SAAT INI',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.withOpacity(0.5)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.circle, size: 12, color: color),
                  const SizedBox(width: 12),
                  Text(
                    text,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white24),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text(
              'Toggle State',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}