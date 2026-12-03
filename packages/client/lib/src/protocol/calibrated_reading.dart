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

abstract class CalibratedReading
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CalibratedReading._({
    required this.minutesFromStart,
    required this.temperatureCelsius,
    this.seCelsius,
  });

  factory CalibratedReading({
    required int minutesFromStart,
    required double temperatureCelsius,
    double? seCelsius,
  }) = _CalibratedReadingImpl;

  factory CalibratedReading.fromJson(Map<String, dynamic> jsonSerialization) {
    return CalibratedReading(
      minutesFromStart: jsonSerialization['minutesFromStart'] as int,
      temperatureCelsius: (jsonSerialization['temperatureCelsius'] as num)
          .toDouble(),
      seCelsius: (jsonSerialization['seCelsius'] as num?)?.toDouble(),
    );
  }

  int minutesFromStart;

  double temperatureCelsius;

  double? seCelsius;

  /// Returns a shallow copy of this [CalibratedReading]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalibratedReading copyWith({
    int? minutesFromStart,
    double? temperatureCelsius,
    double? seCelsius,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CalibratedReading',
      'minutesFromStart': minutesFromStart,
      'temperatureCelsius': temperatureCelsius,
      if (seCelsius != null) 'seCelsius': seCelsius,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CalibratedReading',
      'minutesFromStart': minutesFromStart,
      'temperatureCelsius': temperatureCelsius,
      if (seCelsius != null) 'seCelsius': seCelsius,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CalibratedReadingImpl extends CalibratedReading {
  _CalibratedReadingImpl({
    required int minutesFromStart,
    required double temperatureCelsius,
    double? seCelsius,
  }) : super._(
         minutesFromStart: minutesFromStart,
         temperatureCelsius: temperatureCelsius,
         seCelsius: seCelsius,
       );

  /// Returns a shallow copy of this [CalibratedReading]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalibratedReading copyWith({
    int? minutesFromStart,
    double? temperatureCelsius,
    Object? seCelsius = _Undefined,
  }) {
    return CalibratedReading(
      minutesFromStart: minutesFromStart ?? this.minutesFromStart,
      temperatureCelsius: temperatureCelsius ?? this.temperatureCelsius,
      seCelsius: seCelsius is double? ? seCelsius : this.seCelsius,
    );
  }
}
