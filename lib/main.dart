import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:lcc_prapolbeng/providers/judge_identity_provider.dart';
import 'package:provider/provider.dart';
import 'package:url_strategy/url_strategy.dart';

import 'firebase_options.dart';

import 'core/constants/app_theme.dart';
import 'core/routes/app_routes.dart';

import 'providers/auth_provider.dart';
import 'providers/team_provider.dart';
import 'providers/buzzer_provider.dart';
import 'providers/timer_provider.dart';
import 'providers/judge_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/round_provider.dart';
import 'providers/history_provider.dart';
import 'providers/question_provider.dart';

import 'services/sound_service.dart';
import 'views/admin/admin_login_view.dart';
import 'views/judge/judge_login_view.dart';
import 'views/buzzer/buzzer_login_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  setPathUrlStrategy();

  await SoundService.instance.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),

        ChangeNotifierProvider(create: (_) => TeamProvider()),

        ChangeNotifierProvider(create: (_) => BuzzerProvider()),

        ChangeNotifierProvider(create: (_) => TimerProvider()),

        ChangeNotifierProvider(create: (_) => JudgeProvider()),

        ChangeNotifierProvider(create: (_) => SettingsProvider()),

        ChangeNotifierProvider(create: (_) => RoundProvider()),

        ChangeNotifierProvider(create: (_) => HistoryProvider()),

        ChangeNotifierProvider(create: (_) => JudgeIdentityProvider()),

        ChangeNotifierProvider(create: (_) => QuestionProvider()),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Cerdas Cermat Pramuka Polbeng',
        theme: AppTheme.darkTheme,
        home: const _AppHome(),
        routes: AppRoutes.routes,
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );
  }
}

class _AppHome extends StatefulWidget {
  const _AppHome();

  @override
  State<_AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends State<_AppHome> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<AuthProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, _) {
        if (authProvider.isLoading) {
          return Scaffold(
            body: Container(
              color: const Color(0xFF161311),
              child: const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation(Color(0xFFE8A793)),
                ),
              ),
            ),
          );
        }

        // Route berdasarkan auth status
        return _routeToAppropriateView(authProvider);
      },
    );
  }

  Widget _routeToAppropriateView(AuthProvider authProvider) {
    if (!authProvider.isAuthenticated) {
      // Show login chooser
      return const _LoginChooserView();
    }

    // Jika sudah login, route berdasarkan role
    switch (authProvider.userType) {
      case 'admin':
        return const AdminLoginView();
      case 'judge':
        return JudgeLoginView(judgeId: authProvider.token ?? '');
      case 'team':
        return BuzzerLoginView(teamId: authProvider.token ?? '');
      default:
        return const _LoginChooserView();
    }
  }
}

// Login Chooser View
class _LoginChooserView extends StatelessWidget {
  const _LoginChooserView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color(0xFF161311),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'CERDAS CERMAT\nPRAMUKA',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFFE8A793),
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 60),
                  const Text(
                    'Pilih Akses',
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                  const SizedBox(height: 48),
                  _LoginButton(
                    label: 'ADMIN',
                    icon: Icons.admin_panel_settings,
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const AdminLoginView(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  _LoginButton(
                    label: 'JURI',
                    icon: Icons.person,
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const JudgeLoginView(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  _LoginButton(
                    label: 'PESERTA',
                    icon: Icons.group,
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const BuzzerLoginView(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LoginButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const _LoginButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 24),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE8A793),
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
