import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/judge_provider.dart';

class RealtimeVoteStatus extends StatelessWidget {
  const RealtimeVoteStatus({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<JudgeProvider>();

    if (provider.correctCount == 0 && provider.wrongCount == 0) {
      return const SizedBox();
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF231F1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          const Text(
            'LIVE VOTING STATUS',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              letterSpacing: 2.0,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _voteIndicator('BENAR', provider.correctCount, const Color(0xFF0E5A44), const Color(0xFF10FAD4)),
              _voteIndicator('SALAH', provider.wrongCount, const Color(0xFF5A0E0E), Colors.redAccent),
            ],
          ),
        ],
      ),
    );
  }

  Widget _voteIndicator(String title, int count, Color bgColor, Color accentColor) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: bgColor,
            shape: BoxShape.circle,
            border: Border.all(color: accentColor, width: 3),
          ),
          alignment: Alignment.center,
          child: Text(
            '$count',
            style: TextStyle(
              color: accentColor,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: TextStyle(
            color: accentColor,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }
}