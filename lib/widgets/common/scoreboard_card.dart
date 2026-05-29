import 'package:flutter/material.dart';

import '../../models/team_model.dart';

import '../../core/constants/app_text_styles.dart';

import '../common/neon_card.dart';

class ScoreboardCard
    extends StatelessWidget {

  final TeamModel team;

  final int rank;

  const ScoreboardCard({
    super.key,
    required this.team,
    required this.rank,
  });

  @override
  Widget build(BuildContext context) {

    return NeonCard(

      child: Row(

        children: [

          Text(
            '#$rank',
            style:
                AppTextStyles.scoreboard,
          ),

          const SizedBox(width: 24),

          Expanded(

            child: Text(
              team.name,
              style:
                  AppTextStyles.teamName,
            ),
          ),

          Text(
            '${team.totalScore}',
            style:
                AppTextStyles.score,
          ),
        ],
      ),
    );
  }
}