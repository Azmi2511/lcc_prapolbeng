import '../core/enums/timer_state.dart';

class TimerModel {

  final int duration;

  final int remainingSeconds;

  final bool isRunning;

  final TimerState state;

  final int startedAt;

  TimerModel({
    required this.duration,
    required this.remainingSeconds,
    required this.isRunning,
    required this.state,
    required this.startedAt,
  });

  bool get isDanger {
    return remainingSeconds <= 5;
  }

  bool get isWarning {
    return remainingSeconds <= 10;
  }

  factory TimerModel.initial() {

    return TimerModel(
      duration: 30,
      remainingSeconds: 30,
      isRunning: false,
      state: TimerState.idle,
      startedAt: 0,
    );
  }

  factory TimerModel.fromMap(
    Map<dynamic, dynamic> map,
  ) {

    return TimerModel(
      duration: map['duration'] ?? 30,

      remainingSeconds:
          map['remainingSeconds'] ?? 30,

      isRunning:
          map['isRunning'] ?? false,

      state: TimerState.values.firstWhere(
        (e) =>
            e.name ==
            (map['state'] ?? 'idle'),
      ),

      startedAt: map['startedAt'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {

    return {
      'duration': duration,
      'remainingSeconds':
          remainingSeconds,
      'isRunning': isRunning,
      'state': state.name,
      'startedAt': startedAt,
    };
  }

  TimerModel copyWith({
    int? duration,
    int? remainingSeconds,
    bool? isRunning,
    TimerState? state,
    int? startedAt,
  }) {

    return TimerModel(
      duration: duration ?? this.duration,
      remainingSeconds:
          remainingSeconds ??
              this.remainingSeconds,
      isRunning:
          isRunning ?? this.isRunning,
      state: state ?? this.state,
      startedAt:
          startedAt ?? this.startedAt,
    );
  }
}