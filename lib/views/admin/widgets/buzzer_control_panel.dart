import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/buzzer_provider.dart';

class BuzzerControlPanel extends StatelessWidget {
  const BuzzerControlPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BuzzerProvider>();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1B1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'BUZZER CONTROL',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE8A793),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, letterSpacing: 1.0),
                  ),
                  icon: const Icon(Icons.notifications_active_outlined, size: 24),
                  label: const Text('UNLOCK ALL'),
                  onPressed: () => provider.activateBuzzer(),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2A2625),
                    foregroundColor: Colors.white60,
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, letterSpacing: 1.0),
                  ),
                  icon: const Icon(Icons.lock_outline_rounded, size: 22),
                  label: const Text('LOCK ALL'),
                  onPressed: () => provider.resetBuzzer(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}