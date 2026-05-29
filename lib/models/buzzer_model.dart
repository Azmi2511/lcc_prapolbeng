class BuzzerModel {

  final bool isActive;

  final bool isLocked;

  final String winnerTeamId;

  final int timestamp;

  BuzzerModel({
    required this.isActive,
    required this.isLocked,
    required this.winnerTeamId,
    required this.timestamp,
  });

  factory BuzzerModel.initial() {

    return BuzzerModel(
      isActive: false,
      isLocked: false,
      winnerTeamId: '',
      timestamp: 0,
    );
  }

  factory BuzzerModel.fromMap(
    Map<dynamic, dynamic> map,
  ) {

    return BuzzerModel(
      isActive: map['isActive'] ?? false,

      isLocked: map['isLocked'] ?? false,

      winnerTeamId:
          map['winnerTeamId'] ?? '',

      timestamp: map['timestamp'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {

    return {
      'isActive': isActive,
      'isLocked': isLocked,
      'winnerTeamId': winnerTeamId,
      'timestamp': timestamp,
    };
  }

  BuzzerModel copyWith({
    bool? isActive,
    bool? isLocked,
    String? winnerTeamId,
    int? timestamp,
  }) {

    return BuzzerModel(
      isActive: isActive ?? this.isActive,
      isLocked: isLocked ?? this.isLocked,
      winnerTeamId:
          winnerTeamId ?? this.winnerTeamId,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}