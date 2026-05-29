import 'package:flutter/material.dart';
import 'package:lcc_prapolbeng/providers/judge_provider.dart';
import 'package:provider/provider.dart';

import 'timer_control_panel.dart';
import 'buzzer_control_panel.dart';
import 'audio_control_panel.dart';
import 'team_management_panel.dart';

class ControlSection extends StatefulWidget {
  const ControlSection({super.key});

  @override
  State<ControlSection> createState() =>
      _ControlSectionState();
}

class _ControlSectionState
    extends State<ControlSection> {
  int _selectedTab = 0;

  final List<String> _tabs = [
    'Timer & Buzzer',
    'Team Management',
    'Audio Control',
  ];

  @override
  Widget build(BuildContext context) {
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
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            const Text(
              'CONTROL CENTER',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 20,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.8,
                color: Color(0xFFEAE1DD),
              ),
            ),

            const SizedBox(height: 24),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  _tabs.length,
                  (index) {
                    final isSelected =
                        _selectedTab == index;

                    return Padding(
                      padding:
                          const EdgeInsets.only(
                        right: 12,
                      ),
                      child: AnimatedContainer(
                        duration:
                            const Duration(
                          milliseconds: 200,
                        ),
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _selectedTab =
                                  index;
                            });
                          },
                          style:
                              ElevatedButton.styleFrom(
                            elevation: 0,
                            backgroundColor:
                                isSelected
                                    ? const Color(
                                        0xFFFFDB3C,
                                      )
                                    : const Color(
                                        0xFF2E2927,
                                      ),

                            foregroundColor:
                                isSelected
                                    ? const Color(
                                        0xFF3A3000,
                                      )
                                    : const Color(
                                        0xFFD6C3BA,
                                      ),

                            padding:
                                const EdgeInsets.symmetric(
                              horizontal: 20,
                            ),

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(
                                12,
                              ),
                            ),

                            side: BorderSide(
                              color: isSelected
                                  ? const Color(
                                      0xFFE9C400,
                                    )
                                  : const Color(
                                      0xFF51443E,
                                    ),
                            ),
                          ),
                          child: Text(
                            _tabs[index]
                                .toUpperCase(),
                            style:
                                const TextStyle(
                              fontFamily:
                                  'Montserrat',
                              fontWeight:
                                  FontWeight
                                      .w800,
                              fontSize: 12,
                              letterSpacing:
                                  1.2,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 28),

            if (_selectedTab == 0) ...[
              const TimerControlPanel(),

              const SizedBox(height: 24),

              const BuzzerControlPanel(),

              const SizedBox(height: 24),

              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color:
                      const Color(0xFF1F1B19),
                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),
                  border: Border.all(
                    color:
                        const Color(
                      0xFF393431,
                    ),
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [

                    const Text(
                      'JUDGE SYSTEM CONTROL',
                      style: TextStyle(
                        fontFamily:
                            'Montserrat',
                        color:
                            Color(0xFFEAE1DD),
                        fontSize: 14,
                        fontWeight:
                            FontWeight.w800,
                        letterSpacing:
                            1.6,
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child:
                          ElevatedButton.icon(
                        onPressed: () async {
                          await context
                              .read<
                                  JudgeProvider>()
                              .resetVotes();
                        },

                        icon: const Icon(
                          Icons
                              .refresh_rounded,
                        ),

                        label: const Text(
                          'RESET JUDGE STATUS',
                          style: TextStyle(
                            fontFamily:
                                'Montserrat',
                            fontWeight:
                                FontWeight
                                    .w800,
                            letterSpacing:
                                1.2,
                          ),
                        ),

                        style:
                            ElevatedButton.styleFrom(
                          elevation: 0,

                          backgroundColor:
                              const Color(
                            0xFFFFB4AB,
                          ),

                          foregroundColor:
                              const Color(
                            0xFF690005,
                          ),

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                              12,
                            ),
                          ),

                          side:
                              const BorderSide(
                            color: Color(
                              0xFFFFDAD6,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ] else if (_selectedTab == 1) ...[
              const TeamManagementPanel(),
            ] else if (_selectedTab == 2) ...[
              const AudioControlPanel(),
            ],
          ],
        ),
      ),
    );
  }
}