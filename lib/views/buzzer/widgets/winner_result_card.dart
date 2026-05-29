import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/team_provider.dart';

class WinnerResultCard extends StatelessWidget {
  final String teamId;

  const WinnerResultCard({
    super.key,
    required this.teamId,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TeamProvider>();
    final team = provider.getTeamById(teamId);

    if (team == null) {
      return const SizedBox();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFFF4D03F).withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF4D03F), width: 2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF4D03F).withOpacity(0.1),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.emoji_events_rounded,
            size: 80,
            color: Color(0xFFF4D03F),
          ),
          const SizedBox(height: 24),
          Text(
            '${team.name}\nBERHASIL MEREBUT!',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFFF4D03F),
              fontWeight: FontWeight.w900,
              fontSize: 24,
              letterSpacing: 1.5,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}