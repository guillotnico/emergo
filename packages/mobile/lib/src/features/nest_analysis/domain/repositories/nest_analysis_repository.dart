import 'package:core/core.dart';

import '../entities/nest_analysis.dart';
import '../entities/nest_reading.dart';

abstract interface class NestAnalysisRepository {
  Future<Result<NestAnalysis>> analyze({
    required String nestId,
    required List<NestReading> readings,
    String? species,
    String? rmu,
  });
}
