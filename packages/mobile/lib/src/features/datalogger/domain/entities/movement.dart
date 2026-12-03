class AccelerometerReading {
  const AccelerometerReading({
    required this.secondsFromStart,
    required this.x,
    required this.y,
    required this.z,
  });

  final double secondsFromStart;
  final double x;
  final double y;
  final double z;
}

class MovementPoint {
  const MovementPoint({
    required this.secondsFromStart,
    required this.movementStandardized,
    required this.isPeak,
  });

  final double secondsFromStart;
  final double? movementStandardized;
  final bool isPeak;
}

class MovementAnalysis {
  const MovementAnalysis({
    required this.inputPoints,
    required this.pointCount,
    required this.daysQuiet,
    required this.windowSize,
    required this.points,
  });

  final int inputPoints;
  final int pointCount;
  final double daysQuiet;
  final int windowSize;
  final List<MovementPoint> points;
}
