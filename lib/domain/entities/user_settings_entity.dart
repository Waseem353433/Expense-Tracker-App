class UserSettingsEntity {
  final String userName;
  final double monthlyBudget;

  const UserSettingsEntity({
    required this.userName,
    required this.monthlyBudget,
  });

  bool get isOnboarded => userName.trim().isNotEmpty;
}
