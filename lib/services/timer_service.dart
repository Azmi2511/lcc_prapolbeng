import 'dart:async';

import 'package:firebase_database/firebase_database.dart';

import 'firebase_service.dart';
import 'sound_service.dart';

class TimerService {
  TimerService._internal();

  static final TimerService _instance =
      TimerService._internal();

  factory TimerService() => _instance;

  Timer? _timer;

  bool _timeUpPlayed = false;

  bool _secondsPlayed = false;

  Stream<DatabaseEvent> listenTimer() {
    return FirebaseService.timerRef.onValue;
  }

  Future<void> startTimer({
    required int duration,
  }) async {

    _timeUpPlayed = false;
    _secondsPlayed = false;

    await FirebaseService.timerRef.set({
      'duration': duration,
      'remainingSeconds': duration,
      'isRunning': true,
      'state': 'running',
      'startedAt':
          DateTime.now()
              .millisecondsSinceEpoch,
    });

    _startCountdown();
  }

  void _startCountdown() {

    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) async {

        final snapshot =
            await FirebaseService
                .timerRef
                .get();

        final data =
            snapshot.value as Map?;

        if (data == null) return;

        int remaining =
            data['remainingSeconds'] ?? 0;

        final isRunning =
            data['isRunning'] ?? false;

        if (!isRunning) {
          timer.cancel();
          return;
        }

        remaining--;

        await FirebaseService
            .timerRef
            .update({
          'remainingSeconds':
              remaining,
        });

        if (remaining == 3) {
          if (!_secondsPlayed) {
            _secondsPlayed = true;

            unawaited(
              SoundService.instance
                  .playSeconds(),
            );
          }
        } 
        
        if (remaining <= 0) {

          if (!_timeUpPlayed) {

            _timeUpPlayed = true;

            unawaited(
              SoundService.instance
                  .playTimeUp(),
            );
          }

          await FirebaseService
              .timerRef
              .update({
            'state': 'finished',
            'isRunning': false,
          });

          timer.cancel();

          return;
        }
      },
    );
  }

  Future<void> pauseTimer() async {

    _timer?.cancel();

    await FirebaseService
        .timerRef
        .update({
      'isRunning': false,
      'state': 'paused',
    });
  }

  Future<void> resumeTimer() async {

    _timer?.cancel();

    await FirebaseService
        .timerRef
        .update({
      'isRunning': true,
      'state': 'running',
    });

    _startCountdown();
  }

  Future<void> resetTimer() async {

    _timer?.cancel();

    _timeUpPlayed = false;
    _secondsPlayed = false;

    await FirebaseService
        .timerRef
        .set({
      'duration': 30,
      'remainingSeconds': 30,
      'isRunning': false,
      'state': 'idle',
      'startedAt': 0,
    });
  }
}