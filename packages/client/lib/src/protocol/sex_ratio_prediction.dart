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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class SexRatioPrediction
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SexRatioPrediction._({
    required this.temperatureCelsius,
    required this.species,
    required this.rmu,
    required this.maleFrequency,
    required this.maleFrequencyLow,
    required this.maleFrequencyHigh,
  });

  factory SexRatioPrediction({
    required double temperatureCelsius,
    required String species,
    required String rmu,
    required double maleFrequency,
    required double maleFrequencyLow,
    required double maleFrequencyHigh,
  }) = _SexRatioPredictionImpl;

  factory SexRatioPrediction.fromJson(Map<String, dynamic> jsonSerialization) {
    return SexRatioPrediction(
      temperatureCelsius: (jsonSerialization['temperatureCelsius'] as num)
          .toDouble(),
      species: jsonSerialization['species'] as String,
      rmu: jsonSerialization['rmu'] as String,
      maleFrequency: (jsonSerialization['maleFrequency'] as num).toDouble(),
      maleFrequencyLow: (jsonSerialization['maleFrequencyLow'] as num)
          .toDouble(),
      maleFrequencyHigh: (jsonSerialization['maleFrequencyHigh'] as num)
          .toDouble(),
    );
  }

  double temperatureCelsius;

  String species;

  String rmu;

  double maleFrequency;

  double maleFrequencyLow;

  double maleFrequencyHigh;

  /// Returns a shallow copy of this [SexRatioPrediction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SexRatioPrediction copyWith({
    double? temperatureCelsius,
    String? species,
    String? rmu,
    double? maleFrequency,
    double? maleFrequencyLow,
    double? maleFrequencyHigh,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SexRatioPrediction',
      'temperatureCelsius': temperatureCelsius,
      'species': species,
      'rmu': rmu,
      'maleFrequency': maleFrequency,
      'maleFrequencyLow': maleFrequencyLow,
      'maleFrequencyHigh': maleFrequencyHigh,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SexRatioPrediction',
      'temperatureCelsius': temperatureCelsius,
      'species': species,
      'rmu': rmu,
      'maleFrequency': maleFrequency,
      'maleFrequencyLow': maleFrequencyLow,
      'maleFrequencyHigh': maleFrequencyHigh,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SexRatioPredictionImpl extends SexRatioPrediction {
  _SexRatioPredictionImpl({
    required double temperatureCelsius,
    required String species,
    required String rmu,
    required double maleFrequency,
    required double maleFrequencyLow,
    required double maleFrequencyHigh,
  }) : super._(
         temperatureCelsius: temperatureCelsius,
         species: species,
         rmu: rmu,
         maleFrequency: maleFrequency,
         maleFrequencyLow: maleFrequencyLow,
         maleFrequencyHigh: maleFrequencyHigh,
       );

  /// Returns a shallow copy of this [SexRatioPrediction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SexRatioPrediction copyWith({
    double? temperatureCelsius,
    String? species,
    String? rmu,
    double? maleFrequency,
    double? maleFrequencyLow,
    double? maleFrequencyHigh,
  }) {
    return SexRatioPrediction(
      temperatureCelsius: temperatureCelsius ?? this.temperatureCelsius,
      species: species ?? this.species,
      rmu: rmu ?? this.rmu,
      maleFrequency: maleFrequency ?? this.maleFrequency,
      maleFrequencyLow: maleFrequencyLow ?? this.maleFrequencyLow,
      maleFrequencyHigh: maleFrequencyHigh ?? this.maleFrequencyHigh,
    );
  }
}
