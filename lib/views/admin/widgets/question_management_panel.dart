import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/question_provider.dart';

class QuestionManagementPanel extends StatefulWidget {
  const QuestionManagementPanel({super.key});

  @override
  State<QuestionManagementPanel> createState() =>
      _QuestionManagementPanelState();
}

class _QuestionManagementPanelState extends State<QuestionManagementPanel> {
  final TextEditingController _questionTextController = TextEditingController();
  final TextEditingController _roundIdController = TextEditingController();

  final List<String> _roundCategories = [
    'Babak 1',
    'Babak 2',
    'Babak 3',
    'Babak Final',
  ];

  String _selectedRound = 'Babak 1';

  @override
  void dispose() {
    _questionTextController.dispose();
    _roundIdController.dispose();
    super.dispose();
  }

  void _addQuestion() {
    final questionProvider = context.read<QuestionProvider>();

    if (_questionTextController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Question text cannot be empty')),
      );
      return;
    }

    questionProvider.createQuestion(
      _questionTextController.text,
      _selectedRound,
    );

    _questionTextController.clear();
    setState(() {
      _selectedRound = 'Babak 1';
    });
  }

  void _deleteQuestion(String id) {
    context.read<QuestionProvider>().deleteQuestion(id);
  }

  void _setActiveQuestion(String id) {
    context.read<QuestionProvider>().setActiveQuestion(id);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Question displayed!'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF39FF14), width: 1.5),
        borderRadius: BorderRadius.circular(8),
        color: const Color(0xFF1a1a1a),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Text(
              'Question Management',
              style: TextStyle(
                color: Color(0xFF39FF14),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Input Section
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[700]!, width: 1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Round Selection
                  const Text(
                    'Round / Category',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  DropdownMenu<String>(
                    width: double.infinity,
                    initialSelection: _selectedRound,
                    onSelected: (String? value) {
                      if (value != null) {
                        setState(() {
                          _selectedRound = value;
                        });
                      }
                    },
                    dropdownMenuEntries: _roundCategories
                        .map<DropdownMenuEntry<String>>((String value) {
                          return DropdownMenuEntry<String>(
                            value: value,
                            label: value,
                          );
                        })
                        .toList(),
                  ),
                  const SizedBox(height: 12),

                  // Question Text Input
                  TextField(
                    controller: _questionTextController,
                    style: const TextStyle(color: Colors.white),
                    maxLines: 4,
                    decoration: InputDecoration(
                      labelText: 'Question Text',
                      labelStyle: TextStyle(color: Colors.grey[400]),
                      border: OutlineInputBorder(),
                      contentPadding: const EdgeInsets.all(8),
                      hintText: 'Enter your question here...',
                      hintStyle: TextStyle(color: Colors.grey[600]),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Add Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _addQuestion,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF39FF14),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                      ),
                      child: const Text(
                        'Add Question',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Questions List
            const Text(
              'Question Bank',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Consumer<QuestionProvider>(
              builder: (context, provider, child) {
                if (provider.questions.isEmpty) {
                  return Center(
                    child: Text(
                      'No questions yet',
                      style: TextStyle(color: Colors.grey[500]),
                    ),
                  );
                }

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowColor: MaterialStateProperty.all(
                      const Color(0xFF2a2a2a),
                    ),
                    columns: const [
                      DataColumn(
                        label: Text(
                          'Round',
                          style: TextStyle(
                            color: Color(0xFF39FF14),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Question Text',
                          style: TextStyle(
                            color: Color(0xFF39FF14),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Active',
                          style: TextStyle(
                            color: Color(0xFF39FF14),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Actions',
                          style: TextStyle(
                            color: Color(0xFF39FF14),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                    rows: provider.questions.map((question) {
                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              question.roundId,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                          DataCell(
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 200),
                              child: Text(
                                question.text,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                          DataCell(
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: question.isActive
                                    ? const Color(0xFF39FF14)
                                    : Colors.grey[700],
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                question.isActive ? 'YES' : 'NO',
                                style: TextStyle(
                                  color: question.isActive
                                      ? Colors.black
                                      : Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Wrap(
                              spacing: 4,
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.visibility,
                                    color: Color(0xFF00D9FF),
                                    size: 18,
                                  ),
                                  onPressed: () {
                                    _setActiveQuestion(question.id);
                                  },
                                  tooltip: 'Display Question',
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Color(0xFFFF006E),
                                    size: 18,
                                  ),
                                  onPressed: () {
                                    _deleteQuestion(question.id);
                                  },
                                  tooltip: 'Delete Question',
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }).toList(),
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
