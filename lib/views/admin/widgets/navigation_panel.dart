import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../providers/team_provider.dart';
import '../../../providers/judge_identity_provider.dart';

class NavigationPanel extends StatelessWidget {
  const NavigationPanel({super.key});

  Future<void> _openRoute(String route) async {
    final uri = Uri.base.resolve(route);

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    final teams = context.watch<TeamProvider>().teams;
    final judges = context.watch<JudgeIdentityProvider>().judges;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF231F1D),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF51443E),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'QUICK NAVIGATION',
              style: TextStyle(
                fontFamily: 'Montserrat',
                color: Color(0xFFEAE1DD),
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            _navButton(
              title: 'Open Display',
              icon: Icons.cast,
              onTap: () {
                _openRoute('/display');
              },
            ),
            const SizedBox(height: 16),
            _navButton(
              title: 'Open Buzzer',
              icon: Icons.touch_app,
              onTap: () {
                _showTeamDialog(context, teams);
              },
            ),
            const SizedBox(height: 16),
            _navButton(
              title: 'Open Judge',
              icon: Icons.gavel,
              onTap: () {
                _showJudgeDialog(context, judges);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showTeamDialog(BuildContext context, List teams) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Select Team'),
          content: SizedBox(
            width: 400,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: teams.length,
              itemBuilder: (_, index) {
                final team = teams[index];

                return ListTile(
                  title: Text(team.name),
                  onTap: () {
                    Navigator.pop(context);

                    _openRoute('/buzzer/${team.id}');
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _showJudgeDialog(BuildContext context, List judges) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Select Judge'),
          content: SizedBox(
            width: 400,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: judges.length,
              itemBuilder: (_, index) {
                final judge = judges[index];

                return ListTile(
                  title: Text(judge.judgeId),
                  onTap: () {
                    Navigator.pop(context);

                    _openRoute('/judge/${judge.judgeId}');
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _navButton({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(
          icon,
          color: const Color(0xFF3A3000),
        ),
        label: Text(
          title.toUpperCase(),
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
            color: Color(0xFF3A3000),
          ),
        ),
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: const Color(0xFFFFDB3C),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          side: const BorderSide(
            color: Color(0xFFE9C400),
          ),
        ),
      ),
    );
  }
}