import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/buzzer_provider.dart';
import '../../../providers/team_provider.dart';

class ActiveTeamPanel extends StatelessWidget {
  const ActiveTeamPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final buzzer = context.watch<BuzzerProvider>();
    final teams = context.watch<TeamProvider>();
    final activeTeam = teams.getTeamById(buzzer.buzzer.winnerTeamId);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF2D2827),
        border: Border.all(color: Colors.white12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          const Text(
            'MENILAI REGU',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 2.0,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            activeTeam?.name.toUpperCase() ?? '-',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: activeTeam != null ? const Color(0xFFE8A793) : Colors.white38,
              fontSize: 36,
              fontWeight: FontWeight.w900,
              letterSpacing: 2.0,
            ),
          ),
        ],
      ),
    );
  }
}