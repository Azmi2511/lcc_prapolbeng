import 'package:flutter/material.dart';

class AdminHeader extends StatelessWidget {
  const AdminHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF231F1D),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF51443E),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              Container(
                width: 10,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFDB3C),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      'CERDAS CERMAT DIGITAL',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFEAE1DD),
                        letterSpacing: 1.4,
                        height: 1,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'LOKAPRAPOL 2026',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 3,
                        color: Colors.amber[300],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}