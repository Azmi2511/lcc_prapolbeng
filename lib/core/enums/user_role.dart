enum UserRole {
  admin,
  judge,
  team,
  guest;

  bool get isAdmin => this == UserRole.admin;
  bool get isJudge => this == UserRole.judge;
  bool get isTeam => this == UserRole.team;
  bool get isGuest => this == UserRole.guest;

  static UserRole fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'admin':
        return UserRole.admin;
      case 'judge':
        return UserRole.judge;
      case 'team':
        return UserRole.team;
      default:
        return UserRole.guest;
    }
  }
}
