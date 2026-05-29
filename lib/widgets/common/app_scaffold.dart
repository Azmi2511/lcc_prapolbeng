import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class AppScaffold
    extends StatelessWidget {

  final Widget child;

  final PreferredSizeWidget? appBar;

  final Widget? drawer;

  const AppScaffold({
    super.key,
    required this.child,
    this.appBar,
    this.drawer,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          AppColors.background,

      appBar: appBar,

      drawer: drawer,

      body: SafeArea(
        child: child,
      ),
    );
  }
}