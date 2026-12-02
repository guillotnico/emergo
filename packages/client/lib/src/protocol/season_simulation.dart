/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:emergo_client/src/protocol/protocol.dart' as _iyxn3951;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import 'season_point.dart' as _iezg90em;

abstract class SeasonSimulation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SeasonSimulation._({
    required this.species,
    required this.rmu,
    required this.skipHours,
    required this.inputPoints,
    required this.pointCount,
    required this.points,
  });

  factory SeasonSimulation({
    required String species,
    required String rmu,
    required int skipHours,
    required int inputPoints,
    required int pointCount,
    required List<_iezg90em.SeasonPoint> points,
  }) = _SeasonSimulationImpl;

  factory SeasonSimulation.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeasonSimulation(
      species: jsonSerialization['species'] as String,
      rmu: jsonSerialization['rmu'] as String,
      skipHours: jsonSerialization['skipHours'] as int,
      inputPoints: jsonSerialization['inputPoints'] as int,
      pointCount: jsonSerialization['pointCount'] as int,
      points: _iyxn3951.Protocol().deserialize<List<_iezg90em.SeasonPoint>>(
        jsonSerialization['points'],
      ),
    );
  }

  String species;

  String rmu;

  int skipHours;

  int inputPoints;

  int pointCount;

  List<_iezg90em.SeasonPoint> points;

  /// Returns a shallow copy of this [SeasonSimulation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SeasonSimulation copyWith({
    String? species,
    String? rmu,
    int? skipHours,
    int? inputPoints,
    int? pointCount,
    List<_iezg90em.SeasonPoint>? points,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeasonSimulation',
      'species': species,
      'rmu': rmu,
      'skipHours': skipHours,
      'inputPoints': inputPoints,
      'pointCount': pointCount,
      'points': points.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SeasonSimulation',
      'species': species,
      'rmu': rmu,
      'skipHours': skipHours,
      'inputPoints': inputPoints,
      'pointCount': pointCount,
      'points': points.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SeasonSimulationImpl extends SeasonSimulation {
  _SeasonSimulationImpl({
    required String species,
    required String rmu,
    required int skipHours,
    required int inputPoints,
    required int pointCount,
    required List<_iezg90em.SeasonPoint> points,
  }) : super._(
         species: species,
         rmu: rmu,
         skipHours: skipHours,
         inputPoints: inputPoints,
         pointCount: pointCount,
         points: points,
       );

  /// Returns a shallow copy of this [SeasonSimulation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SeasonSimulation copyWith({
    String? species,
    String? rmu,
    int? skipHours,
    int? inputPoints,
    int? pointCount,
    List<_iezg90em.SeasonPoint>? points,
  }) {
    return SeasonSimulation(
      species: species ?? this.species,
      rmu: rmu ?? this.rmu,
      skipHours: skipHours ?? this.skipHours,
      inputPoints: inputPoints ?? this.inputPoints,
      pointCount: pointCount ?? this.pointCount,
      points: points ?? this.points.map((e0) => e0.copyWith()).toList(),
    );
  }
}
