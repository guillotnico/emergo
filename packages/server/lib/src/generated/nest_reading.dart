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

abstract class NestReading
    implements _is.SerializableModel, _is.ProtocolSerialization {
  NestReading._({
    required this.minutesSinceLaying,
    required this.temperatureCelsius,
  });

  factory NestReading({
    required int minutesSinceLaying,
    required double temperatureCelsius,
  }) = _NestReadingImpl;

  factory NestReading.fromJson(Map<String, dynamic> jsonSerialization) {
    return NestReading(
      minutesSinceLaying: jsonSerialization['minutesSinceLaying'] as int,
      temperatureCelsius:
          (jsonSerialization['temperatureCelsius'] as num).toDouble(),
    );
  }

  int minutesSinceLaying;

  double temperatureCelsius;

  /// Returns a shallow copy of this [NestReading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  NestReading copyWith({
    int? minutesSinceLaying,
    double? temperatureCelsius,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NestReading',
      'minutesSinceLaying': minutesSinceLaying,
      'temperatureCelsius': temperatureCelsius,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NestReading',
      'minutesSinceLaying': minutesSinceLaying,
      'temperatureCelsius': temperatureCelsius,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _NestReadingImpl extends NestReading {
  _NestReadingImpl({
    required int minutesSinceLaying,
    required double temperatureCelsius,
  }) : super._(
          minutesSinceLaying: minutesSinceLaying,
          temperatureCelsius: temperatureCelsius,
        );

  /// Returns a shallow copy of this [NestReading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  NestReading copyWith({
    int? minutesSinceLaying,
    double? temperatureCelsius,
  }) {
    return NestReading(
      minutesSinceLaying: minutesSinceLaying ?? this.minutesSinceLaying,
      temperatureCelsius: temperatureCelsius ?? this.temperatureCelsius,
    );
  }
}
