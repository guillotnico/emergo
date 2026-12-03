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

abstract class DataloggerUncertainty
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DataloggerUncertainty._({
    required this.maxTimeMinutes,
    required this.sampleRateMinutes,
    required this.accuracyCelsius,
    required this.resolutionCelsius,
    required this.widthCelsius,
  });

  factory DataloggerUncertainty({
    required double maxTimeMinutes,
    required double sampleRateMinutes,
    required double accuracyCelsius,
    required double resolutionCelsius,
    required double widthCelsius,
  }) = _DataloggerUncertaintyImpl;

  factory DataloggerUncertainty.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DataloggerUncertainty(
      maxTimeMinutes: (jsonSerialization['maxTimeMinutes'] as num).toDouble(),
      sampleRateMinutes: (jsonSerialization['sampleRateMinutes'] as num)
          .toDouble(),
      accuracyCelsius: (jsonSerialization['accuracyCelsius'] as num).toDouble(),
      resolutionCelsius: (jsonSerialization['resolutionCelsius'] as num)
          .toDouble(),
      widthCelsius: (jsonSerialization['widthCelsius'] as num).toDouble(),
    );
  }

  double maxTimeMinutes;

  double sampleRateMinutes;

  double accuracyCelsius;

  double resolutionCelsius;

  double widthCelsius;

  /// Returns a shallow copy of this [DataloggerUncertainty]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DataloggerUncertainty copyWith({
    double? maxTimeMinutes,
    double? sampleRateMinutes,
    double? accuracyCelsius,
    double? resolutionCelsius,
    double? widthCelsius,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DataloggerUncertainty',
      'maxTimeMinutes': maxTimeMinutes,
      'sampleRateMinutes': sampleRateMinutes,
      'accuracyCelsius': accuracyCelsius,
      'resolutionCelsius': resolutionCelsius,
      'widthCelsius': widthCelsius,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DataloggerUncertainty',
      'maxTimeMinutes': maxTimeMinutes,
      'sampleRateMinutes': sampleRateMinutes,
      'accuracyCelsius': accuracyCelsius,
      'resolutionCelsius': resolutionCelsius,
      'widthCelsius': widthCelsius,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DataloggerUncertaintyImpl extends DataloggerUncertainty {
  _DataloggerUncertaintyImpl({
    required double maxTimeMinutes,
    required double sampleRateMinutes,
    required double accuracyCelsius,
    required double resolutionCelsius,
    required double widthCelsius,
  }) : super._(
         maxTimeMinutes: maxTimeMinutes,
         sampleRateMinutes: sampleRateMinutes,
         accuracyCelsius: accuracyCelsius,
         resolutionCelsius: resolutionCelsius,
         widthCelsius: widthCelsius,
       );

  /// Returns a shallow copy of this [DataloggerUncertainty]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DataloggerUncertainty copyWith({
    double? maxTimeMinutes,
    double? sampleRateMinutes,
    double? accuracyCelsius,
    double? resolutionCelsius,
    double? widthCelsius,
  }) {
    return DataloggerUncertainty(
      maxTimeMinutes: maxTimeMinutes ?? this.maxTimeMinutes,
      sampleRateMinutes: sampleRateMinutes ?? this.sampleRateMinutes,
      accuracyCelsius: accuracyCelsius ?? this.accuracyCelsius,
      resolutionCelsius: resolutionCelsius ?? this.resolutionCelsius,
      widthCelsius: widthCelsius ?? this.widthCelsius,
    );
  }
}
