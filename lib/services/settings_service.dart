import 'package:firebase_database/firebase_database.dart';
import 'firebase_service.dart';

class SettingsService {
  Stream<DatabaseEvent> listenSettings() {
    return FirebaseService.settingsRef.onValue;
  }

  Future<void> nextRound(int currentRound) async {
    await FirebaseService.settingsRef.update({
      'currentRound': currentRound + 1,
    });
  }

  Future<void> updateSettings({
    bool? buzzerEnabled,
    bool? timerEnabled,
    bool? autoScoring,
    bool? showAnimation,
  }) async {
    final Map<String, dynamic> updates = {};

    if (buzzerEnabled != null) {
      updates['buzzerEnabled'] = buzzerEnabled;
    }

    if (timerEnabled != null) {
      updates['timerEnabled'] = timerEnabled;
    }

    if (autoScoring != null) {
      updates['autoScoring'] = autoScoring;
    }

    if (showAnimation != null) {
      updates['showAnimation'] = showAnimation;
    }

    await FirebaseService.settingsRef.update(updates);
  }
}
