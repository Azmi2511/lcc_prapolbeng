import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/buzzer_provider.dart';
import '../../../providers/team_provider.dart';

class BuzzerWinnerOverlay
    extends StatelessWidget {

  const BuzzerWinnerOverlay({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final buzzer =
        context.watch<BuzzerProvider>();

    final teams =
        context.watch<TeamProvider>();

    final winner =
        teams.getTeamById(
      buzzer.buzzer.winnerTeamId,
    );

    if (winner == null) {
      return const SizedBox();
    }

    return Container(

      color: Colors.black87,

      child: Center(

        child: AnimatedContainer(

          duration:
              const Duration(milliseconds: 500),

          padding:
              const EdgeInsets.symmetric(
            horizontal: 48,
            vertical: 36,
          ),

          decoration: BoxDecoration(

            color: Colors.greenAccent,

            borderRadius:
                BorderRadius.circular(32),

            boxShadow: [

              BoxShadow(
                color: Colors.greenAccent
                    .withOpacity(0.8),
                blurRadius: 60,
                spreadRadius: 8,
              ),
            ],
          ),

          child: Column(

            mainAxisSize:
                MainAxisSize.min,

            children: [

              const Text(
                '🚨',
                style: TextStyle(
                  fontSize: 100,
                ),
              ),

              const SizedBox(height: 16),

              Text(
                '${winner.name}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 64,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}