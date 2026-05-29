import '../core/enums/buzzer_status.dart';

class TeamModel {
  final String id;

  final String name;
  final String schoolName;

  final int score;

  final int bonusPoint;

  final int penaltyPoint;

  final BuzzerStatus buzzerStatus;

  final String colorHex;

  final bool isActive;

  final String authToken;

  TeamModel({
    required this.id,
    required this.name,
    required this.schoolName,
    required this.score,
    required this.bonusPoint,
    required this.penaltyPoint,
    required this.buzzerStatus,
    required this.colorHex,
    required this.isActive,
    required this.authToken,
  });

  int get totalScore {
    return score + bonusPoint - penaltyPoint;
  }

  factory TeamModel.initial() {
    return TeamModel(
      id: '',
      name: '',
      schoolName: '',
      score: 0,
      bonusPoint: 0,
      penaltyPoint: 0,
      buzzerStatus: BuzzerStatus.waiting,
      colorHex: '#39FF14',
      isActive: true,
      authToken: '',
    );
  }

  factory TeamModel.fromMap(String id, Map<dynamic, dynamic> map) {
    return TeamModel(
      id: id,

      name: map['name'] ?? '',
      schoolName: map['schoolName'] ?? '',

      score: map['score'] ?? 0,

      bonusPoint: map['bonusPoint'] ?? 0,

      penaltyPoint: map['penaltyPoint'] ?? 0,

      buzzerStatus: BuzzerStatus.values.firstWhere(
        (e) => e.name == (map['buzzerStatus'] ?? 'waiting'),
      ),

      colorHex: map['colorHex'] ?? '#39FF14',

      authToken: map['authToken'] ?? '',
      isActive: map['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'schoolName': schoolName,
      'score': score,
      'bonusPoint': bonusPoint,
      'penaltyPoint': penaltyPoint,
      'buzzerStatus': buzzerStatus.name,
      'colorHex': colorHex,
      'isActive': isActive,
      'authToken': authToken,
    };
  }

  TeamModel copyWith({
    String? id,
    String? name,
    String? schoolName,
    int? score,
    int? bonusPoint,
    int? penaltyPoint,
    BuzzerStatus? buzzerStatus,
    String? colorHex,
    bool? isActive,
    String? authToken,
  }) {
    return TeamModel(
      id: id ?? this.id,
      name: name ?? this.name,
      schoolName: schoolName ?? this.schoolName,
      score: score ?? this.score,
      bonusPoint: bonusPoint ?? this.bonusPoint,
      penaltyPoint: penaltyPoint ?? this.penaltyPoint,
      buzzerStatus: buzzerStatus ?? this.buzzerStatus,
      colorHex: colorHex ?? this.colorHex,
      isActive: isActive ?? this.isActive,
      authToken: authToken ?? this.authToken,
    );
  }
}
