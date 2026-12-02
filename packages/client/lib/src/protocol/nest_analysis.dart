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

abstract class NestAnalysis
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NestAnalysis._({
    required this.nestId,
    required this.species,
    required this.rmu,
    required this.readingCount,
    required this.incubationLengthMinutes,
    required this.tspBeginMinutes,
    required this.tspEndMinutes,
    required this.tspLengthMinutes,
    required this.tspMeanTemperatureCelsius,
    required this.tspGrowthWeightedTempCelsius,
    required this.maxTemperatureCelsius,
    this.maleFrequency,
  });

  factory NestAnalysis({
    required String nestId,
    required String species,
    required String rmu,
    required int readingCount,
    required double incubationLengthMinutes,
    required double tspBeginMinutes,
    required double tspEndMinutes,
    required double tspLengthMinutes,
    required double tspMeanTemperatureCelsius,
    required double tspGrowthWeightedTempCelsius,
    required double maxTemperatureCelsius,
    double? maleFrequency,
  }) = _NestAnalysisImpl;

  factory NestAnalysis.fromJson(Map<String, dynamic> jsonSerialization) {
    return NestAnalysis(
      nestId: jsonSerialization['nestId'] as String,
      species: jsonSerialization['species'] as String,
      rmu: jsonSerialization['rmu'] as String,
      readingCount: jsonSerialization['readingCount'] as int,
      incubationLengthMinutes:
          (jsonSerialization['incubationLengthMinutes'] as num).toDouble(),
      tspBeginMinutes: (jsonSerialization['tspBeginMinutes'] as num).toDouble(),
      tspEndMinutes: (jsonSerialization['tspEndMinutes'] as num).toDouble(),
      tspLengthMinutes: (jsonSerialization['tspLengthMinutes'] as num)
          .toDouble(),
      tspMeanTemperatureCelsius:
          (jsonSerialization['tspMeanTemperatureCelsius'] as num).toDouble(),
      tspGrowthWeightedTempCelsius:
          (jsonSerialization['tspGrowthWeightedTempCelsius'] as num).toDouble(),
      maxTemperatureCelsius: (jsonSerialization['maxTemperatureCelsius'] as num)
          .toDouble(),
      maleFrequency: (jsonSerialization['maleFrequency'] as num?)?.toDouble(),
    );
  }

  String nestId;

  String species;

  String rmu;

  int readingCount;

  double incubationLengthMinutes;

  double tspBeginMinutes;

  double tspEndMinutes;

  double tspLengthMinutes;

  double tspMeanTemperatureCelsius;

  double tspGrowthWeightedTempCelsius;

  double maxTemperatureCelsius;

  double? maleFrequency;

  /// Returns a shallow copy of this [NestAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NestAnalysis copyWith({
    String? nestId,
    String? species,
    String? rmu,
    int? readingCount,
    double? incubationLengthMinutes,
    double? tspBeginMinutes,
    double? tspEndMinutes,
    double? tspLengthMinutes,
    double? tspMeanTemperatureCelsius,
    double? tspGrowthWeightedTempCelsius,
    double? maxTemperatureCelsius,
    double? maleFrequency,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NestAnalysis',
      'nestId': nestId,
      'species': species,
      'rmu': rmu,
      'readingCount': readingCount,
      'incubationLengthMinutes': incubationLengthMinutes,
      'tspBeginMinutes': tspBeginMinutes,
      'tspEndMinutes': tspEndMinutes,
      'tspLengthMinutes': tspLengthMinutes,
      'tspMeanTemperatureCelsius': tspMeanTemperatureCelsius,
      'tspGrowthWeightedTempCelsius': tspGrowthWeightedTempCelsius,
      'maxTemperatureCelsius': maxTemperatureCelsius,
      if (maleFrequency != null) 'maleFrequency': maleFrequency,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NestAnalysis',
      'nestId': nestId,
      'species': species,
      'rmu': rmu,
      'readingCount': readingCount,
      'incubationLengthMinutes': incubationLengthMinutes,
      'tspBeginMinutes': tspBeginMinutes,
      'tspEndMinutes': tspEndMinutes,
      'tspLengthMinutes': tspLengthMinutes,
      'tspMeanTemperatureCelsius': tspMeanTemperatureCelsius,
      'tspGrowthWeightedTempCelsius': tspGrowthWeightedTempCelsius,
      'maxTemperatureCelsius': maxTemperatureCelsius,
      if (maleFrequency != null) 'maleFrequency': maleFrequency,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NestAnalysisImpl extends NestAnalysis {
  _NestAnalysisImpl({
    required String nestId,
    required String species,
    required String rmu,
    required int readingCount,
    required double incubationLengthMinutes,
    required double tspBeginMinutes,
    required double tspEndMinutes,
    required double tspLengthMinutes,
    required double tspMeanTemperatureCelsius,
    required double tspGrowthWeightedTempCelsius,
    required double maxTemperatureCelsius,
    double? maleFrequency,
  }) : super._(
         nestId: nestId,
         species: species,
         rmu: rmu,
         readingCount: readingCount,
         incubationLengthMinutes: incubationLengthMinutes,
         tspBeginMinutes: tspBeginMinutes,
         tspEndMinutes: tspEndMinutes,
         tspLengthMinutes: tspLengthMinutes,
         tspMeanTemperatureCelsius: tspMeanTemperatureCelsius,
         tspGrowthWeightedTempCelsius: tspGrowthWeightedTempCelsius,
         maxTemperatureCelsius: maxTemperatureCelsius,
         maleFrequency: maleFrequency,
       );

  /// Returns a shallow copy of this [NestAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NestAnalysis copyWith({
    String? nestId,
    String? species,
    String? rmu,
    int? readingCount,
    double? incubationLengthMinutes,
    double? tspBeginMinutes,
    double? tspEndMinutes,
    double? tspLengthMinutes,
    double? tspMeanTemperatureCelsius,
    double? tspGrowthWeightedTempCelsius,
    double? maxTemperatureCelsius,
    Object? maleFrequency = _Undefined,
  }) {
    return NestAnalysis(
      nestId: nestId ?? this.nestId,
      species: species ?? this.species,
      rmu: rmu ?? this.rmu,
      readingCount: readingCount ?? this.readingCount,
      incubationLengthMinutes:
          incubationLengthMinutes ?? this.incubationLengthMinutes,
      tspBeginMinutes: tspBeginMinutes ?? this.tspBeginMinutes,
      tspEndMinutes: tspEndMinutes ?? this.tspEndMinutes,
      tspLengthMinutes: tspLengthMinutes ?? this.tspLengthMinutes,
      tspMeanTemperatureCelsius:
          tspMeanTemperatureCelsius ?? this.tspMeanTemperatureCelsius,
      tspGrowthWeightedTempCelsius:
          tspGrowthWeightedTempCelsius ?? this.tspGrowthWeightedTempCelsius,
      maxTemperatureCelsius:
          maxTemperatureCelsius ?? this.maxTemperatureCelsius,
      maleFrequency: maleFrequency is double?
          ? maleFrequency
          : this.maleFrequency,
    );
  }
}
