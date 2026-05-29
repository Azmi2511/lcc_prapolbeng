import 'package:firebase_database/firebase_database.dart';
import 'firebase_service.dart';

class JudgeService {
  Stream<DatabaseEvent> listenVotes() {
    return FirebaseService.judgesRef.onValue;
  }

  Future<void> submitVote({
    required String judgeId,

    required String teamId,

    required bool correct,
  }) async {
    await FirebaseService.judgesRef.child(judgeId).set({
      'teamId': teamId,

      'result': correct ? 'correct' : 'wrong',

      'hasVoted': true,

      'timestamp': DateTime.now().millisecondsSinceEpoch,
    });
  }

  Future<void> resetVotes() async {
    await FirebaseService.judgesRef.remove();
  }

  Future<String> calculateResult() async {
    final snapshot = await FirebaseService.judgesRef.get();

    final data = snapshot.value as Map?;

    if (data == null) {
      return 'pending';
    }

    int correct = 0;
    int wrong = 0;

    for (final entry in data.entries) {
      final result = entry.value['result'];

      if (result == 'correct') {
        correct++;
      }

      if (result == 'wrong') {
        wrong++;
      }
    }

    if (correct >= 2) {
      return 'correct';
    }

    if (wrong >= 2) {
      return 'wrong';
    }

    return 'pending';
  }

  Future<void> applyCorrectScore(String teamId) async {
    final ref = FirebaseService.teamsRef.child(teamId);

    await ref.update({
      'score': 100,
    });
  }

  Future<void> applyWrongScore(String teamId) async {
    final ref = FirebaseService.teamsRef.child(teamId);

    await ref.update({
      'score': 0,
    });
  }
}
