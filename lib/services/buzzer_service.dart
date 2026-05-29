import 'package:firebase_database/firebase_database.dart';

import 'firebase_service.dart';

class BuzzerService {
  Stream<DatabaseEvent> listenBuzzer() {
    return FirebaseService.buzzerRef.onValue;
  }

  Future<bool> activateBuzzer() async {
    try {
      await FirebaseService.buzzerRef.set({
        'isActive': true,
        'isLocked': false,
        'winnerTeamId': '',
        'timestamp': 0,
      });

      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> pressBuzzer(String teamId) async {
    final ref = FirebaseService.buzzerRef;

    bool success = false;

    await ref.runTransaction((currentData) {
      if (currentData == null) {
        return Transaction.abort();
      }

      final Map data = Map.from(currentData as Map);
      final isActive = data['isActive'] ?? false;

      final isLocked = data['isLocked'] ?? false;

      if (!isActive || isLocked) {
        return Transaction.abort();
      }

      data['winnerTeamId'] = teamId;

      data['isLocked'] = true;

      data['timestamp'] = DateTime.now().millisecondsSinceEpoch;

      success = true;

      return Transaction.success(data);
    });

    return success;
  }

  Future<void> resetBuzzer() async {
    await FirebaseService.buzzerRef.set({
      'isActive': false,
      'isLocked': false,
      'winnerTeamId': '',
      'timestamp': 0,
    });
  }

  Future<void> lockBuzzer() async {
    await FirebaseService.buzzerRef.update({'isLocked': true});
  }

  Future<void> unlockBuzzer() async {
    await FirebaseService.buzzerRef.update({'isLocked': false});
  }
}
