import 'package:flutter/material.dart';

import '../../../models/team_model.dart';

import '../../../core/constants/app_colors.dart';

class AnimatedTeamCard
    extends StatelessWidget {

  final TeamModel team;

  final int rank;

  const AnimatedTeamCard({
    super.key,
    required this.team,
    required this.rank,
  });

  @override
  Widget build(BuildContext context) {

    return AnimatedContainer(

      duration:
          const Duration(milliseconds: 500),

      padding:
          const EdgeInsets.all(28),

      decoration: BoxDecoration(

        color: AppColors.card,

        borderRadius:
            BorderRadius.circular(28),

        border: Border.all(
          color:
              rank == 1
                  ? Colors.amber
                  : AppColors.neonGreen,
          width: 2,
        ),

        boxShadow: [

          BoxShadow(
            color:
                rank == 1
                    ? Colors.amber
                        .withOpacity(0.5)
                    : AppColors.neonGreen
                        .withOpacity(0.4),

            blurRadius: 30,

            spreadRadius: 2,
          ),
        ],
      ),

      child: Row(

        children: [

          Container(

            width: 90,

            height: 90,

            decoration: BoxDecoration(

              shape: BoxShape.circle,

              color:
                  rank == 1
                      ? Colors.amber
                      : AppColors.neonGreen,
            ),

            child: Center(

              child: Text(
                '$rank',
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 42,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(width: 32),

          Expanded(

            child: Text(
              team.name,
              style: const TextStyle(
                fontSize: 42,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),

          Text(
            '${team.totalScore}',
            style: const TextStyle(
              fontSize: 56,
              fontWeight:
                  FontWeight.bold,
              color: Colors.amber,
            ),
          ),
        ],
      ),
    );
  }
}