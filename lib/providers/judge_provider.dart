import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/judge_vote_model.dart';

import '../services/judge_service.dart';

class JudgeProvider extends ChangeNotifier {

  final JudgeService _service =
      JudgeService();

  List<JudgeVoteModel> _votes = [];

  bool _initialized = false;

  List<JudgeVoteModel> get votes =>
      _votes;

  // ========================
  // INITIALIZE
  // ========================

  void initialize() {

    if (_initialized) return;

    _initialized = true;

    listenVotes();
  }

  // ========================
  // REALTIME
  // ========================

  void listenVotes() {
    _service.listenVotes().listen(
      (DatabaseEvent event) async {
        final data = event.snapshot.value as Map?;

        if (data == null) {
          _votes = [];
          notifyListeners();
          return;
        }

        final List<JudgeVoteModel> loadedVotes = [];
        String currentTeamId = '';

        for (final entry in data.entries) {
          final vote = JudgeVoteModel.fromMap(
            entry.key,
            entry.value,
          );
          loadedVotes.add(vote);
          
          if (vote.teamId.isNotEmpty) {
            currentTeamId = vote.teamId;
          }
        }

        _votes = loadedVotes;
        notifyListeners();

        if (currentTeamId.isNotEmpty && (isApproved || isRejected)) {
          await processFinalVerdict(teamId: currentTeamId);
        }
      },
    );
  }

  // ========================
  // ACTIONS
  // ========================

  Future<void> submitVote({

    required String judgeId,

    required String teamId,

    required bool correct,

  }) async {

    await _service.submitVote(

      judgeId: judgeId,

      teamId: teamId,

      correct: correct,
    );
  }

  Future<void> processFinalVerdict({

    required String teamId,

  }) async {

    if (isApproved) {

      await _service.applyCorrectScore(
        teamId,
      );

    } else if (isRejected) {

      await _service.applyWrongScore(
        teamId,
      );
    }
  }

  Future<void> resetVotes()
  async {

    await _service.resetVotes();
  }

  // ========================
  // MAJORITY ENGINE
  // ========================

  int get correctCount {

    return _votes
        .where(
          (e) =>
              e.result.name ==
              'correct',
        )
        .length;
  }

  int get wrongCount {

    return _votes
        .where(
          (e) =>
              e.result.name ==
              'wrong',
        )
        .length;
  }

  bool get isApproved {

    return correctCount >= 2;
  }

  bool get isRejected {

    return wrongCount >= 2;
  }

  bool hasJudgeVoted(
    String judgeId,
  ) {

    if (judgeId.isEmpty) return false; 

    return _votes.any(
      (e) => e.judgeId == judgeId && e.hasVoted,
    );
  }
}