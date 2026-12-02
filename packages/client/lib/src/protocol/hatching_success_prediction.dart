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

abstract class HatchingSuccessPrediction
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HatchingSuccessPrediction._({
    required this.temperatureCelsius,
    required this.species,
    required this.hatchingSuccess,
  });

  factory HatchingSuccessPrediction({
    required double temperatureCelsius,
    required String species,
    required double hatchingSuccess,
  }) = _HatchingSuccessPredictionImpl;

  factory HatchingSuccessPrediction.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return HatchingSuccessPrediction(
      temperatureCelsius: (jsonSerialization['temperatureCelsius'] as num)
          .toDouble(),
      species: jsonSerialization['species'] as String,
      hatchingSuccess: (jsonSerialization['hatchingSuccess'] as num).toDouble(),
    );
  }

  double temperatureCelsius;

  String species;

  double hatchingSuccess;

  /// Returns a shallow copy of this [HatchingSuccessPrediction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HatchingSuccessPrediction copyWith({
    double? temperatureCelsius,
    String? species,
    double? hatchingSuccess,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HatchingSuccessPrediction',
      'temperatureCelsius': temperatureCelsius,
      'species': species,
      'hatchingSuccess': hatchingSuccess,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HatchingSuccessPrediction',
      'temperatureCelsius': temperatureCelsius,
      'species': species,
      'hatchingSuccess': hatchingSuccess,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HatchingSuccessPredictionImpl extends HatchingSuccessPrediction {
  _HatchingSuccessPredictionImpl({
    required double temperatureCelsius,
    required String species,
    required double hatchingSuccess,
  }) : super._(
         temperatureCelsius: temperatureCelsius,
         species: species,
         hatchingSuccess: hatchingSuccess,
       );

  /// Returns a shallow copy of this [HatchingSuccessPrediction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HatchingSuccessPrediction copyWith({
    double? temperatureCelsius,
    String? species,
    double? hatchingSuccess,
  }) {
    return HatchingSuccessPrediction(
      temperatureCelsius: temperatureCelsius ?? this.temperatureCelsius,
      species: species ?? this.species,
      hatchingSuccess: hatchingSuccess ?? this.hatchingSuccess,
    );
  }
}
