import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/team_provider.dart';
import '../../providers/buzzer_provider.dart';
import '../../providers/timer_provider.dart';
import '../../providers/settings_provider.dart';
import '../../providers/judge_provider.dart';
import '../../providers/round_provider.dart';
import '../../providers/judge_identity_provider.dart';
import '../../providers/question_provider.dart';

import '../../widgets/common/app_scaffold.dart';

import 'widgets/admin_header.dart';
import 'widgets/control_section.dart';
import 'widgets/live_status_panel.dart';
import 'widgets/navigation_panel.dart';

class AdminView extends StatefulWidget {
  const AdminView({super.key});

  @override
  State<AdminView> createState() => _AdminViewState();
}

class _AdminViewState extends State<AdminView> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<TeamProvider>().initialize();
      context.read<BuzzerProvider>().initialize();
      context.read<TimerProvider>().initialize();
      context.read<SettingsProvider>().initialize();
      context.read<JudgeProvider>().initialize();
      context.read<JudgeProvider>().resetVotes();
      context.read<JudgeIdentityProvider>().initialize();
      context.read<RoundProvider>().initialize();
      context.read<QuestionProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Container(
        color: const Color(0xFF161311),
        child: Stack(
          children: [
            Positioned.fill(
              child: Opacity(
                opacity: 0.03,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFFFFDB3C),
                        Colors.transparent,
                        Color(0xFF00E1AB),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            LayoutBuilder(
              builder: (context, constraints) {
                final bool mobile = constraints.maxWidth < 1250;

                if (mobile) {
                  return SafeArea(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const AdminHeader(),
                          const SizedBox(height: 24),
                          const ControlSection(),
                          const SizedBox(height: 24),
                          Container(
                            height: 650,
                            decoration: BoxDecoration(
                              color: const Color(0xFF231F1D),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFF51443E),
                              ),
                            ),
                            child: const LiveStatusPanel(),
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            height: 260,
                            child: const NavigationPanel(),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return SafeArea(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 1400,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 24,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const AdminHeader(),
                            const SizedBox(height: 28),
                            Expanded(
                              child: Row(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  const Expanded(
                                    flex: 11,
                                    child: ControlSection(),
                                  ),
                                  const SizedBox(width: 28),
                                  Expanded(
                                    flex: 12,
                                    child: Column(
                                      children: [
                                        Expanded(
                                          flex: 7,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color:
                                                  const Color(0xFF231F1D),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border: Border.all(
                                                color:
                                                    const Color(0xFF51443E),
                                              ),
                                            ),
                                            child:
                                                const LiveStatusPanel(),
                                          ),
                                        ),
                                        const SizedBox(height: 24),
                                        const Expanded(
                                          flex: 4,
                                          child: NavigationPanel(),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}