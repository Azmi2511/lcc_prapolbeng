import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/question_model.dart';
import '../services/question_service.dart';

class QuestionProvider extends ChangeNotifier {
  final QuestionService _service = QuestionService();

  List<QuestionModel> _questions = [];
  bool _isLoading = false;
  String? _error;
  bool _initialized = false;

  List<QuestionModel> get questions => _questions;
  bool get isLoading => _isLoading;
  String? get error => _error;

  QuestionModel? get activeQuestion {
    try {
      return _questions.firstWhere((q) => q.isActive);
    } catch (_) {
      return null;
    }
  }

  void initialize() {
    if (_initialized) return;
    _initialized = true;
    listenQuestions();
  }

  void listenQuestions() {
    _setLoading(true);

    _service.listenQuestions().listen(
      (DatabaseEvent event) {
        try {
          final data = event.snapshot.value as Map?;

          if (data == null) {
            _questions = [];
            notifyListeners();
            return;
          }

          final List<QuestionModel> loadedQuestions = [];

          for (final entry in data.entries) {
            loadedQuestions.add(
              QuestionModel.fromMap(entry.key, entry.value),
            );
          }

          _questions = loadedQuestions;
          _error = null;
          _setLoading(false);
        } catch (e) {
          _setError('Failed loading questions');
        }
      },
      onError: (e) {
        _setError('Realtime connection error');
      },
    );
  }

  Future<void> createQuestion(String text, String roundId) async {
    try {
      await _service.createQuestion(text: text, roundId: roundId);
    } catch (e) {
      _setError('Failed to create question');
    }
  }

  Future<void> updateQuestion(String id, String text, String roundId) async {
    try {
      await _service.updateQuestion(id: id, text: text, roundId: roundId);
    } catch (e) {
      _setError('Failed to update question');
    }
  }

  Future<void> deleteQuestion(String id) async {
    try {
      await _service.deleteQuestion(id);
    } catch (e) {
      _setError('Failed to delete question');
    }
  }

  Future<void> setActiveQuestion(String id) async {
    try {
      await _service.setActiveQuestion(id);
    } catch (e) {
      _setError('Failed to set active question');
    }
  }

  Future<void> clearActiveQuestion() async {
    try {
      await _service.clearActiveQuestion();
    } catch (e) {
      _setError('Failed to clear active question');
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String value) {
    _error = value;
    _isLoading = false;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
