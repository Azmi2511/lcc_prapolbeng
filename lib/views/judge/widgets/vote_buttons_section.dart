import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/judge_provider.dart';
import '../../../providers/buzzer_provider.dart';

class VoteButtonsSection extends StatelessWidget {
  final String judgeId;

  const VoteButtonsSection({
    super.key,
    required this.judgeId,
  });

  @override
  Widget build(BuildContext context) {
    final judge = context.watch<JudgeProvider>();
    final buzzer = context.watch<BuzzerProvider>();
    final teamId = buzzer.buzzer.winnerTeamId;
    final alreadyVoted = judge.hasJudgeVoted(judgeId);
    final isEnabled = !alreadyVoted && teamId.isNotEmpty;

    return Column(
      children: [
        _buildVoteButton(
          title: 'BENAR',
          icon: Icons.check_circle_rounded,
          baseColor: const Color(0xFF0E5A44),
          accentColor: const Color(0xFF10FAD4),
          isEnabled: isEnabled,
          onTap: () {
            judge.submitVote(
              judgeId: judgeId,
              teamId: teamId,
              correct: true,
            );
          },
        ),
        const SizedBox(height: 24),
        _buildVoteButton(
          title: 'SALAH',
          icon: Icons.cancel_rounded,
          baseColor: const Color(0xFF8B0000),
          accentColor: const Color(0xFFFF8A80),
          isEnabled: isEnabled,
          onTap: () {
            judge.submitVote(
              judgeId: judgeId,
              teamId: teamId,
              correct: false,
            );
          },
        ),
      ],
    );
  }

  Widget _buildVoteButton({
    required String title,
    required IconData icon,
    required Color baseColor,
    required Color accentColor,
    required bool isEnabled,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isEnabled ? onTap : null,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          height: 180,
          decoration: BoxDecoration(
            color: isEnabled ? baseColor : baseColor.withOpacity(0.3),
            borderRadius: BorderRadius.circular(16),
            border: Border(
              bottom: BorderSide(
                color: isEnabled ? accentColor : accentColor.withOpacity(0.3),
                width: 6,
              ),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 64,
                color: isEnabled ? accentColor : accentColor.withOpacity(0.3),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: TextStyle(
                  color: isEnabled ? accentColor : accentColor.withOpacity(0.3),
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 3.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}