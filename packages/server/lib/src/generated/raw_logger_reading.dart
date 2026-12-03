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

abstract class RawLoggerReading
    implements _is.SerializableModel, _is.ProtocolSerialization {
  RawLoggerReading._({
    required this.minutesFromStart,
    required this.readCelsius,
  });

  factory RawLoggerReading({
    required int minutesFromStart,
    required double readCelsius,
  }) = _RawLoggerReadingImpl;

  factory RawLoggerReading.fromJson(Map<String, dynamic> jsonSerialization) {
    return RawLoggerReading(
      minutesFromStart: jsonSerialization['minutesFromStart'] as int,
      readCelsius: (jsonSerialization['readCelsius'] as num).toDouble(),
    );
  }

  int minutesFromStart;

  double readCelsius;

  /// Returns a shallow copy of this [RawLoggerReading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RawLoggerReading copyWith({
    int? minutesFromStart,
    double? readCelsius,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RawLoggerReading',
      'minutesFromStart': minutesFromStart,
      'readCelsius': readCelsius,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RawLoggerReading',
      'minutesFromStart': minutesFromStart,
      'readCelsius': readCelsius,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _RawLoggerReadingImpl extends RawLoggerReading {
  _RawLoggerReadingImpl({
    required int minutesFromStart,
    required double readCelsius,
  }) : super._(
          minutesFromStart: minutesFromStart,
          readCelsius: readCelsius,
        );

  /// Returns a shallow copy of this [RawLoggerReading]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RawLoggerReading copyWith({
    int? minutesFromStart,
    double? readCelsius,
  }) {
    return RawLoggerReading(
      minutesFromStart: minutesFromStart ?? this.minutesFromStart,
      readCelsius: readCelsius ?? this.readCelsius,
    );
  }
}
