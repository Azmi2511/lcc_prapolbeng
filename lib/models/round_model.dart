class RoundModel {
  final int roundNumber;
  final String title;
  final bool isFinished;
  final bool isActive;
  final int totalQuestions;
  final int currentQuestion;

  RoundModel({
    required this.roundNumber,
    required this.title,
    required this.isFinished,
    required this.isActive,
    required this.totalQuestions,
    required this.currentQuestion,
  });

  factory RoundModel.fromMap(
    Map<dynamic, dynamic> map,
  ) {
    return RoundModel(
      roundNumber: map['roundNumber'] ?? 1,
      title: map['title'] ?? '',
      isFinished: map['isFinished'] ?? false,
      isActive: map['isActive'] ?? false,
      totalQuestions: map['totalQuestions'] ?? 10,
      currentQuestion: map['currentQuestion'] ?? 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'roundNumber': roundNumber,
      'title': title,
      'isFinished': isFinished,
      'isActive': isActive,
      'totalQuestions': totalQuestions,
      'currentQuestion': currentQuestion,
    };
  }
}