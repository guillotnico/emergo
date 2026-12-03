class DataloggerUncertainty {
  const DataloggerUncertainty({
    required this.maxTimeMinutes,
    required this.sampleRateMinutes,
    required this.accuracyCelsius,
    required this.resolutionCelsius,
    required this.widthCelsius,
  });

  final double maxTimeMinutes;
  final double sampleRateMinutes;
  final double accuracyCelsius;
  final double resolutionCelsius;
  final double widthCelsius;
}
