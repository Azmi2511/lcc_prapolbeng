import 'package:flutter/material.dart';

import '../../views/admin/admin_view.dart';
import '../../views/admin/admin_login_view.dart';
import '../../views/display/display_view.dart';
import '../../views/buzzer/buzzer_view.dart';
import '../../views/buzzer/buzzer_login_view.dart';
import '../../views/judge/judge_view.dart';
import '../../views/judge/judge_login_view.dart';

class AppRoutes {
  static const admin = '/admin';
  static const adminLogin = '/admin-login';
  static const display = '/display';
  static const buzzer = '/buzzer';
  static const buzzerLogin = '/buzzer-login';
  static const judge = '/judge';
  static const judgeLogin = '/judge-login';

  static Map<String, WidgetBuilder> routes = {
    admin: (_) => const AdminView(),
    adminLogin: (_) => const AdminLoginView(),
    display: (_) => const DisplayView(),
    buzzerLogin: (_) => const BuzzerLoginView(),
    judgeLogin: (_) => const JudgeLoginView(),
  };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final name = settings.name;
    if (name == null || name == '/') {
      return MaterialPageRoute(
        builder: (_) => const AdminView(),
        settings: const RouteSettings(name: admin),
      );
    }

    final uri = _extractRouteUri(Uri.parse(name));

    if (uri.path == display ||
        (uri.pathSegments.isNotEmpty &&
            uri.pathSegments[0] == display.substring(1))) {
      return MaterialPageRoute(builder: (_) => const DisplayView());
    }

    if (uri.path == admin ||
        (uri.pathSegments.isNotEmpty &&
            uri.pathSegments[0] == admin.substring(1))) {
      return MaterialPageRoute(builder: (_) => const AdminView());
    }

    if (uri.path == adminLogin ||
        (uri.pathSegments.isNotEmpty &&
            uri.pathSegments[0] == adminLogin.substring(1))) {
      return MaterialPageRoute(builder: (_) => const AdminLoginView());
    }

    if (uri.pathSegments.isNotEmpty && uri.pathSegments[0] == 'buzzer') {
      final teamId = uri.pathSegments.length >= 2 ? uri.pathSegments[1] : null;

      return MaterialPageRoute(
        builder: (_) => teamId != null
            ? BuzzerView(teamId: teamId)
            : _missingParameterScaffold('Team ID required (/buzzer/team1)'),
      );
    }

    if (uri.path == buzzerLogin ||
        (uri.pathSegments.isNotEmpty &&
            uri.pathSegments[0] == buzzerLogin.substring(1))) {
      return MaterialPageRoute(builder: (_) => const BuzzerLoginView());
    }

    if (uri.path == judge ||
        (uri.pathSegments.isNotEmpty &&
            uri.pathSegments[0] == judge.substring(1))) {
      final judgeId = _resolveId(settings.arguments, uri, 'judgeId');

      return MaterialPageRoute(
        builder: (_) => judgeId != null
            ? JudgeView(judgeId: judgeId)
            : _missingParameterScaffold('Judge ID required for JudgeView'),
      );
    }

    if (uri.path == judgeLogin ||
        (uri.pathSegments.isNotEmpty &&
            uri.pathSegments[0] == judgeLogin.substring(1))) {
      return MaterialPageRoute(builder: (_) => const JudgeLoginView());
    }

    return MaterialPageRoute(
      builder: (_) =>
          _missingParameterScaffold('Route not found: ${settings.name}'),
    );
  }

  static Uri _extractRouteUri(Uri uri) {
    if (uri.path == '/' && uri.fragment.isNotEmpty) {
      return Uri.parse(
        uri.fragment.startsWith('/') ? uri.fragment : '/${uri.fragment}',
      );
    }

    return uri;
  }

  static String? _resolveId(Object? arguments, Uri uri, String queryKey) {
    if (arguments is String && arguments.isNotEmpty) {
      return arguments;
    }

    if (uri.queryParameters[queryKey] != null &&
        uri.queryParameters[queryKey]!.isNotEmpty) {
      return uri.queryParameters[queryKey];
    }

    if (uri.pathSegments.length >= 2) {
      return uri.pathSegments[1];
    }

    return null;
  }

  static Widget _missingParameterScaffold(String message) {
    return Scaffold(body: Center(child: Text(message)));
  }
}
