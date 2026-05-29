import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/team_provider.dart';
import '../../providers/buzzer_provider.dart';
import '../../providers/timer_provider.dart';

import '../../widgets/common/app_scaffold.dart';

import 'widgets/display_background.dart';
import 'widgets/buzzer_winner_overlay.dart';
import 'widgets/live_timer_section.dart';

class DisplayView extends StatefulWidget {
  const DisplayView({super.key});

  @override
  State<DisplayView> createState() => _DisplayViewState();
}

class _DisplayViewState extends State<DisplayView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<TeamProvider>().initialize();
      context.read<BuzzerProvider>().initialize();
      context.read<TimerProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final buzzerProvider = context.watch<BuzzerProvider>();
    final teamProvider = context.watch<TeamProvider>();
    final teams = teamProvider.activeTeams;

    return AppScaffold(
      child: Stack(
        children: [
          const DisplayBackground(),
          Column(
            children: [
              Container(
                width: double.infinity,
                color: const Color(0xFF1E1B1A),
                padding: const EdgeInsets.symmetric(vertical: 24),
                alignment: Alignment.center,
                child: const Text(
                  'CERDAS CERMAT DIGITAL (CCD) 2026',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2.0,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 48.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const LiveTimerSection(),
                      const SizedBox(height: 60),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          for (int i = 0; i < teams.length; i++) ...[
                            _buildTeamCard(
                              teamName: teams[i].name.toUpperCase(),
                              schoolName: teams[i].schoolName,
                              score: teams[i].totalScore.toString(),
                              accentColor: (i == 1)
                                  ? const Color(0xFFE8A793)
                                  : const Color(0xFFF4D03F),
                            ),
                            if (i < teams.length - 1) const SizedBox(width: 24),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: const BoxDecoration(
                  color: Color(0xFF151312),
                  border: Border(
                    top: BorderSide(color: Colors.white10, width: 1),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.lock_outline,
                      color: Color(0xFFE8A793),
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      buzzerProvider.buzzer.winnerTeamId.isNotEmpty
                          ? 'BUZZER DITEKAN!'
                          : (buzzerProvider.buzzer.isLocked
                                ? 'BUZZER TERKUNCI'
                                : 'MENUNGGU JAWABAN / BUZZER TERBUKA...'),
                      style: const TextStyle(
                        color: Color(0xFFE8A793),
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (buzzerProvider.buzzer.winnerTeamId.isNotEmpty)
            const BuzzerWinnerOverlay(),
        ],
      ),
    );
  }

  Widget _buildTeamCard({
    required String teamName,
    required String schoolName,
    required String score,
    required Color accentColor,
  }) {
    return Expanded(
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          color: const Color(0xFF252221),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Container(
              width: 5,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    teamName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    schoolName,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.grey[400], fontSize: 11),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    score,
                    style: TextStyle(
                      color: accentColor,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
