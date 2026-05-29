import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/team_provider.dart';

class TeamManagementPanel extends StatefulWidget {
  const TeamManagementPanel({super.key});

  @override
  State<TeamManagementPanel> createState() =>
      _TeamManagementPanelState();
}

class _TeamManagementPanelState
    extends State<TeamManagementPanel> {
  final TextEditingController _schoolNameController =
      TextEditingController();

  final TextEditingController _teamNameController =
      TextEditingController();

  final List<String> _teamColors = [
    '#F7B999',
    '#FFD700',
    '#00E1AB',
    '#FFB4AB',
    '#DFA384',
  ];

  String _selectedColor = '#F7B999';

  @override
  void dispose() {
    _schoolNameController.dispose();
    _teamNameController.dispose();
    super.dispose();
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label.toUpperCase(),
      labelStyle: const TextStyle(
        fontFamily: 'Montserrat',
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.5,
        color: Color(0xFFD6C3BA),
      ),
      enabledBorder: const UnderlineInputBorder(
        borderSide: BorderSide(
          color: Color(0xFF51443E),
        ),
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(
          color: Color(0xFF00E1AB),
          width: 1.5,
        ),
      ),
      filled: true,
      fillColor: Color(0xFF1F1B19),
    );
  }

  void _addTeam() async {
    final teamProvider = context.read<TeamProvider>();

    if (_schoolNameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Color(0xFF93000A),
          content: Text('School name cannot be empty'),
        ),
      );
      return;
    }

    final teamId =
        'team_${DateTime.now().millisecondsSinceEpoch}';

    final index = teamProvider.teams.length;

    final letter = String.fromCharCode(65 + index);

    final teamName = _teamNameController.text.isEmpty
        ? 'Tim $letter'
        : _teamNameController.text;

    final token = await teamProvider.createTeam(
      teamId: teamId,
      name: teamName,
      schoolName: _schoolNameController.text,
      colorHex: _selectedColor,
    );

    _schoolNameController.clear();
    _teamNameController.clear();

    setState(() {
      _selectedColor = '#F7B999';
    });

    // Show token dialog
    if (token != null && mounted) {
      _showTokenDialog(context, teamName, token);
    }
  }

  void _deleteTeam(String teamId) {
    context.read<TeamProvider>().deleteTeam(teamId);
  }

  void _toggleTeamActive(
    String teamId,
    bool isActive,
  ) {
    context
        .read<TeamProvider>()
        .toggleTeamActive(teamId, isActive);
  }

  void _showTokenDialog(BuildContext context, String teamName, String token) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF231F1D),
          title: const Text(
            'TEAM BERHASIL DIBUAT',
            style: TextStyle(
              color: Color(0xFFE8A793),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                teamName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Token untuk Peserta:',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1F1B19),
                  border: Border.all(color: const Color(0xFFE8A793), width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  token,
                  style: const TextStyle(
                    color: Color(0xFFE8A793),
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Bagikan token ini kepada peserta untuk login ke aplikasi buzzer',
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text(
                'OK',
                style: TextStyle(
                  color: Color(0xFFE8A793),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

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
              'TEAM MANAGEMENT',
              style: TextStyle(
                fontFamily: 'Montserrat',
                color: Color(0xFFEAE1DD),
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.6,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1614),
                borderRadius:
                    BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF393431),
                ),
              ),
              child: Column(
                children: [
                  TextField(
                    controller:
                        _schoolNameController,
                    style: const TextStyle(
                      color: Color(0xFFEAE1DD),
                      fontFamily:
                          'Plus Jakarta Sans',
                    ),
                    decoration:
                        _inputDecoration(
                      'School Name',
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller:
                        _teamNameController,
                    style: const TextStyle(
                      color: Color(0xFFEAE1DD),
                      fontFamily:
                          'Plus Jakarta Sans',
                    ),
                    decoration:
                        _inputDecoration(
                      'Team Name',
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color:
                          const Color(0xFF231F1D),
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
                          'TEAM COLOR',
                          style: TextStyle(
                            fontFamily:
                                'Montserrat',
                            fontSize: 12,
                            fontWeight:
                                FontWeight.w700,
                            letterSpacing:
                                1.5,
                            color: Color(
                              0xFFD6C3BA,
                            ),
                          ),
                        ),
                        const SizedBox(
                            height: 16),
                        Wrap(
                          spacing: 12,
                          children:
                              _teamColors.map(
                            (color) {
                              final isSelected =
                                  _selectedColor ==
                                      color;

                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedColor =
                                        color;
                                  });
                                },
                                child: AnimatedContainer(
                                  duration:
                                      const Duration(
                                    milliseconds:
                                        200,
                                  ),
                                  width: 42,
                                  height: 42,
                                  decoration:
                                      BoxDecoration(
                                    color: Color(
                                      int.parse(
                                        '0xFF${color.replaceFirst('#', '')}',
                                      ),
                                    ),
                                    borderRadius:
                                        BorderRadius.circular(
                                      10,
                                    ),
                                    border:
                                        Border.all(
                                      color:
                                          isSelected
                                              ? Colors
                                                  .white
                                              : Colors
                                                  .transparent,
                                      width: 2,
                                    ),
                                    boxShadow:
                                        isSelected
                                            ? [
                                                BoxShadow(
                                                  color: Color(
                                                    int.parse(
                                                      '0xFF${color.replaceFirst('#', '')}',
                                                    ),
                                                  ).withOpacity(
                                                    0.4,
                                                  ),
                                                  blurRadius:
                                                      12,
                                                ),
                                              ]
                                            : [],
                                  ),
                                ),
                              );
                            },
                          ).toList(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 58,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _addTeam,
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(
                          0xFF633921,
                        ),
                        foregroundColor:
                            const Color(
                          0xFFEAE1DD,
                        ),
                        elevation: 0,
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                            12,
                          ),
                        ),
                        side: const BorderSide(
                          color: Color(
                            0xFFF7B999,
                          ),
                        ),
                      ),
                      child: const Text(
                        'ADD TEAM',
                        style: TextStyle(
                          fontFamily:
                              'Montserrat',
                          fontWeight:
                              FontWeight.w800,
                          letterSpacing:
                              1.4,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'ACTIVE TEAMS',
              style: TextStyle(
                fontFamily: 'Montserrat',
                color: Color(0xFFFFDB3C),
                fontSize: 14,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            Consumer<TeamProvider>(
              builder: (
                context,
                provider,
                child,
              ) {
                if (provider.teams.isEmpty) {
                  return Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.all(24),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color:
                          const Color(0xFF1A1614),
                      borderRadius:
                          BorderRadius.circular(
                        12,
                      ),
                    ),
                    child: const Text(
                      'NO TEAMS AVAILABLE',
                      style: TextStyle(
                        fontFamily:
                            'Montserrat',
                        color:
                            Color(0xFF9E8D85),
                        fontWeight:
                            FontWeight.w700,
                        letterSpacing:
                            1.2,
                      ),
                    ),
                  );
                }

                return SingleChildScrollView(
                  scrollDirection:
                      Axis.horizontal,
                  child: Theme(
                    data: Theme.of(context)
                        .copyWith(
                      dividerColor:
                          Colors.transparent,
                    ),
                    child: DataTable(
                      headingRowColor:
                          WidgetStateProperty.all(
                        const Color(
                          0xFF2E2927,
                        ),
                      ),
                      dataRowColor:
                          WidgetStateProperty
                              .resolveWith(
                        (states) {
                          return const Color(
                            0xFF231F1D,
                          );
                        },
                      ),
                      border: TableBorder(
                        horizontalInside:
                            BorderSide(
                          color:
                              const Color(
                            0xFF393431,
                          ),
                        ),
                      ),
                      columns: const [
                        DataColumn(
                          label: Text(
                            'TEAM',
                            style: TextStyle(
                              fontFamily:
                                  'Montserrat',
                              color: Color(
                                0xFFFFDB3C,
                              ),
                              fontWeight:
                                  FontWeight
                                      .w700,
                              letterSpacing:
                                  1,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            'SCHOOL',
                            style: TextStyle(
                              fontFamily:
                                  'Montserrat',
                              color: Color(
                                0xFFFFDB3C,
                              ),
                              fontWeight:
                                  FontWeight
                                      .w700,
                              letterSpacing:
                                  1,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            'ACTIVE',
                            style: TextStyle(
                              fontFamily:
                                  'Montserrat',
                              color: Color(
                                0xFFFFDB3C,
                              ),
                              fontWeight:
                                  FontWeight
                                      .w700,
                              letterSpacing:
                                  1,
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            'ACTION',
                            style: TextStyle(
                              fontFamily:
                                  'Montserrat',
                              color: Color(
                                0xFFFFDB3C,
                              ),
                              fontWeight:
                                  FontWeight
                                      .w700,
                              letterSpacing:
                                  1,
                            ),
                          ),
                        ),
                      ],
                      rows: provider.teams
                          .map(
                            (team) =>
                                DataRow(
                              cells: [
                                DataCell(
                                  Text(
                                    team.name,
                                    style:
                                        const TextStyle(
                                      fontFamily:
                                          'Plus Jakarta Sans',
                                      color:
                                          Color(
                                        0xFFEAE1DD,
                                      ),
                                      fontWeight:
                                          FontWeight.w700,
                                    ),
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    team.schoolName,
                                    style:
                                        const TextStyle(
                                      fontFamily:
                                          'Plus Jakarta Sans',
                                      color:
                                          Color(
                                        0xFFEAE1DD,
                                      ),
                                      fontWeight:
                                          FontWeight.w600,
                                    ),
                                  ),
                                ),
                                DataCell(
                                  Checkbox(
                                    value:
                                        team.isActive,
                                    activeColor:
                                        const Color(
                                      0xFF00E1AB,
                                    ),
                                    checkColor:
                                        Colors
                                            .black,
                                    onChanged:
                                        (
                                      value,
                                    ) {
                                      if (value !=
                                          null) {
                                        _toggleTeamActive(
                                          team.id,
                                          value,
                                        );
                                      }
                                    },
                                  ),
                                ),
                                DataCell(
                                  IconButton(
                                    icon:
                                        const Icon(
                                      Icons
                                          .delete_outline,
                                      color:
                                          Color(
                                        0xFFFFB4AB,
                                      ),
                                    ),
                                    onPressed:
                                        () {
                                      _deleteTeam(
                                        team.id,
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          )
                          .toList(),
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