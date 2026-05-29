import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/judge_vote_model.dart';

class JudgeIdentityProvider extends ChangeNotifier {
  final DatabaseReference _ref =
      FirebaseDatabase.instance.ref('judges');

  final List<JudgeVoteModel> _judges = [];

  bool _initialized = false;

  List<JudgeVoteModel> get judges => _judges;

  void initialize() {
    if (_initialized) return;

    _initialized = true;

    _listenJudges();
  }

  void _listenJudges() {
    _ref.onValue.listen((event) {
      final data = event.snapshot.value as Map?;

      if (data == null) {
        _judges.clear();
        notifyListeners();
        return;
      }

      final List<JudgeVoteModel> loaded = [];

      data.forEach((key, value) {
        loaded.add(
          JudgeVoteModel.fromMap(
            key,
            Map<dynamic, dynamic>.from(value),
          ),
        );
      });

      _judges
        ..clear()
        ..addAll(loaded);

      notifyListeners();
    });
  }
}