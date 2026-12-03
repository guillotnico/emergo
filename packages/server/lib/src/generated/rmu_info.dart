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

abstract class RmuInfo
    implements _is.SerializableModel, _is.ProtocolSerialization {
  RmuInfo._({
    required this.rmu,
    required this.sampleRows,
    required this.sampleSexed,
  });

  factory RmuInfo({
    required String rmu,
    required int sampleRows,
    required int sampleSexed,
  }) = _RmuInfoImpl;

  factory RmuInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return RmuInfo(
      rmu: jsonSerialization['rmu'] as String,
      sampleRows: jsonSerialization['sampleRows'] as int,
      sampleSexed: jsonSerialization['sampleSexed'] as int,
    );
  }

  String rmu;

  int sampleRows;

  int sampleSexed;

  /// Returns a shallow copy of this [RmuInfo]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RmuInfo copyWith({
    String? rmu,
    int? sampleRows,
    int? sampleSexed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RmuInfo',
      'rmu': rmu,
      'sampleRows': sampleRows,
      'sampleSexed': sampleSexed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RmuInfo',
      'rmu': rmu,
      'sampleRows': sampleRows,
      'sampleSexed': sampleSexed,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _RmuInfoImpl extends RmuInfo {
  _RmuInfoImpl({
    required String rmu,
    required int sampleRows,
    required int sampleSexed,
  }) : super._(
          rmu: rmu,
          sampleRows: sampleRows,
          sampleSexed: sampleSexed,
        );

  /// Returns a shallow copy of this [RmuInfo]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RmuInfo copyWith({
    String? rmu,
    int? sampleRows,
    int? sampleSexed,
  }) {
    return RmuInfo(
      rmu: rmu ?? this.rmu,
      sampleRows: sampleRows ?? this.sampleRows,
      sampleSexed: sampleSexed ?? this.sampleSexed,
    );
  }
}
