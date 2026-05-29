import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/settings_model.dart';

import '../services/settings_service.dart';

class SettingsProvider
    extends ChangeNotifier {

  final SettingsService _service =
      SettingsService();

  SettingsModel _settings =
      SettingsModel.initial();

  bool _initialized = false;

  SettingsModel get settings =>
      _settings;

  void initialize() {

    if (_initialized) return;

    _initialized = true;

    listenSettings();
  }

  void listenSettings() {

    _service
        .listenSettings()
        .listen(

      (DatabaseEvent event) {

        final data =
            event.snapshot.value as Map?;

        if (data == null) return;

        _settings =
            SettingsModel.fromMap(data);

        notifyListeners();
      },
    );
  }

  Future<void> nextRound()
  async {

    await _service.nextRound(
      _settings.currentRound,
    );
  }

  Future<void> updateSettings({

    bool? buzzerEnabled,

    bool? timerEnabled,

    bool? autoScoring,

    bool? showAnimation,

  }) async {

    await _service.updateSettings(

      buzzerEnabled:
          buzzerEnabled,

      timerEnabled:
          timerEnabled,

      autoScoring:
          autoScoring,

      showAnimation:
          showAnimation,
    );
  }
}