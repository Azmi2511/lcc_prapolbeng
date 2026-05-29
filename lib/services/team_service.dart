import 'package:firebase_database/firebase_database.dart';

import 'firebase_service.dart';
import '../models/auth_model.dart';

class TeamService {
  Stream<DatabaseEvent> listenTeams() {
    return FirebaseService.teamsRef.onValue;
  }

  Future<String> createTeam({
    required String teamId,
    required String name,
    required String schoolName,
    required String colorHex,
  }) async {
    // Generate auth token untuk buzzer
    final authToken = TokenGenerator.generateBuzzerToken();

    await FirebaseService.teamsRef.child(teamId).set({
      'name': name,
      'schoolName': schoolName,
      'score': 0,
      'bonusPoint': 0,
      'penaltyPoint': 0,
      'buzzerStatus': 'waiting',
      'colorHex': colorHex,
      'isActive': true,
      'authToken': authToken,
    });

    return authToken;
  }

  Future<void> addScore({required String teamId, required int amount}) async {
    final ref = FirebaseService.teamsRef.child(teamId);

    await ref.runTransaction((currentData) {
      if (currentData == null) {
        return Transaction.abort();
      }

      final Map data = Map<String, dynamic>.from(currentData as Map);

      final int currentScore = (data['score'] ?? 0).toInt();

      data['score'] = currentScore + amount;

      return Transaction.success(data);
    });
  }

  Future<void> reduceScore({
    required String teamId,
    required int amount,
  }) async {
    final ref = FirebaseService.teamsRef.child(teamId);

    await ref.runTransaction((currentData) {
      if (currentData == null) {
        return Transaction.abort();
      }

      final Map data = Map<String, dynamic>.from(currentData as Map);

      final int currentScore = (data['score'] ?? 0).toInt();

      data['score'] = currentScore - amount;

      return Transaction.success(data);
    });
  }

  Future<void> resetAllScores() async {
    final snapshot = await FirebaseService.teamsRef.get();

    final data = snapshot.value as Map?;

    if (data == null) return;

    final Map<String, dynamic> updates = {};

    for (final entry in data.entries) {
      updates['${entry.key}/score'] = 0;

      updates['${entry.key}/bonusPoint'] = 0;

      updates['${entry.key}/penaltyPoint'] = 0;
    }

    await FirebaseService.teamsRef.update(updates);
  }

  Future<void> updateBuzzerStatus({
    required String teamId,
    required String status,
  }) async {
    await FirebaseService.teamsRef.child(teamId).update({
      'buzzerStatus': status,
    });
  }

  Future<void> deactivateTeam(String teamId) async {
    await FirebaseService.teamsRef.child(teamId).update({'isActive': false});
  }

  Future<void> activateTeam(String teamId) async {
    await FirebaseService.teamsRef.child(teamId).update({'isActive': true});
  }

  Future<void> updateTeam({
    required String teamId,
    required String name,
    required String schoolName,
  }) async {
    await FirebaseService.teamsRef.child(teamId).update({
      'name': name,
      'schoolName': schoolName,
    });
  }

  Future<void> deleteTeam(String teamId) async {
    await FirebaseService.teamsRef.child(teamId).remove();
  }
}
