class RmuInfo {
  const RmuInfo({
    required this.rmu,
    required this.sampleRows,
    required this.sampleSexed,
  });

  final String rmu;
  final int sampleRows;
  final int sampleSexed;
}

class SpeciesWithRmus {
  const SpeciesWithRmus({
    required this.species,
    required this.rmus,
  });

  final String species;
  final List<RmuInfo> rmus;
}
