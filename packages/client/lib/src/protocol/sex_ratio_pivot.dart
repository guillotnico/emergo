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

abstract class SexRatioPivot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SexRatioPivot._({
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

  factory SexRatioPivot({
    required String species,
    required String rmu,
    required double pivotCelsius,
    required double pivotLowCelsius,
    required double pivotHighCelsius,
    required double trtCelsius,
    required double trtLowCelsius,
    required double trtHighCelsius,
    required double slopeS,
  }) = _SexRatioPivotImpl;

  factory SexRatioPivot.fromJson(Map<String, dynamic> jsonSerialization) {
    return SexRatioPivot(
      species: jsonSerialization['species'] as String,
      rmu: jsonSerialization['rmu'] as String,
      pivotCelsius: (jsonSerialization['pivotCelsius'] as num).toDouble(),
      pivotLowCelsius: (jsonSerialization['pivotLowCelsius'] as num).toDouble(),
      pivotHighCelsius: (jsonSerialization['pivotHighCelsius'] as num)
          .toDouble(),
      trtCelsius: (jsonSerialization['trtCelsius'] as num).toDouble(),
      trtLowCelsius: (jsonSerialization['trtLowCelsius'] as num).toDouble(),
      trtHighCelsius: (jsonSerialization['trtHighCelsius'] as num).toDouble(),
      slopeS: (jsonSerialization['slopeS'] as num).toDouble(),
    );
  }

  String species;

  String rmu;

  double pivotCelsius;

  double pivotLowCelsius;

  double pivotHighCelsius;

  double trtCelsius;

  double trtLowCelsius;

  double trtHighCelsius;

  double slopeS;

  /// Returns a shallow copy of this [SexRatioPivot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SexRatioPivot copyWith({
    String? species,
    String? rmu,
    double? pivotCelsius,
    double? pivotLowCelsius,
    double? pivotHighCelsius,
    double? trtCelsius,
    double? trtLowCelsius,
    double? trtHighCelsius,
    double? slopeS,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SexRatioPivot',
      'species': species,
      'rmu': rmu,
      'pivotCelsius': pivotCelsius,
      'pivotLowCelsius': pivotLowCelsius,
      'pivotHighCelsius': pivotHighCelsius,
      'trtCelsius': trtCelsius,
      'trtLowCelsius': trtLowCelsius,
      'trtHighCelsius': trtHighCelsius,
      'slopeS': slopeS,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SexRatioPivot',
      'species': species,
      'rmu': rmu,
      'pivotCelsius': pivotCelsius,
      'pivotLowCelsius': pivotLowCelsius,
      'pivotHighCelsius': pivotHighCelsius,
      'trtCelsius': trtCelsius,
      'trtLowCelsius': trtLowCelsius,
      'trtHighCelsius': trtHighCelsius,
      'slopeS': slopeS,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SexRatioPivotImpl extends SexRatioPivot {
  _SexRatioPivotImpl({
    required String species,
    required String rmu,
    required double pivotCelsius,
    required double pivotLowCelsius,
    required double pivotHighCelsius,
    required double trtCelsius,
    required double trtLowCelsius,
    required double trtHighCelsius,
    required double slopeS,
  }) : super._(
         species: species,
         rmu: rmu,
         pivotCelsius: pivotCelsius,
         pivotLowCelsius: pivotLowCelsius,
         pivotHighCelsius: pivotHighCelsius,
         trtCelsius: trtCelsius,
         trtLowCelsius: trtLowCelsius,
         trtHighCelsius: trtHighCelsius,
         slopeS: slopeS,
       );

  /// Returns a shallow copy of this [SexRatioPivot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SexRatioPivot copyWith({
    String? species,
    String? rmu,
    double? pivotCelsius,
    double? pivotLowCelsius,
    double? pivotHighCelsius,
    double? trtCelsius,
    double? trtLowCelsius,
    double? trtHighCelsius,
    double? slopeS,
  }) {
    return SexRatioPivot(
      species: species ?? this.species,
      rmu: rmu ?? this.rmu,
      pivotCelsius: pivotCelsius ?? this.pivotCelsius,
      pivotLowCelsius: pivotLowCelsius ?? this.pivotLowCelsius,
      pivotHighCelsius: pivotHighCelsius ?? this.pivotHighCelsius,
      trtCelsius: trtCelsius ?? this.trtCelsius,
      trtLowCelsius: trtLowCelsius ?? this.trtLowCelsius,
      trtHighCelsius: trtHighCelsius ?? this.trtHighCelsius,
      slopeS: slopeS ?? this.slopeS,
    );
  }
}
