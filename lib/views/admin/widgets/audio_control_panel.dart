import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class AudioControlPanel extends StatefulWidget {
  const AudioControlPanel({super.key});

  @override
  State<AudioControlPanel> createState() =>
      _AudioControlPanelState();
}

class _AudioControlPanelState
    extends State<AudioControlPanel> {

  final AudioPlayer _player = AudioPlayer();

  final Map<String, bool> _soundStates = {
    'benar': false,
    'salah': false,
    'waktu_habis': false,
    'buzzer': false,
  };

  Future<void> _playSoundEffect(
    String soundType,
  ) async {

    final Map<String, String> soundFiles = {
      'benar': 'audio/benar.wav',
      'salah': 'audio/salah.wav',
      'waktu_habis': 'audio/timeout.wav',
      'buzzer': 'audio/buzzer.wav',
    };

    setState(() {
      _soundStates[soundType] = true;
    });

    try {
      await _player.stop();
      // AssetSource is the correct way to reference Flutter assets on web
      await _player.play(AssetSource(soundFiles[soundType]!));
    } catch (e) {
      debugPrint('AudioControlPanel: play error ($soundType): $e');
    }

    Future.delayed(
      const Duration(milliseconds: 500),
      () {
        if (mounted) {
          setState(() {
            _soundStates[soundType] = false;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF231F1D),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF51443E),
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          const Text(
            'AUDIO CONTROL',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 18,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
              color: Color(0xFFEAE1DD),
            ),
          ),

          const SizedBox(height: 20),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [

              _SoundButton(
                label: 'Benar',
                isActive:
                    _soundStates['benar'] ??
                        false,
                onPressed: () =>
                    _playSoundEffect(
                  'benar',
                ),
                color:
                    const Color(0xFF00E1AB),
              ),

              _SoundButton(
                label: 'Salah',
                isActive:
                    _soundStates['salah'] ??
                        false,
                onPressed: () =>
                    _playSoundEffect(
                  'salah',
                ),
                color:
                    const Color(0xFFFFB4AB),
              ),

              _SoundButton(
                label: 'Waktu Habis',
                isActive: _soundStates[
                        'waktu_habis'] ??
                    false,
                onPressed: () =>
                    _playSoundEffect(
                  'waktu_habis',
                ),
                color:
                    const Color(0xFFFFDB3C),
              ),

              _SoundButton(
                label: 'Buzzer',
                isActive: _soundStates['buzzer'] ?? false,
                onPressed: () =>
                    _playSoundEffect(
                  'buzzer',
                ),
                color:
                    const Color(0xFFB4B4B4),
              )
            ],
          ),
        ],
      ),
    );
  }
}

class _SoundButton extends StatelessWidget {

  final String label;
  final bool isActive;
  final VoidCallback onPressed;
  final Color color;

  const _SoundButton({
    required this.label,
    required this.isActive,
    required this.onPressed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,

        style: ElevatedButton.styleFrom(
          elevation: 0,

          backgroundColor: isActive
              ? color
              : const Color(0xFF2E2927),

          foregroundColor: isActive
              ? Colors.black
              : color,

          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(12),
          ),

          side: BorderSide(
            color: color.withOpacity(0.6),
          ),
        ),

        child: Text(
          label.toUpperCase(),

          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}