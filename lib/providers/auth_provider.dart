import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/auth_model.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? _currentAuth;
  bool _isAuthenticated = false;
  bool _isLoading = true;

  AuthModel? get currentAuth => _currentAuth;
  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;

  String? get userId => _currentAuth?.userId;
  String? get userType => _currentAuth?.type;
  String? get token => _currentAuth?.token;

  /// Initialize dari SharedPreferences
  Future<void> initialize() async {
    _setLoading(true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final authJson = prefs.getString('auth');

      if (authJson != null) {
        // Parse dari JSON (jika ingin menggunakan json decoding)
        // Untuk sekarang, simpan sebagai string
        _currentAuth = AuthModel(
          userId: prefs.getString('auth_userId') ?? '',
          type: prefs.getString('auth_type') ?? '',
          token: prefs.getString('auth_token') ?? '',
          createdAt: DateTime.parse(prefs.getString('auth_createdAt') ?? DateTime.now().toIso8601String()),
        );
        _isAuthenticated = true;
      }
    } catch (e) {
      print('Error initializing auth: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Login Admin
  Future<bool> loginAdmin(String password) async {
    _setLoading(true);
    try {
      // TODO: Validasi password dengan Firebase
      // Untuk sekarang, gunakan hardcoded atau backend
      if (password.isEmpty) {
        return false;
      }

      _currentAuth = AuthModel(
        userId: 'admin',
        type: 'admin',
        token: password,
        createdAt: DateTime.now(),
      );

      await _saveAuth();
      _isAuthenticated = true;
      notifyListeners();
      return true;
    } catch (e) {
      print('Error login admin: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Login Judge
  Future<bool> loginJudge(String token) async {
    _setLoading(true);

    try {
      if (token.isEmpty) {
        return false;
      }

      final snapshot =
          await FirebaseDatabase.instance
              .ref('judges')
              .get();

      if (!snapshot.exists) {
        return false;
      }

      String? foundJudgeId;

      for (final child in snapshot.children) {
        final data =
            Map<String, dynamic>.from(
              child.value as Map,
            );

        if (data['authToken'] == token) {
          foundJudgeId = child.key;
          break;
        }
      }

      if (foundJudgeId == null) {
        return false;
      }

      _currentAuth = AuthModel(
        userId: foundJudgeId,
        type: 'judge',
        token: token,
        createdAt: DateTime.now(),
      );

      await _saveAuth();

      _isAuthenticated = true;

      notifyListeners();

      return true;
    } catch (e) {
      print('Error login judge: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Login Buzzer Team
  Future<bool> loginTeam(String token) async {
    _setLoading(true);

    try {
      if (token.isEmpty) {
        return false;
      }

      final snapshot =
          await FirebaseDatabase.instance
              .ref('teams')
              .get();

      if (!snapshot.exists) {
        return false;
      }

      String? foundTeamId;

      for (final child in snapshot.children) {
        final data =
            Map<String, dynamic>.from(
              child.value as Map,
            );

        if (data['authToken'] == token) {
          foundTeamId = child.key;
          break;
        }
      }

      if (foundTeamId == null) {
        return false;
      }

      _currentAuth = AuthModel(
        userId: foundTeamId,
        type: 'team',
        token: token,
        createdAt: DateTime.now(),
      );

      await _saveAuth();

      _isAuthenticated = true;

      notifyListeners();

      return true;
    } catch (e) {
      print('Error login team: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Logout
  Future<void> logout() async {
    _setLoading(true);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      _currentAuth = null;
      _isAuthenticated = false;
      notifyListeners();
    } catch (e) {
      print('Error logout: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Simpan auth ke SharedPreferences
  Future<void> _saveAuth() async {
    if (_currentAuth == null) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_userId', _currentAuth!.userId);
    await prefs.setString('auth_type', _currentAuth!.type);
    await prefs.setString('auth_token', _currentAuth!.token);
    await prefs.setString('auth_createdAt', _currentAuth!.createdAt.toIso8601String());
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
