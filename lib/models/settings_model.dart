class SettingsModel {

  final int currentRound;

  final bool buzzerEnabled;

  final bool timerEnabled;

  final bool autoScoring;

  final bool showAnimation;

  SettingsModel({
    required this.currentRound,
    required this.buzzerEnabled,
    required this.timerEnabled,
    required this.autoScoring,
    required this.showAnimation,
  });

  factory SettingsModel.initial() {

    return SettingsModel(
      currentRound: 1,
      buzzerEnabled: true,
      timerEnabled: true,
      autoScoring: true,
      showAnimation: true,
    );
  }

  factory SettingsModel.fromMap(
    Map<dynamic, dynamic> map,
  ) {

    return SettingsModel(
      currentRound:
          map['currentRound'] ?? 1,

      buzzerEnabled:
          map['buzzerEnabled'] ?? true,

      timerEnabled:
          map['timerEnabled'] ?? true,

      autoScoring:
          map['autoScoring'] ?? true,

      showAnimation:
          map['showAnimation'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {

    return {
      'currentRound': currentRound,
      'buzzerEnabled': buzzerEnabled,
      'timerEnabled': timerEnabled,
      'autoScoring': autoScoring,
      'showAnimation': showAnimation,
    };
  }

  SettingsModel copyWith({
    int? currentRound,
    bool? buzzerEnabled,
    bool? timerEnabled,
    bool? autoScoring,
    bool? showAnimation,
  }) {

    return SettingsModel(
      currentRound:
          currentRound ?? this.currentRound,

      buzzerEnabled:
          buzzerEnabled ??
              this.buzzerEnabled,

      timerEnabled:
          timerEnabled ??
              this.timerEnabled,

      autoScoring:
          autoScoring ??
              this.autoScoring,

      showAnimation:
          showAnimation ??
              this.showAnimation,
    );
  }
}