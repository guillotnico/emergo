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

import 'calibrated_reading.dart' as _iv6bbkh4;

abstract class DataloggerCalibration
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DataloggerCalibration._({
    required this.pairCount,
    required this.seriesCount,
    required this.corrected,
  });

  factory DataloggerCalibration({
    required int pairCount,
    required int seriesCount,
    required List<_iv6bbkh4.CalibratedReading> corrected,
  }) = _DataloggerCalibrationImpl;

  factory DataloggerCalibration.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DataloggerCalibration(
      pairCount: jsonSerialization['pairCount'] as int,
      seriesCount: jsonSerialization['seriesCount'] as int,
      corrected: _iyxn3951.Protocol()
          .deserialize<List<_iv6bbkh4.CalibratedReading>>(
            jsonSerialization['corrected'],
          ),
    );
  }

  int pairCount;

  int seriesCount;

  List<_iv6bbkh4.CalibratedReading> corrected;

  /// Returns a shallow copy of this [DataloggerCalibration]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DataloggerCalibration copyWith({
    int? pairCount,
    int? seriesCount,
    List<_iv6bbkh4.CalibratedReading>? corrected,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DataloggerCalibration',
      'pairCount': pairCount,
      'seriesCount': seriesCount,
      'corrected': corrected.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DataloggerCalibration',
      'pairCount': pairCount,
      'seriesCount': seriesCount,
      'corrected': corrected.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DataloggerCalibrationImpl extends DataloggerCalibration {
  _DataloggerCalibrationImpl({
    required int pairCount,
    required int seriesCount,
    required List<_iv6bbkh4.CalibratedReading> corrected,
  }) : super._(
         pairCount: pairCount,
         seriesCount: seriesCount,
         corrected: corrected,
       );

  /// Returns a shallow copy of this [DataloggerCalibration]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DataloggerCalibration copyWith({
    int? pairCount,
    int? seriesCount,
    List<_iv6bbkh4.CalibratedReading>? corrected,
  }) {
    return DataloggerCalibration(
      pairCount: pairCount ?? this.pairCount,
      seriesCount: seriesCount ?? this.seriesCount,
      corrected:
          corrected ?? this.corrected.map((e0) => e0.copyWith()).toList(),
    );
  }
}
