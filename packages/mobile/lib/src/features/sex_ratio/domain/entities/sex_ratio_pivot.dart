class SexRatioPivot {
  const SexRatioPivot({
    required this.species,
    required this.rmu,
    required this.pivotCelsius,
    required this.pivotLowCelsius,
    required this.pivotHighCelsius,
    required this.trtCelsius,
    required this.trtLowCelsius,
    required this.trtHighCelsius,
    required this.slopeS,
  });

  final String species;
  final String rmu;
  final double pivotCelsius;
  final double pivotLowCelsius;
  final double pivotHighCelsius;
  final double trtCelsius;
  final double trtLowCelsius;
  final double trtHighCelsius;
  final double slopeS;
}
