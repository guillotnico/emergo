class DashboardStats {
  const DashboardStats({
    required this.totalNests,
    required this.activeIncubations,
    required this.hatchedThisWeek,
  });

  final int totalNests;
  final int activeIncubations;
  final int hatchedThisWeek;
}
