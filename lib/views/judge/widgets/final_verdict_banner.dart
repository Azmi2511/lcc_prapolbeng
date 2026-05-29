import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/judge_provider.dart';

class FinalVerdictBanner extends StatelessWidget {
  const FinalVerdictBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<JudgeProvider>();

    if (!provider.isApproved && !provider.isRejected) {
      return const SizedBox();
    }

    final accepted = provider.isApproved;
    final color = accepted ? const Color(0xFF10FAD4) : Colors.redAccent;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        border: Border.all(color: color, width: 2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(
            accepted ? Icons.check_circle_outline : Icons.cancel_outlined,
            color: color,
            size: 48,
          ),
          const SizedBox(height: 12),
          Text(
            accepted ? 'JAWABAN DITERIMA' : 'JAWABAN DITOLAK',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: color,
              fontSize: 24,
              fontWeight: FontWeight.w900,
              letterSpacing: 2.0,
            ),
          ),
        ],
      ),
    );
  }
}