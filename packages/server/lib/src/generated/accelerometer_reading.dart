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
import 'package:serverpod/serverpod.dart' as _is;

abstract class AccelerometerReading
    implements _is.SerializableModel, _is.ProtocolSerialization {
  AccelerometerReading._({
    required this.secondsFromStart,
    required this.x,
    required this.y,
    required this.z,
  });

  factory AccelerometerReading({
    required double secondsFromStart,
    required double x,
    required double y,
    required double z,
  }) = _AccelerometerReadingImpl;

  factory AccelerometerReading.fromJson(
      Map<String, dynamic> jsonSerialization) {
    return AccelerometerReading(
      secondsFromStart:
          (jsonSerialization['secondsFromStart'] as num).toDouble(),
      x: (jsonSerialization['x'] as num).toDouble(),
      y: (jsonSerialization['y'] as num).toDouble(),
      z: (jsonSerialization['z'] as num).toDouble(),
    );
  }

  double secondsFromStart;

  double x;

  double y;

  double z;

  /// Returns a shallow copy of this [AccelerometerReading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AccelerometerReading copyWith({
    double? secondsFromStart,
    double? x,
    double? y,
    double? z,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AccelerometerReading',
      'secondsFromStart': secondsFromStart,
      'x': x,
      'y': y,
      'z': z,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AccelerometerReading',
      'secondsFromStart': secondsFromStart,
      'x': x,
      'y': y,
      'z': z,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _AccelerometerReadingImpl extends AccelerometerReading {
  _AccelerometerReadingImpl({
    required double secondsFromStart,
    required double x,
    required double y,
    required double z,
  }) : super._(
          secondsFromStart: secondsFromStart,
          x: x,
          y: y,
          z: z,
        );

  /// Returns a shallow copy of this [AccelerometerReading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AccelerometerReading copyWith({
    double? secondsFromStart,
    double? x,
    double? y,
    double? z,
  }) {
    return AccelerometerReading(
      secondsFromStart: secondsFromStart ?? this.secondsFromStart,
      x: x ?? this.x,
      y: y ?? this.y,
      z: z ?? this.z,
    );
  }
}
