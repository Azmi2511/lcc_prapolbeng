import 'package:flutter/material.dart';

class VoteLockedOverlay extends StatelessWidget {
  const VoteLockedOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF151312).withOpacity(0.95),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.how_to_vote_rounded,
              size: 100,
              color: Color(0xFFE8A793),
            ),
            SizedBox(height: 32),
            Text(
              'VOTE\nTERKIRIM',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w900,
                color: Color(0xFFE8A793),
                letterSpacing: 4.0,
                height: 1.2,
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Menunggu juri lainnya...',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}