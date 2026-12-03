import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/r_service.dart';

class SpeciesEndpoint extends Endpoint {
  Future<SpeciesListing> listTsd(Session session) async {
    final r = RService();
    try {
      final result = await r.listSpecies();
      return SpeciesListing(
        species: result.species
            .map((s) => SpeciesWithRmus(
                  species: s.species,
                  rmus: s.rmus
                      .map((r) => RmuInfo(
                            rmu: r.rmu,
                            sampleRows: r.sampleRows,
                            sampleSexed: r.sampleSexed,
                          ))
                      .toList(),
                ))
            .toList(),
      );
    } finally {
      r.close();
    }
  }
}
