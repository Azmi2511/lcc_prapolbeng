import 'package:firebase_database/firebase_database.dart';

import 'firebase_service.dart';

class RoundService {
  Stream<DatabaseEvent> listenRounds() {
    return FirebaseService.roundsRef.onValue;
  }

  Future<void> createRound({
    required int roundNumber,
    required String title,
    required bool isActive,
  }) async {
    await FirebaseService.roundsRef
        .child('round_$roundNumber')
        .set({
      'roundNumber': roundNumber,
      'title': title,
      'isFinished': false,
      'isActive': isActive,
      'totalQuestions': 10,
      'currentQuestion': 1,
    });
  }

  Future<void> ensureInitialRound() async {
    final snapshot =
        await FirebaseService.roundsRef.get();

    if (!snapshot.exists) {
      await createRound(
        roundNumber: 1,
        title: 'WAJIB',
        isActive: true,
      );
    }
  }

  Future<void> nextRound() async {
    final snapshot =
        await FirebaseService.roundsRef.get();

    if (!snapshot.exists) {
      await createRound(
        roundNumber: 1,
        title: 'WAJIB',
        isActive: true,
      );

      return;
    }

    final rawData =
        Map<dynamic, dynamic>.from(
      snapshot.value as Map,
    );

    int currentRound = 1;

    bool foundActive = false;

    for (final entry in rawData.entries) {
      final value =
          Map<dynamic, dynamic>.from(
        entry.value,
      );

      if (value['isActive'] == true) {
        currentRound =
            value['roundNumber'] ?? 1;

        foundActive = true;

        break;
      }
    }

    if (!foundActive) {
      for (final entry in rawData.entries) {
        final value =
            Map<dynamic, dynamic>.from(
          entry.value,
        );

        if (value['roundNumber'] >
            currentRound) {
          currentRound =
              value['roundNumber'];
        }
      }
    }

    final nextRoundNumber =
        currentRound + 1;

    final Map<String, dynamic> updates =
        {};

    updates[
            'round_$currentRound/isActive'] =
        false;

    updates[
            'round_$currentRound/isFinished'] =
        true;

    if (rawData.containsKey(
      'round_$nextRoundNumber',
    )) {
      updates[
              'round_$nextRoundNumber/isActive'] =
          true;

      updates[
              'round_$nextRoundNumber/isFinished'] =
          false;

      await FirebaseService.roundsRef
          .update(updates);

      return;
    }

    updates['round_$nextRoundNumber'] = {
      'roundNumber': nextRoundNumber,
      'title': 'WAJIB',
      'isFinished': false,
      'isActive': true,
      'totalQuestions': 10,
      'currentQuestion': 1,
    };

    await FirebaseService.roundsRef
        .update(updates);
  }

  Future<void> resetRounds() async {

    await FirebaseService.roundsRef.remove();

    await createRound(
      roundNumber: 1,
      title: 'WAJIB',
      isActive: true,
    );
  }
}