import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/buzzer_provider.dart';
import '../../providers/team_provider.dart';
import '../../providers/timer_provider.dart';

import '../../widgets/common/app_scaffold.dart';

import 'widgets/team_identity_card.dart';
import 'widgets/buzzer_state_banner.dart';
import 'widgets/giant_buzzer_section.dart';
import 'widgets/winner_result_card.dart';
import 'widgets/locked_overlay.dart';
import 'widgets/buzzer_background.dart';

class BuzzerView extends StatefulWidget {
  final String teamId;

  const BuzzerView({super.key, required this.teamId});

  @override
  State<BuzzerView> createState() => _BuzzerViewState();
}

class _BuzzerViewState extends State<BuzzerView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<BuzzerProvider>().initialize();
      context.read<TeamProvider>().initialize();
      context.read<TimerProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final buzzer = context.watch<BuzzerProvider>();

    return AppScaffold(
      child: Stack(
        children: [
          const BuzzerBackground(),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Row(
                  children: [
                    const Text(
                      'CERDAS CERMAT PRAMUKA',
                      style: TextStyle(
                        color: Color(0xFFE8A793),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.timer_outlined, color: Color(0xFFE8A793)),
                    const SizedBox(width: 16),
                    const Icon(Icons.account_circle_outlined, color: Color(0xFFE8A793)),
                  ],
                ),
              ),
              const Divider(color: Colors.white10, height: 1),
              Expanded(
                child: SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 32),
                    child: Column(
                      children: [
                        TeamIdentityCard(teamId: widget.teamId),
                        const SizedBox(height: 48),
                        if (!buzzer.isWinner(widget.teamId))
                          GiantBuzzerSection(teamId: widget.teamId),
                        if (buzzer.isWinner(widget.teamId))
                          WinnerResultCard(teamId: widget.teamId),
                        const SizedBox(height: 32),
                        BuzzerStateBanner(teamId: widget.teamId),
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
              ),
            ],
          ),
          if (buzzer.isLocked() && !buzzer.isWinner(widget.teamId))
            const LockedOverlay(),
        ],
      ),
    );
  }
}