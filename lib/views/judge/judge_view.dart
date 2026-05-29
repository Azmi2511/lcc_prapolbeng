import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/judge_provider.dart';
import '../../providers/buzzer_provider.dart';
import '../../providers/team_provider.dart';

import '../../widgets/common/app_scaffold.dart';

import 'widgets/judge_identity_card.dart';
import 'widgets/active_team_panel.dart';
import 'widgets/vote_buttons_section.dart';
import 'widgets/realtime_vote_status.dart';
import 'widgets/final_verdict_banner.dart';
import 'widgets/vote_locked_overlay.dart';

class JudgeView extends StatefulWidget {
  final String judgeId;

  const JudgeView({super.key, required this.judgeId});

  @override
  State<JudgeView> createState() => _JudgeViewState();
}

class _JudgeViewState extends State<JudgeView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<JudgeProvider>().initialize();
      context.read<BuzzerProvider>().initialize();
      context.read<TeamProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final judge = context.watch<JudgeProvider>();
    final buzzer = context.watch<BuzzerProvider>();
    final teamId = buzzer.buzzer.winnerTeamId;

    return AppScaffold(
      child: Stack(
        children: [
          Container(color: const Color(0xFF151312)),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Row(
                  children: [
                    const Icon(Icons.gavel_rounded, color: Color(0xFFE8A793)),
                    const SizedBox(width: 12),
                    const Text(
                      'CERDAS CERMAT\nPRAMUKA',
                      style: TextStyle(
                        color: Color(0xFFE8A793),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        height: 1.2,
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.timer_outlined, color: Colors.white70),
                    const SizedBox(width: 16),
                    const Icon(Icons.account_circle_outlined, color: Colors.white70),
                  ],
                ),
              ),
              const Divider(color: Colors.white10, height: 1),
              Expanded(
                child: SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFF231F1E),
                            borderRadius: BorderRadius.circular(12),
                            border: const Border(
                              left: BorderSide(color: Color(0xFFE8A793), width: 6),
                            ),
                          ),
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            children: [
                              JudgeIdentityCard(judgeId: widget.judgeId),
                              const SizedBox(height: 20),
                              const ActiveTeamPanel(),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        VoteButtonsSection(judgeId: widget.judgeId),
                        const SizedBox(height: 24),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E1B1A),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.compare_arrows_rounded, color: Colors.white54),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  teamId.isEmpty
                                      ? 'Status: Menunggu Jawaban...'
                                      : 'Status: Menunggu Keputusan Juri...',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        const RealtimeVoteStatus(),
                        const SizedBox(height: 24),
                        const FinalVerdictBanner(),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.only(top: 16, bottom: 32, left: 16, right: 16),
                decoration: const BoxDecoration(
                  color: Color(0xFF2A2625),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildNavItem(Icons.notifications_none_rounded, 'Buzzer', false),
                    _buildNavItem(Icons.gavel_rounded, 'PENILAIAN', true),
                    _buildNavItem(Icons.emoji_events_outlined, 'SCORES', false),
                  ],
                ),
              ),
            ],
          ),
          if (judge.hasJudgeVoted(widget.judgeId)) const VoteLockedOverlay(),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFE8A793) : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? Colors.black : Colors.white54,
            size: 28,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.black : Colors.white54,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
        ],
      ),
    );
  }
}