import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/team_provider.dart';
import '../../../providers/round_provider.dart';

class LiveStatusPanel extends StatefulWidget {
  const LiveStatusPanel({super.key});

  @override
  State<LiveStatusPanel> createState() => _LiveStatusPanelState();
}

class _LiveStatusPanelState extends State<LiveStatusPanel> {
  final Map<String, TextEditingController> _controllers = {};

  TextEditingController _getController(String teamId) {
    if (!_controllers.containsKey(teamId)) {
      _controllers[teamId] = TextEditingController();
    }

    return _controllers[teamId]!;
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TeamProvider>();

    final roundProvider = context.watch<RoundProvider>();

    final activeRound = roundProvider.activeRound;

    final width = MediaQuery.of(context).size.width;

    final compact = width < 1450;

    final mobile = width < 900;

    return Container(
      width: double.infinity,

      padding: EdgeInsets.all(compact ? 18 : 24),

      decoration: BoxDecoration(
        color: const Color(0xFF1E1B1A),

        borderRadius: BorderRadius.circular(12),

        border: Border.all(color: Colors.white10),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          mobile
              ? _mobileHeader(compact, activeRound, roundProvider)
              : _desktopHeader(compact, activeRound, roundProvider),

          SizedBox(height: compact ? 16 : 24),

          Expanded(
            child: ListView.separated(
              itemCount: provider.activeTeams.length,

              separatorBuilder: (_, __) => SizedBox(height: compact ? 10 : 14),

              itemBuilder: (context, index) {
                final team = provider.activeTeams[index];

                final controller = _getController(team.id);

                Color barColor = const Color(0xFFF4D03F);

                if (index == 1) {
                  barColor = const Color(0xFFE8A793);
                } else if (index == 2) {
                  barColor = const Color(0xFF10FAD4);
                }

                return Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: compact ? 12 : 16,

                    vertical: compact ? 10 : 14,
                  ),

                  decoration: BoxDecoration(
                    color: const Color(0xFF151312),

                    borderRadius: BorderRadius.circular(8),
                  ),

                  child: compact
                      ? _compactLayout(provider, team, controller, barColor)
                      : _desktopLayout(provider, team, controller, barColor),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _desktopHeader(
    bool compact,
    dynamic activeRound,
    RoundProvider roundProvider,
  ) {
    return Row(
      children: [
        Expanded(
          child: Text(
            'SCORE CONTROL & OVERRIDE',

            overflow: TextOverflow.ellipsis,

            style: TextStyle(
              color: Colors.white70,

              fontSize: compact ? 10 : 11,

              fontWeight: FontWeight.bold,

              letterSpacing: 1.2,
            ),
          ),
        ),

        const SizedBox(width: 16),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,

          children: [
            _roundBadge(compact, activeRound),

            _headerButton(
              text: 'NEXT ROUND',

              compact: compact,

              bgColor: const Color(0xFF2A2625),

              textColor: Colors.white70,

              onPressed: () async {
                await roundProvider.nextRound();
              },
            ),

            _headerButton(
              text: 'RESET',

              compact: compact,

              bgColor: const Color(0xFF631919),

              textColor: Colors.white,

              onPressed: () async {
                await roundProvider.resetRounds();
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _mobileHeader(
    bool compact,
    dynamic activeRound,
    RoundProvider roundProvider,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          'SCORE CONTROL & OVERRIDE',

          style: TextStyle(
            color: Colors.white70,

            fontSize: compact ? 10 : 11,

            fontWeight: FontWeight.bold,

            letterSpacing: 1.2,
          ),
        ),

        const SizedBox(height: 12),

        Wrap(
          spacing: 8,
          runSpacing: 8,

          children: [
            _roundBadge(compact, activeRound),

            _headerButton(
              text: 'NEXT ROUND',

              compact: compact,

              bgColor: const Color(0xFF2A2625),

              textColor: Colors.white70,

              onPressed: () async {
                await roundProvider.nextRound();
              },
            ),

            _headerButton(
              text: 'RESET',

              compact: compact,

              bgColor: const Color(0xFF631919),

              textColor: Colors.white,

              onPressed: () async {
                await roundProvider.resetRounds();
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _roundBadge(bool compact, dynamic activeRound) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),

      decoration: BoxDecoration(
        color: const Color(0xFFF4D03F).withOpacity(0.15),

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: const Color(0xFFF4D03F)),
      ),

      child: Text(
        'ROUND ${activeRound?.roundNumber ?? 1}: ${activeRound?.title ?? 'WAJIB'}',

        overflow: TextOverflow.ellipsis,

        style: TextStyle(
          color: const Color(0xFFF4D03F),

          fontSize: compact ? 9 : 10,

          fontWeight: FontWeight.w900,

          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _headerButton({
    required String text,
    required bool compact,
    required Color bgColor,
    required Color textColor,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      height: 34,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,

          foregroundColor: textColor,

          elevation: 0,

          padding: const EdgeInsets.symmetric(horizontal: 14),

          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),

        onPressed: onPressed,

        child: Text(
          text,

          style: TextStyle(
            fontSize: compact ? 9 : 10,

            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _desktopLayout(
    TeamProvider provider,
    dynamic team,
    TextEditingController controller,
    Color barColor,
  ) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 54,

          decoration: BoxDecoration(
            color: barColor,

            borderRadius: BorderRadius.circular(2),
          ),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                team.name,

                overflow: TextOverflow.ellipsis,

                style: const TextStyle(
                  color: Colors.white,

                  fontSize: 15,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                team.schoolName,

                overflow: TextOverflow.ellipsis,

                style: TextStyle(color: Colors.white38, fontSize: 10),
              ),
            ],
          ),
        ),

        SizedBox(
          width: 80,

          child: Text(
            '${team.totalScore}',

            textAlign: TextAlign.center,

            style: const TextStyle(
              color: Colors.white,

              fontSize: 26,

              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(width: 12),

        SizedBox(
          width: 60,

          child: _scoreButton('-10', () {
            provider.reduceScore(teamId: team.id, amount: 10);
          }),
        ),

        const SizedBox(width: 6),

        SizedBox(
          width: 60,

          child: _scoreButton('+10', () {
            provider.addScore(teamId: team.id, amount: 10);
          }),
        ),

        const SizedBox(width: 8),

        SizedBox(width: 80, child: _manualInputField(controller)),

        const SizedBox(width: 6),

        _applyButton(provider, team, controller),
      ],
    );
  }

  Widget _compactLayout(
    TeamProvider provider,
    dynamic team,
    TextEditingController controller,
    Color barColor,
  ) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 46,

              decoration: BoxDecoration(
                color: barColor,

                borderRadius: BorderRadius.circular(2),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    team.name,

                    overflow: TextOverflow.ellipsis,

                    style: const TextStyle(
                      color: Colors.white,

                      fontSize: 14,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 2),

                  const Text(
                    'PESERTA LCC POLBENG',

                    style: TextStyle(color: Colors.white38, fontSize: 9),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            Text(
              '${team.totalScore}',

              style: const TextStyle(
                color: Colors.white,

                fontSize: 24,

                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _scoreButton('-10', () {
                provider.reduceScore(teamId: team.id, amount: 10);
              }),
            ),

            const SizedBox(width: 6),

            Expanded(
              child: _scoreButton('+10', () {
                provider.addScore(teamId: team.id, amount: 10);
              }),
            ),

            const SizedBox(width: 6),

            SizedBox(width: 80, child: _manualInputField(controller)),

            const SizedBox(width: 6),

            _applyButton(provider, team, controller),
          ],
        ),
      ],
    );
  }

  Widget _applyButton(
    TeamProvider provider,
    dynamic team,
    TextEditingController controller,
  ) {
    return _iconButton(
      Icons.check,

      const Color(0xFF0E5A44),

      const Color(0xFF10FAD4),

      () {
        final raw = controller.text.trim();

        if (raw.isEmpty) {
          return;
        }

        final value = int.tryParse(raw);

        if (value == null) {
          return;
        }

        if (value >= 0) {
          provider.addScore(teamId: team.id, amount: value);
        } else {
          provider.reduceScore(teamId: team.id, amount: value.abs());
        }

        controller.clear();
      },
    );
  }

  Widget _manualInputField(TextEditingController controller) {
    return Container(
      height: 38,

      alignment: Alignment.center,

      decoration: BoxDecoration(
        color: const Color(0xFF2A2625),

        borderRadius: BorderRadius.circular(6),
      ),

      child: TextField(
        controller: controller,

        textAlign: TextAlign.center,

        style: const TextStyle(
          color: Colors.white70,

          fontSize: 13,

          fontWeight: FontWeight.w600,
        ),

        keyboardType: const TextInputType.numberWithOptions(signed: true),

        decoration: const InputDecoration(
          hintText: '+/-',

          hintStyle: TextStyle(color: Colors.white38),

          border: InputBorder.none,

          isCollapsed: true,
        ),
      ),
    );
  }

  Widget _scoreButton(String text, VoidCallback onPressed) {
    return SizedBox(
      height: 38,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2A2625),

          foregroundColor: Colors.white70,

          elevation: 0,

          padding: EdgeInsets.zero,

          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),

        onPressed: onPressed,

        child: Text(
          text,

          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _iconButton(
    IconData icon,
    Color bgColor,
    Color iconColor,
    VoidCallback onPressed,
  ) {
    return SizedBox(
      width: 38,
      height: 38,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,

          foregroundColor: iconColor,

          elevation: 0,

          padding: EdgeInsets.zero,

          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),

        onPressed: onPressed,

        child: Icon(icon, size: 18),
      ),
    );
  }
}
