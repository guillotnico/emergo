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
import 'package:emergo_client/src/protocol/protocol.dart' as _iyxn3951;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import 'movement_point.dart' as _iwd774ul;

abstract class MovementAnalysis
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MovementAnalysis._({
    required this.inputPoints,
    required this.pointCount,
    required this.daysQuiet,
    required this.windowSize,
    required this.points,
  });

  factory MovementAnalysis({
    required int inputPoints,
    required int pointCount,
    required double daysQuiet,
    required int windowSize,
    required List<_iwd774ul.MovementPoint> points,
  }) = _MovementAnalysisImpl;

  factory MovementAnalysis.fromJson(Map<String, dynamic> jsonSerialization) {
    return MovementAnalysis(
      inputPoints: jsonSerialization['inputPoints'] as int,
      pointCount: jsonSerialization['pointCount'] as int,
      daysQuiet: (jsonSerialization['daysQuiet'] as num).toDouble(),
      windowSize: jsonSerialization['windowSize'] as int,
      points: _iyxn3951.Protocol().deserialize<List<_iwd774ul.MovementPoint>>(
        jsonSerialization['points'],
      ),
    );
  }

  int inputPoints;

  int pointCount;

  double daysQuiet;

  int windowSize;

  List<_iwd774ul.MovementPoint> points;

  /// Returns a shallow copy of this [MovementAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MovementAnalysis copyWith({
    int? inputPoints,
    int? pointCount,
    double? daysQuiet,
    int? windowSize,
    List<_iwd774ul.MovementPoint>? points,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MovementAnalysis',
      'inputPoints': inputPoints,
      'pointCount': pointCount,
      'daysQuiet': daysQuiet,
      'windowSize': windowSize,
      'points': points.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MovementAnalysis',
      'inputPoints': inputPoints,
      'pointCount': pointCount,
      'daysQuiet': daysQuiet,
      'windowSize': windowSize,
      'points': points.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MovementAnalysisImpl extends MovementAnalysis {
  _MovementAnalysisImpl({
    required int inputPoints,
    required int pointCount,
    required double daysQuiet,
    required int windowSize,
    required List<_iwd774ul.MovementPoint> points,
  }) : super._(
         inputPoints: inputPoints,
         pointCount: pointCount,
         daysQuiet: daysQuiet,
         windowSize: windowSize,
         points: points,
       );

  /// Returns a shallow copy of this [MovementAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MovementAnalysis copyWith({
    int? inputPoints,
    int? pointCount,
    double? daysQuiet,
    int? windowSize,
    List<_iwd774ul.MovementPoint>? points,
  }) {
    return MovementAnalysis(
      inputPoints: inputPoints ?? this.inputPoints,
      pointCount: pointCount ?? this.pointCount,
      daysQuiet: daysQuiet ?? this.daysQuiet,
      windowSize: windowSize ?? this.windowSize,
      points: points ?? this.points.map((e0) => e0.copyWith()).toList(),
    );
  }
}
