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

abstract class MovementPoint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MovementPoint._({
    required this.secondsFromStart,
    this.movementStandardized,
    required this.isPeak,
  });

  factory MovementPoint({
    required double secondsFromStart,
    double? movementStandardized,
    required bool isPeak,
  }) = _MovementPointImpl;

  factory MovementPoint.fromJson(Map<String, dynamic> jsonSerialization) {
    return MovementPoint(
      secondsFromStart: (jsonSerialization['secondsFromStart'] as num)
          .toDouble(),
      movementStandardized: (jsonSerialization['movementStandardized'] as num?)
          ?.toDouble(),
      isPeak: _isc.BoolJsonExtension.fromJson(jsonSerialization['isPeak']),
    );
  }

  double secondsFromStart;

  double? movementStandardized;

  bool isPeak;

  /// Returns a shallow copy of this [MovementPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MovementPoint copyWith({
    double? secondsFromStart,
    double? movementStandardized,
    bool? isPeak,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MovementPoint',
      'secondsFromStart': secondsFromStart,
      if (movementStandardized != null)
        'movementStandardized': movementStandardized,
      'isPeak': isPeak,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MovementPoint',
      'secondsFromStart': secondsFromStart,
      if (movementStandardized != null)
        'movementStandardized': movementStandardized,
      'isPeak': isPeak,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MovementPointImpl extends MovementPoint {
  _MovementPointImpl({
    required double secondsFromStart,
    double? movementStandardized,
    required bool isPeak,
  }) : super._(
         secondsFromStart: secondsFromStart,
         movementStandardized: movementStandardized,
         isPeak: isPeak,
       );

  /// Returns a shallow copy of this [MovementPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MovementPoint copyWith({
    double? secondsFromStart,
    Object? movementStandardized = _Undefined,
    bool? isPeak,
  }) {
    return MovementPoint(
      secondsFromStart: secondsFromStart ?? this.secondsFromStart,
      movementStandardized: movementStandardized is double?
          ? movementStandardized
          : this.movementStandardized,
      isPeak: isPeak ?? this.isPeak,
    );
  }
}
