class MatchHistoryModel {

  final String id;

  final String teamId;

  final int scoreChange;

  final String reason;

  final int timestamp;

  MatchHistoryModel({
    required this.id,
    required this.teamId,
    required this.scoreChange,
    required this.reason,
    required this.timestamp,
  });

  factory MatchHistoryModel.fromMap(
    String id,
    Map<dynamic, dynamic> map,
  ) {

    return MatchHistoryModel(
      id: id,

      teamId: map['teamId'] ?? '',

      scoreChange:
          map['scoreChange'] ?? 0,

      reason: map['reason'] ?? '',

      timestamp:
          map['timestamp'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {

    return {
      'teamId': teamId,
      'scoreChange': scoreChange,
      'reason': reason,
      'timestamp': timestamp,
    };
  }
}