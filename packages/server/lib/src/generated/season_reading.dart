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

abstract class SeasonReading
    implements _is.SerializableModel, _is.ProtocolSerialization {
  SeasonReading._({
    required this.minutesFromStart,
    required this.temperatureCelsius,
  });

  factory SeasonReading({
    required int minutesFromStart,
    required double temperatureCelsius,
  }) = _SeasonReadingImpl;

  factory SeasonReading.fromJson(Map<String, dynamic> jsonSerialization) {
    return SeasonReading(
      minutesFromStart: jsonSerialization['minutesFromStart'] as int,
      temperatureCelsius:
          (jsonSerialization['temperatureCelsius'] as num).toDouble(),
    );
  }

  int minutesFromStart;

  double temperatureCelsius;

  /// Returns a shallow copy of this [SeasonReading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SeasonReading copyWith({
    int? minutesFromStart,
    double? temperatureCelsius,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SeasonReading',
      'minutesFromStart': minutesFromStart,
      'temperatureCelsius': temperatureCelsius,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SeasonReading',
      'minutesFromStart': minutesFromStart,
      'temperatureCelsius': temperatureCelsius,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _SeasonReadingImpl extends SeasonReading {
  _SeasonReadingImpl({
    required int minutesFromStart,
    required double temperatureCelsius,
  }) : super._(
          minutesFromStart: minutesFromStart,
          temperatureCelsius: temperatureCelsius,
        );

  /// Returns a shallow copy of this [SeasonReading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SeasonReading copyWith({
    int? minutesFromStart,
    double? temperatureCelsius,
  }) {
    return SeasonReading(
      minutesFromStart: minutesFromStart ?? this.minutesFromStart,
      temperatureCelsius: temperatureCelsius ?? this.temperatureCelsius,
    );
  }
}
