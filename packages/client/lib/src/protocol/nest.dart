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

abstract class Nest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Nest._({
    this.id,
    required this.label,
    required this.layingDate,
    this.predictedHatchDate,
    this.temperatureSamplesJson,
  });

  factory Nest({
    int? id,
    required String label,
    required DateTime layingDate,
    DateTime? predictedHatchDate,
    String? temperatureSamplesJson,
  }) = _NestImpl;

  factory Nest.fromJson(Map<String, dynamic> jsonSerialization) {
    return Nest(
      id: jsonSerialization['id'] as int?,
      label: jsonSerialization['label'] as String,
      layingDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['layingDate'],
      ),
      predictedHatchDate: jsonSerialization['predictedHatchDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['predictedHatchDate'],
            ),
      temperatureSamplesJson:
          jsonSerialization['temperatureSamplesJson'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String label;

  DateTime layingDate;

  DateTime? predictedHatchDate;

  String? temperatureSamplesJson;

  /// Returns a shallow copy of this [Nest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Nest copyWith({
    int? id,
    String? label,
    DateTime? layingDate,
    DateTime? predictedHatchDate = const _isc.$UndefinedDateTime(),
    String? temperatureSamplesJson,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Nest',
      if (id != null) 'id': id,
      'label': label,
      'layingDate': layingDate.toJson(),
      if (predictedHatchDate != null)
        'predictedHatchDate': predictedHatchDate?.toJson(),
      if (temperatureSamplesJson != null)
        'temperatureSamplesJson': temperatureSamplesJson,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Nest',
      if (id != null) 'id': id,
      'label': label,
      'layingDate': layingDate.toJson(),
      if (predictedHatchDate != null)
        'predictedHatchDate': predictedHatchDate?.toJson(),
      if (temperatureSamplesJson != null)
        'temperatureSamplesJson': temperatureSamplesJson,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NestImpl extends Nest {
  _NestImpl({
    int? id,
    required String label,
    required DateTime layingDate,
    DateTime? predictedHatchDate,
    String? temperatureSamplesJson,
  }) : super._(
         id: id,
         label: label,
         layingDate: layingDate,
         predictedHatchDate: predictedHatchDate,
         temperatureSamplesJson: temperatureSamplesJson,
       );

  /// Returns a shallow copy of this [Nest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Nest copyWith({
    Object? id = _Undefined,
    String? label,
    DateTime? layingDate,
    DateTime? predictedHatchDate = const _isc.$UndefinedDateTime(),
    Object? temperatureSamplesJson = _Undefined,
  }) {
    return Nest(
      id: id is int? ? id : this.id,
      label: label ?? this.label,
      layingDate: layingDate ?? this.layingDate,
      predictedHatchDate: predictedHatchDate is _isc.UndefinedSentinel
          ? this.predictedHatchDate
          : predictedHatchDate,
      temperatureSamplesJson: temperatureSamplesJson is String?
          ? temperatureSamplesJson
          : this.temperatureSamplesJson,
    );
  }
}
