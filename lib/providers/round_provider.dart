import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/round_model.dart';
import '../services/round_service.dart';

class RoundProvider extends ChangeNotifier {
  final RoundService _service =
      RoundService();

  List<RoundModel> _rounds = [];

  bool _initialized = false;

  List<RoundModel> get rounds =>
      _rounds;

  RoundModel? get activeRound {
    try {
      return _rounds.firstWhere(
        (e) => e.isActive,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> nextRound() async {
    await _service.nextRound();
  }

  void initialize() async {
    if (_initialized) return;

    _initialized = true;

    await _service.ensureInitialRound();

    listenRounds();
  }

  void listenRounds() {
    _service.listenRounds().listen(
      (DatabaseEvent event) {
        if (!event.snapshot.exists) {
          _rounds = [];

          notifyListeners();

          return;
        }

        final rawData =
            Map<dynamic, dynamic>.from(
          event.snapshot.value as Map,
        );

        final List<RoundModel>
            loadedRounds = [];

        for (final entry
            in rawData.entries) {
          final value =
              Map<dynamic, dynamic>.from(
            entry.value,
          );

          loadedRounds.add(
            RoundModel.fromMap(value),
          );
        }

        loadedRounds.sort(
          (a, b) => a.roundNumber
              .compareTo(
            b.roundNumber,
          ),
        );

        _rounds = loadedRounds;

        notifyListeners();
      },
    );
  }

  Future<void> resetRounds() async {
    await _service.resetRounds();
  }
}