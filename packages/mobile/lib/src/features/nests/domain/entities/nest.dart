class Nest {
  const Nest({
    required this.id,
    required this.label,
    required this.layingDate,
    this.predictedHatchDate,
  });

  final String id;
  final String label;
  final DateTime layingDate;
  final DateTime? predictedHatchDate;
}
