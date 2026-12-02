class SexRatioPrediction {
  const SexRatioPrediction({
    required this.temperatureCelsius,
    required this.species,
    required this.rmu,
    required this.maleFrequency,
    required this.maleFrequencyLow,
    required this.maleFrequencyHigh,
  });

  final double temperatureCelsius;
  final String species;
  final String rmu;
  final double maleFrequency;
  final double maleFrequencyLow;
  final double maleFrequencyHigh;
}
