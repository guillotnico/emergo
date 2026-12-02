class SeasonPoint {
  const SeasonPoint({
    required this.layingMinuteFromStart,
    required this.incubationLengthMinutes,
    required this.tspTemperatureCelsius,
    required this.maleFrequency,
  });

  final double layingMinuteFromStart;
  final double? incubationLengthMinutes;
  final double? tspTemperatureCelsius;
  final double? maleFrequency;

  double get layingDayFromStart => layingMinuteFromStart / 1440.0;
}
