class NestAnalysis {
  const NestAnalysis({
    required this.nestId,
    required this.species,
    required this.rmu,
    required this.readingCount,
    required this.incubationLengthMinutes,
    required this.tspBeginMinutes,
    required this.tspEndMinutes,
    required this.tspLengthMinutes,
    required this.tspMeanTemperatureCelsius,
    required this.tspGrowthWeightedTempCelsius,
    required this.maxTemperatureCelsius,
    this.maleFrequency,
  });

  final String nestId;
  final String species;
  final String rmu;
  final int readingCount;
  final double incubationLengthMinutes;
  final double tspBeginMinutes;
  final double tspEndMinutes;
  final double tspLengthMinutes;
  final double tspMeanTemperatureCelsius;
  final double tspGrowthWeightedTempCelsius;
  final double maxTemperatureCelsius;
  final double? maleFrequency;
}
