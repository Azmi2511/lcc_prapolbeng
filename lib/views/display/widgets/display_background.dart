import 'package:flutter/material.dart';

class DisplayBackground
    extends StatelessWidget {

  const DisplayBackground({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      decoration: const BoxDecoration(

        gradient: LinearGradient(

          begin: Alignment.topLeft,

          end: Alignment.bottomRight,

          colors: [

            Color(0xFF000000),

            Color(0xFF071A07),

            Color(0xFF000000),
          ],
        ),
      ),
    );
  }
}