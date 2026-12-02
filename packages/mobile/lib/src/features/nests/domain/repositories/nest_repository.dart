import 'package:core/core.dart';

import '../entities/nest.dart';

abstract interface class NestRepository {
  Future<Result<List<Nest>>> listNests();
  Future<Result<Nest>> getNest(String id);
}
