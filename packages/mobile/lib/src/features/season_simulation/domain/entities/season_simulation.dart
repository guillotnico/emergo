import 'season_point.dart';

class SeasonSimulation {
  const SeasonSimulation({
    required this.species,
    required this.rmu,
    required this.skipHours,
    required this.inputPoints,
    required this.pointCount,
    required this.points,
  });

  final String species;
  final String rmu;
  final int skipHours;
  final int inputPoints;
  final int pointCount;
  final List<SeasonPoint> points;
}
