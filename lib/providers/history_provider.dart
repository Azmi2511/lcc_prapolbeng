import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/match_history_model.dart';

import '../services/history_service.dart';

class HistoryProvider
    extends ChangeNotifier {

  final HistoryService _service =
      HistoryService();

  List<MatchHistoryModel> _history =
      [];

  bool _initialized = false;

  List<MatchHistoryModel>
      get history => _history;

  void initialize() {

    if (_initialized) return;

    _initialized = true;

    listenHistory();
  }

  void listenHistory() {

    _service
        .listenHistory()
        .listen(

      (DatabaseEvent event) {

        final data =
            event.snapshot.value as Map?;

        if (data == null) {

          _history = [];

          notifyListeners();

          return;
        }

        final List<MatchHistoryModel>
            loadedHistory = [];

        for (final entry
            in data.entries) {

          loadedHistory.add(
            MatchHistoryModel.fromMap(
              entry.key,
              entry.value,
            ),
          );
        }

        loadedHistory.sort(
          (a, b) => b.timestamp
              .compareTo(
                a.timestamp,
              ),
        );

        _history = loadedHistory;

        notifyListeners();
      },
    );
  }
}