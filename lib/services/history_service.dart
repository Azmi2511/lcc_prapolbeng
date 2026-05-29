import 'package:firebase_database/firebase_database.dart';
import 'firebase_service.dart';

class HistoryService {
  Future<void> addHistory({
    required String teamId,

    required int scoreChange,

    required String reason,
  }) async {
    final id = FirebaseService.historyRef.push().key;

    if (id == null) return;

    await FirebaseService.historyRef.child(id).set({
      'teamId': teamId,

      'scoreChange': scoreChange,

      'reason': reason,

      'timestamp': DateTime.now().millisecondsSinceEpoch,
    });
  }

  Stream<DatabaseEvent> listenHistory() {
    return FirebaseService.historyRef.onValue;
  }
}
