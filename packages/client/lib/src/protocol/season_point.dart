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

abstract class SeasonPoint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SeasonPoint._({
    required this.layingMinuteFromStart,
    this.incubationLengthMinutes,
    this.tspTemperatureCelsius,
    this.maleFrequency,
  });

  factory SeasonPoint({
    required double layingMinuteFromStart,
    double? incubationLengthMinutes,
    double? tspTemperatureCelsius,
    double? maleFrequency,
  }) = _SeasonPointImpl;

  factory SeasonPoint.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeasonPoint(
      layingMinuteFromStart: (jsonSerialization['layingMinuteFromStart'] as num)
          .toDouble(),
      incubationLengthMinutes:
          (jsonSerialization['incubationLengthMinutes'] as num?)?.toDouble(),
      tspTemperatureCelsius:
          (jsonSerialization['tspTemperatureCelsius'] as num?)?.toDouble(),
      maleFrequency: (jsonSerialization['maleFrequency'] as num?)?.toDouble(),
    );
  }

  double layingMinuteFromStart;

  double? incubationLengthMinutes;

  double? tspTemperatureCelsius;

  double? maleFrequency;

  /// Returns a shallow copy of this [SeasonPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SeasonPoint copyWith({
    double? layingMinuteFromStart,
    double? incubationLengthMinutes,
    double? tspTemperatureCelsius,
    double? maleFrequency,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeasonPoint',
      'layingMinuteFromStart': layingMinuteFromStart,
      if (incubationLengthMinutes != null)
        'incubationLengthMinutes': incubationLengthMinutes,
      if (tspTemperatureCelsius != null)
        'tspTemperatureCelsius': tspTemperatureCelsius,
      if (maleFrequency != null) 'maleFrequency': maleFrequency,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SeasonPoint',
      'layingMinuteFromStart': layingMinuteFromStart,
      if (incubationLengthMinutes != null)
        'incubationLengthMinutes': incubationLengthMinutes,
      if (tspTemperatureCelsius != null)
        'tspTemperatureCelsius': tspTemperatureCelsius,
      if (maleFrequency != null) 'maleFrequency': maleFrequency,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SeasonPointImpl extends SeasonPoint {
  _SeasonPointImpl({
    required double layingMinuteFromStart,
    double? incubationLengthMinutes,
    double? tspTemperatureCelsius,
    double? maleFrequency,
  }) : super._(
         layingMinuteFromStart: layingMinuteFromStart,
         incubationLengthMinutes: incubationLengthMinutes,
         tspTemperatureCelsius: tspTemperatureCelsius,
         maleFrequency: maleFrequency,
       );

  /// Returns a shallow copy of this [SeasonPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SeasonPoint copyWith({
    double? layingMinuteFromStart,
    Object? incubationLengthMinutes = _Undefined,
    Object? tspTemperatureCelsius = _Undefined,
    Object? maleFrequency = _Undefined,
  }) {
    return SeasonPoint(
      layingMinuteFromStart:
          layingMinuteFromStart ?? this.layingMinuteFromStart,
      incubationLengthMinutes: incubationLengthMinutes is double?
          ? incubationLengthMinutes
          : this.incubationLengthMinutes,
      tspTemperatureCelsius: tspTemperatureCelsius is double?
          ? tspTemperatureCelsius
          : this.tspTemperatureCelsius,
      maleFrequency: maleFrequency is double?
          ? maleFrequency
          : this.maleFrequency,
    );
  }
}
