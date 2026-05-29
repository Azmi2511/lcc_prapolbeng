import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class SoundService {
  SoundService._();

  static final SoundService instance = SoundService._();

  final AudioPlayer _correctPlayer = AudioPlayer();
  final AudioPlayer _wrongPlayer = AudioPlayer();
  final AudioPlayer _seconds = AudioPlayer();
  final AudioPlayer _timeUpPlayer = AudioPlayer();
  final AudioPlayer _buzzerPlayer = AudioPlayer();

  bool _initialized = false;

  /// Initialize audio service.
  /// Errors are caught silently so a mobile browser audio restriction
  /// will NOT crash the app before runApp() is called.
  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    // Mobile browsers (especially iOS Safari) block audio pre-loading
    // due to autoplay policy. We skip pre-loading on web to avoid crashes.
    // Audio will be loaded lazily on first play instead.
    if (kIsWeb) return;

    try {
      await _correctPlayer.setSource(AssetSource('audio/benar.wav'));
      await _wrongPlayer.setSource(AssetSource('audio/salah.wav'));
      await _seconds.setSource(AssetSource('audio/3_second.wav'));
      await _timeUpPlayer.setSource(AssetSource('audio/timeout.wav'));
      await _buzzerPlayer.setSource(AssetSource('audio/buzzer.wav'));
    } catch (e) {
      debugPrint('SoundService: audio pre-load failed (non-fatal): $e');
    }
  }

  Future<void> playCorrect() async {
    try {
      await _correctPlayer.stop();
      await _correctPlayer.play(AssetSource('audio/benar.wav'));
    } catch (e) {
      debugPrint('SoundService: playCorrect error: $e');
    }
  }

  Future<void> playWrong() async {
    try {
      await _wrongPlayer.stop();
      await _wrongPlayer.play(AssetSource('audio/salah.wav'));
    } catch (e) {
      debugPrint('SoundService: playWrong error: $e');
    }
  }

  Future<void> playSeconds() async {
    try {
      await _seconds.stop();
      await _seconds.play(AssetSource('audio/3_second.wav'));
    } catch (e) {
      debugPrint('SoundService: playSeconds error: $e');
    }
  }

  Future<void> playTimeUp() async {
    try {
      await _timeUpPlayer.stop();
      await _timeUpPlayer.play(AssetSource('audio/timeout.wav'));
    } catch (e) {
      debugPrint('SoundService: playTimeUp error: $e');
    }
  }

  Future<void> playBuzzer() async {
    try {
      await _buzzerPlayer.stop();
      await _buzzerPlayer.play(AssetSource('audio/buzzer.wav'));
    } catch (e) {
      debugPrint('SoundService: playBuzzer error: $e');
    }
  }
}
