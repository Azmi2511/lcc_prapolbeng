import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/buzzer_model.dart';
import '../services/buzzer_service.dart';
import '../services/sound_service.dart';

class BuzzerProvider extends ChangeNotifier {
  final BuzzerService _firebaseService = BuzzerService();

  BuzzerModel _buzzer = BuzzerModel.initial();

  bool _isPressing = false;
  bool _initialized = false;

   String _lastWinnerId = '';

  BuzzerModel get buzzer => _buzzer;
  bool get isPressing => _isPressing;

  void initialize() {
    if (_initialized) return;
    _initialized = true;
    _listenBuzzer();
  }

  void _listenBuzzer() {
    _firebaseService.listenBuzzer().listen((DatabaseEvent event) {
      final data = event.snapshot.value as Map?;
      if (data == null) return;
      final newBuzzer = BuzzerModel.fromMap(data);

      final newWinnerId =
          newBuzzer.winnerTeamId;

      if (newWinnerId.isNotEmpty &&
          newWinnerId != _lastWinnerId) {

        _lastWinnerId = newWinnerId;

        SoundService.instance.playBuzzer();
      }

      if (newWinnerId.isEmpty) {
        _lastWinnerId = '';
      }

      _buzzer = newBuzzer;
      notifyListeners();
    });
  }

  Future<bool> activateBuzzer() async {
    return await _firebaseService.activateBuzzer();
  }

  Future<bool> pressBuzzer(String teamId) async {
    if (_isPressing) return false;

    _isPressing = true;
    notifyListeners();

    bool success = await _firebaseService.pressBuzzer(teamId);

    _isPressing = false;
    notifyListeners();

    return success;
  }

  Future<void> resetBuzzer() async {
    await _firebaseService.resetBuzzer();
  }

  bool isWinner(String teamId) {
    return _buzzer.winnerTeamId == teamId;
  }

  bool isLocked() {
    return _buzzer.isLocked;
  }

  bool canPress() {
    return _buzzer.isActive && !_buzzer.isLocked;
  }
}
