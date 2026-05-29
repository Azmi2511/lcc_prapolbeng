import '../core/enums/judge_result.dart';

class JudgeVoteModel {

  final String judgeId;

  final String teamId;

  final JudgeResult result;

  final bool hasVoted;

  final int timestamp;

  JudgeVoteModel({
    required this.judgeId,
    required this.teamId,
    required this.result,
    required this.hasVoted,
    required this.timestamp,
  });

  factory JudgeVoteModel.initial() {

    return JudgeVoteModel(
      judgeId: '',
      teamId: '',
      result: JudgeResult.pending,
      hasVoted: false,
      timestamp: 0,
    );
  }

  factory JudgeVoteModel.fromMap(
    String id,
    Map<dynamic, dynamic> map,
  ) {

    return JudgeVoteModel(
      judgeId: id,

      teamId: map['teamId'] ?? '',

      result: JudgeResult.values.firstWhere(
        (e) =>
            e.name ==
            (map['result'] ?? 'pending'),
      ),

      hasVoted:
          map['hasVoted'] ?? false,

      timestamp:
          map['timestamp'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {

    return {
      'teamId': teamId,
      'result': result.name,
      'hasVoted': hasVoted,
      'timestamp': timestamp,
    };
  }

  JudgeVoteModel copyWith({
    String? judgeId,
    String? teamId,
    JudgeResult? result,
    bool? hasVoted,
    int? timestamp,
  }) {

    return JudgeVoteModel(
      judgeId: judgeId ?? this.judgeId,
      teamId: teamId ?? this.teamId,
      result: result ?? this.result,
      hasVoted:
          hasVoted ?? this.hasVoted,
      timestamp:
          timestamp ?? this.timestamp,
    );
  }
}