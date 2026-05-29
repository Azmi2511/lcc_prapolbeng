class AuthModel {
  final String userId;
  final String type; // 'admin', 'judge', 'team'
  final String token;
  final DateTime createdAt;

  AuthModel({
    required this.userId,
    required this.type,
    required this.token,
    required this.createdAt,
  });

  factory AuthModel.fromMap(Map<dynamic, dynamic> map) {
    return AuthModel(
      userId: map['userId'] ?? '',
      type: map['type'] ?? '',
      token: map['token'] ?? '',
      createdAt: DateTime.parse(
        map['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'type': type,
      'token': token,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

class TokenGenerator {
  /// Generate 4-digit numeric token untuk buzzer (mudah diingat)
  static String generateBuzzerToken() {
    final random = DateTime.now().millisecondsSinceEpoch % 10000;
    return random.toString().padLeft(4, '0');
  }

  /// Generate 6-character alphanumeric token untuk judge
  static String generateJudgeToken() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    String result = '';
    for (int i = 0; i < 6; i++) {
      result +=
          chars[(DateTime.now().millisecondsSinceEpoch ~/ (i + 1)) %
              chars.length];
    }
    return result;
  }

  /// Generate 8-character token untuk admin
  static String generateAdminToken() {
    const chars =
        'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    String result = '';
    for (int i = 0; i < 8; i++) {
      result +=
          chars[(DateTime.now().millisecondsSinceEpoch ~/ (i + 1)) %
              chars.length];
    }
    return result;
  }
}
