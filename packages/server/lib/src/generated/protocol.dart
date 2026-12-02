/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:emergo_server/src/generated/nest_reading.dart' as _ia26uoaj;
import 'package:emergo_server/src/generated/season_reading.dart' as _ifchqvuo;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'hatching_success_prediction.dart' as _i4scetg6;
import 'nest.dart' as _i6fhmjbs;
import 'nest_analysis.dart' as _ifrlvz7g;
import 'nest_reading.dart' as _iowmpkqx;
import 'season_point.dart' as _iezg90em;
import 'season_reading.dart' as _i96buima;
import 'season_simulation.dart' as _i7f6j451;
import 'sex_ratio_prediction.dart' as _ioqlzjrp;
export 'hatching_success_prediction.dart';
export 'nest.dart';
export 'nest_analysis.dart';
export 'nest_reading.dart';
export 'season_point.dart';
export 'season_reading.dart';
export 'season_simulation.dart';
export 'sex_ratio_prediction.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i4scetg6.HatchingSuccessPrediction>,
          _is.getType<_i6fhmjbs.Nest>,
          _is.getType<_ifrlvz7g.NestAnalysis>,
          _is.getType<_iowmpkqx.NestReading>,
          _is.getType<_iezg90em.SeasonPoint>,
          _is.getType<_i96buima.SeasonReading>,
          _is.getType<_i7f6j451.SeasonSimulation>,
          _is.getType<_ioqlzjrp.SexRatioPrediction>,
          _is.getType<_i4scetg6.HatchingSuccessPrediction?>,
          _is.getType<_i6fhmjbs.Nest?>,
          _is.getType<_ifrlvz7g.NestAnalysis?>,
          _is.getType<_iowmpkqx.NestReading?>,
          _is.getType<_iezg90em.SeasonPoint?>,
          _is.getType<_i96buima.SeasonReading?>,
          _is.getType<_i7f6j451.SeasonSimulation?>,
          _is.getType<_ioqlzjrp.SexRatioPrediction?>,
          _is.getType<List<_iezg90em.SeasonPoint>>,
          _is.getType<List<_ia26uoaj.NestReading>>,
          _is.getType<List<_ifchqvuo.SeasonReading>>,
        ],
        modules: const [_isp.Protocol.new],
        classNames: const [
          'HatchingSuccessPrediction',
          'Nest',
          'NestAnalysis',
          'NestReading',
          'SeasonPoint',
          'SeasonReading',
          'SeasonSimulation',
          'SexRatioPrediction',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
        ..._ownTableDefinitions,
        ..._isp.Protocol.targetTableDefinitions,
      ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
        _isp.TableDefinition(
          name: 'nest',
          dartName: 'Nest',
          schema: 'public',
          module: 'emergo',
          columns: [
            _isp.ColumnDefinition(
              name: 'id',
              columnType: _isp.ColumnType.bigint,
              isNullable: false,
              dartType: 'int?',
              columnDefault: 'serial',
            ),
            _isp.ColumnDefinition(
              name: 'label',
              columnType: _isp.ColumnType.text,
              isNullable: false,
              dartType: 'String',
            ),
            _isp.ColumnDefinition(
              name: 'layingDate',
              columnType: _isp.ColumnType.timestampWithoutTimeZone,
              isNullable: false,
              dartType: 'DateTime',
            ),
            _isp.ColumnDefinition(
              name: 'predictedHatchDate',
              columnType: _isp.ColumnType.timestampWithoutTimeZone,
              isNullable: true,
              dartType: 'DateTime?',
            ),
            _isp.ColumnDefinition(
              name: 'temperatureSamplesJson',
              columnType: _isp.ColumnType.text,
              isNullable: true,
              dartType: 'String?',
            ),
          ],
          foreignKeys: [],
          indexes: [
            _isp.IndexDefinition(
              indexName: 'nest_laying_date_idx',
              tableSpace: null,
              elements: [
                _isp.IndexElementDefinition(
                  type: _isp.IndexElementDefinitionType.column,
                  definition: 'layingDate',
                )
              ],
              type: 'btree',
              isUnique: false,
              isPrimary: false,
            )
          ],
          managed: true,
        )
      ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i4scetg6.HatchingSuccessPrediction) {
      return _i4scetg6.HatchingSuccessPrediction.fromJson(data) as T;
    }
    if (t == _i6fhmjbs.Nest) {
      return _i6fhmjbs.Nest.fromJson(data) as T;
    }
    if (t == _ifrlvz7g.NestAnalysis) {
      return _ifrlvz7g.NestAnalysis.fromJson(data) as T;
    }
    if (t == _iowmpkqx.NestReading) {
      return _iowmpkqx.NestReading.fromJson(data) as T;
    }
    if (t == _iezg90em.SeasonPoint) {
      return _iezg90em.SeasonPoint.fromJson(data) as T;
    }
    if (t == _i96buima.SeasonReading) {
      return _i96buima.SeasonReading.fromJson(data) as T;
    }
    if (t == _i7f6j451.SeasonSimulation) {
      return _i7f6j451.SeasonSimulation.fromJson(data) as T;
    }
    if (t == _ioqlzjrp.SexRatioPrediction) {
      return _ioqlzjrp.SexRatioPrediction.fromJson(data) as T;
    }
    if (t == _is.getType<_i4scetg6.HatchingSuccessPrediction?>()) {
      return (data != null
          ? _i4scetg6.HatchingSuccessPrediction.fromJson(data)
          : null) as T;
    }
    if (t == _is.getType<_i6fhmjbs.Nest?>()) {
      return (data != null ? _i6fhmjbs.Nest.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ifrlvz7g.NestAnalysis?>()) {
      return (data != null ? _ifrlvz7g.NestAnalysis.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iowmpkqx.NestReading?>()) {
      return (data != null ? _iowmpkqx.NestReading.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iezg90em.SeasonPoint?>()) {
      return (data != null ? _iezg90em.SeasonPoint.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i96buima.SeasonReading?>()) {
      return (data != null ? _i96buima.SeasonReading.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7f6j451.SeasonSimulation?>()) {
      return (data != null ? _i7f6j451.SeasonSimulation.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ioqlzjrp.SexRatioPrediction?>()) {
      return (data != null ? _ioqlzjrp.SexRatioPrediction.fromJson(data) : null)
          as T;
    }
    if (t == List<_iezg90em.SeasonPoint>) {
      return (data as List)
          .map((e) => deserialize<_iezg90em.SeasonPoint>(e))
          .toList() as T;
    }
    if (t == List<_ia26uoaj.NestReading>) {
      return (data as List)
          .map((e) => deserialize<_ia26uoaj.NestReading>(e))
          .toList() as T;
    }
    if (t == List<_ifchqvuo.SeasonReading>) {
      return (data as List)
          .map((e) => deserialize<_ifchqvuo.SeasonReading>(e))
          .toList() as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i4scetg6.HatchingSuccessPrediction => 'HatchingSuccessPrediction',
      _i6fhmjbs.Nest => 'Nest',
      _ifrlvz7g.NestAnalysis => 'NestAnalysis',
      _iowmpkqx.NestReading => 'NestReading',
      _iezg90em.SeasonPoint => 'SeasonPoint',
      _i96buima.SeasonReading => 'SeasonReading',
      _i7f6j451.SeasonSimulation => 'SeasonSimulation',
      _ioqlzjrp.SexRatioPrediction => 'SexRatioPrediction',
      _ => null
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('emergo.', '');
    }

    switch (data) {
      case _i4scetg6.HatchingSuccessPrediction():
        return 'HatchingSuccessPrediction';
      case _i6fhmjbs.Nest():
        return 'Nest';
      case _ifrlvz7g.NestAnalysis():
        return 'NestAnalysis';
      case _iowmpkqx.NestReading():
        return 'NestReading';
      case _iezg90em.SeasonPoint():
        return 'SeasonPoint';
      case _i96buima.SeasonReading():
        return 'SeasonReading';
      case _i7f6j451.SeasonSimulation():
        return 'SeasonSimulation';
      case _ioqlzjrp.SexRatioPrediction():
        return 'SexRatioPrediction';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'HatchingSuccessPrediction') {
      return deserialize<_i4scetg6.HatchingSuccessPrediction>(data['data']);
    }
    if (dataClassName == 'Nest') {
      return deserialize<_i6fhmjbs.Nest>(data['data']);
    }
    if (dataClassName == 'NestAnalysis') {
      return deserialize<_ifrlvz7g.NestAnalysis>(data['data']);
    }
    if (dataClassName == 'NestReading') {
      return deserialize<_iowmpkqx.NestReading>(data['data']);
    }
    if (dataClassName == 'SeasonPoint') {
      return deserialize<_iezg90em.SeasonPoint>(data['data']);
    }
    if (dataClassName == 'SeasonReading') {
      return deserialize<_i96buima.SeasonReading>(data['data']);
    }
    if (dataClassName == 'SeasonSimulation') {
      return deserialize<_i7f6j451.SeasonSimulation>(data['data']);
    }
    if (dataClassName == 'SexRatioPrediction') {
      return deserialize<_ioqlzjrp.SexRatioPrediction>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i6fhmjbs.Nest:
        return _i6fhmjbs.Nest.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'emergo';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
