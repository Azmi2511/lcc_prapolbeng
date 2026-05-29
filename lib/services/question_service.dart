import 'package:firebase_database/firebase_database.dart';
import 'package:uuid/uuid.dart';

import 'firebase_service.dart';

class QuestionService {
  final _uuid = const Uuid();

  Stream<DatabaseEvent> listenQuestions() {
    return FirebaseService.questionsRef.onValue;
  }

  Future<void> createQuestion({
    required String text,
    required String roundId,
  }) async {
    final id = _uuid.v4();
    await FirebaseService.questionsRef.child(id).set({
      'text': text,
      'roundId': roundId,
      'isActive': false,
    });
  }

  Future<void> updateQuestion({
    required String id,
    required String text,
    required String roundId,
  }) async {
    await FirebaseService.questionsRef.child(id).update({
      'text': text,
      'roundId': roundId,
    });
  }

  Future<void> deleteQuestion(String id) async {
    await FirebaseService.questionsRef.child(id).remove();
  }

  Future<void> setActiveQuestion(String id) async {
    // First, set all questions to inactive
    final snapshot = await FirebaseService.questionsRef.get();
    final data = snapshot.value as Map?;
    
    if (data != null) {
      final Map<String, dynamic> updates = {};
      for (final key in data.keys) {
        updates['$key/isActive'] = (key == id);
      }
      await FirebaseService.questionsRef.update(updates);
    }
  }

  Future<void> clearActiveQuestion() async {
    final snapshot = await FirebaseService.questionsRef.get();
    final data = snapshot.value as Map?;
    
    if (data != null) {
      final Map<String, dynamic> updates = {};
      for (final key in data.keys) {
        updates['$key/isActive'] = false;
      }
      await FirebaseService.questionsRef.update(updates);
    }
  }
}
