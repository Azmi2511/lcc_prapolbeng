class QuestionModel {
  final String id;
  final String text;
  final String roundId;
  final bool isActive;

  QuestionModel({
    required this.id,
    required this.text,
    required this.roundId,
    this.isActive = false,
  });

  factory QuestionModel.initial() {
    return QuestionModel(
      id: '',
      text: '',
      roundId: '',
      isActive: false,
    );
  }

  factory QuestionModel.fromMap(String id, Map<dynamic, dynamic> map) {
    return QuestionModel(
      id: id,
      text: map['text'] ?? '',
      roundId: map['roundId'] ?? '',
      isActive: map['isActive'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'text': text,
      'roundId': roundId,
      'isActive': isActive,
    };
  }

  QuestionModel copyWith({
    String? id,
    String? text,
    String? roundId,
    bool? isActive,
  }) {
    return QuestionModel(
      id: id ?? this.id,
      text: text ?? this.text,
      roundId: roundId ?? this.roundId,
      isActive: isActive ?? this.isActive,
    );
  }
}
