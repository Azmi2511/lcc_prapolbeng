import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/team_model.dart';

import '../services/team_service.dart';

class TeamProvider extends ChangeNotifier {
  final TeamService _service = TeamService();

  List<TeamModel> _teams = [];

  bool _isLoading = false;

  String? _error;

  bool _initialized = false;

  List<TeamModel> get teams => _teams;

  List<TeamModel> get activeTeams => _teams.where((t) => t.isActive).toList();

  bool get isLoading => _isLoading;

  String? get error => _error;

  // ========================
  // INITIALIZE
  // ========================

  void initialize() {
    if (_initialized) return;

    _initialized = true;

    listenTeams();
  }

  // ========================
  // REALTIME LISTENER
  // ========================

  void listenTeams() {
    _setLoading(true);

    _service.listenTeams().listen(
      (DatabaseEvent event) {
        try {
          final data = event.snapshot.value as Map?;

          if (data == null) {
            _teams = [];

            notifyListeners();

            return;
          }

          final List<TeamModel> loadedTeams = [];

          for (final entry in data.entries) {
            loadedTeams.add(TeamModel.fromMap(entry.key, entry.value));
          }

          // SORT RANKING
          loadedTeams.sort((a, b) => b.totalScore.compareTo(a.totalScore));

          _teams = loadedTeams;

          _error = null;

          _setLoading(false);
        } catch (e) {
          _setError('Failed loading teams');
        }
      },

      onError: (e) {
        _setError('Realtime connection error');
      },
    );
  }

  // ========================
  // CRUD
  // ========================

  Future<void> addScore({required String teamId, required int amount}) async {
    try {
      await _service.addScore(teamId: teamId, amount: amount);
    } catch (e) {
      _setError('Failed add score');
    }
  }

  Future<void> reduceScore({
    required String teamId,
    required int amount,
  }) async {
    try {
      await _service.reduceScore(teamId: teamId, amount: amount);
    } catch (e) {
      _setError('Failed reduce score');
    }
  }

  Future<void> resetAllScores() async {
    try {
      await _service.resetAllScores();
    } catch (e) {
      _setError('Failed reset scores');
    }
  }

  Future<void> updateTeam({
    required String teamId,
    required String name,
    required String schoolName,
  }) async {
    try {
      await _service.updateTeam(
        teamId: teamId,
        name: name,
        schoolName: schoolName,
      );
    } catch (e) {
      _setError('Failed to update team');
    }
  }

  Future<void> deleteTeam(String teamId) async {
    try {
      await _service.deleteTeam(teamId);
    } catch (e) {
      _setError('Failed to delete team');
    }
  }

  Future<void> toggleTeamActive(String teamId, bool isActive) async {
    try {
      if (isActive) {
        await _service.activateTeam(teamId);
      } else {
        await _service.deactivateTeam(teamId);
      }
    } catch (e) {
      _setError('Failed to toggle active status');
    }
  }

  Future<String?> createTeam({
    required String teamId,
    required String name,
    required String schoolName,
    required String colorHex,
  }) async {
    try {
      final token = await _service.createTeam(
        teamId: teamId,
        name: name,
        schoolName: schoolName,
        colorHex: colorHex,
      );
      return token;
    } catch (e) {
      _setError('Failed to create team');
      return null;
    }
  }

  // ========================
  // HELPERS
  // ========================

  TeamModel? getLeader() {
    if (_teams.isEmpty) return null;

    return _teams.first;
  }

  TeamModel? getTeamById(String id) {
    try {
      return _teams.firstWhere((team) => team.id == id);
    } catch (e) {
      return null;
    }
  }

  int getTeamRank(String id) {
    final index = _teams.indexWhere((e) => e.id == id);

    return index + 1;
  }

  // ========================
  // STATE
  // ========================

  void _setLoading(bool value) {
    _isLoading = value;

    notifyListeners();
  }

  void _setError(String value) {
    _error = value;

    _isLoading = false;

    notifyListeners();
  }

  void clearError() {
    _error = null;

    notifyListeners();
  }
}
