import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/timer_model.dart';

import '../services/timer_service.dart';

class TimerProvider extends ChangeNotifier {
  final TimerService _service = TimerService();

  TimerModel _timer = TimerModel.initial();

  bool _initialized = false;

  TimerModel get timer => _timer;

  // ========================
  // INITIALIZE
  // ========================

  void initialize() {
    if (_initialized) return;

    _initialized = true;

    listenTimer();
  }

  // ========================
  // REALTIME
  // ========================

  void listenTimer() {
    _service.listenTimer().listen((DatabaseEvent event) {
      final data = event.snapshot.value as Map?;

      if (data == null) return;

      _timer = TimerModel.fromMap(data);

      notifyListeners();
    });
  }

  // ========================
  // ACTIONS
  // ========================

  Future<void> startTimer(int duration) async {
    await _service.startTimer(duration: duration);
  }

  Future<void> pauseTimer() async {
    await _service.pauseTimer();
  }

  Future<void> resumeTimer() async {
    await _service.resumeTimer();
  }

  Future<void> resetTimer() async {
    await _service.resetTimer();
  }

  // ========================
  // HELPERS
  // ========================

  bool isRunning() {
    return _timer.isRunning;
  }

  bool isDanger() {
    return _timer.isDanger;
  }

  bool isWarning() {
    return _timer.isWarning;
  }
}
