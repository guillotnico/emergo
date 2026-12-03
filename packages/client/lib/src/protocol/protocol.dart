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
import 'package:emergo_client/src/protocol/accelerometer_reading.dart'
    as _i41327yn;
import 'package:emergo_client/src/protocol/calibration_pair.dart' as _i8sbfhnf;
import 'package:emergo_client/src/protocol/nest_reading.dart' as _iu5qz5bg;
import 'package:emergo_client/src/protocol/raw_logger_reading.dart'
    as _injp5ib0;
import 'package:emergo_client/src/protocol/season_reading.dart' as _i5d59xef;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import 'accelerometer_reading.dart' as _izl91ibh;
import 'calibrated_reading.dart' as _iv6bbkh4;
import 'calibration_pair.dart' as _ik7yzxgh;
import 'datalogger_calibration.dart' as _iq3trsf7;
import 'datalogger_uncertainty.dart' as _i2xez0c8;
import 'hatching_success_prediction.dart' as _i4scetg6;
import 'movement_analysis.dart' as _ikee21yv;
import 'movement_point.dart' as _iwd774ul;
import 'nest.dart' as _i6fhmjbs;
import 'nest_analysis.dart' as _ifrlvz7g;
import 'nest_reading.dart' as _iowmpkqx;
import 'raw_logger_reading.dart' as _ivjz2gz7;
import 'rmu_info.dart' as _i325s35g;
import 'season_point.dart' as _iezg90em;
import 'season_reading.dart' as _i96buima;
import 'season_simulation.dart' as _i7f6j451;
import 'sex_ratio_pivot.dart' as _ihriwh1u;
import 'sex_ratio_prediction.dart' as _ioqlzjrp;
import 'species_listing.dart' as _ijlm4mi3;
import 'species_with_rmus.dart' as _iarca5an;
export 'accelerometer_reading.dart';
export 'calibrated_reading.dart';
export 'calibration_pair.dart';
export 'datalogger_calibration.dart';
export 'datalogger_uncertainty.dart';
export 'hatching_success_prediction.dart';
export 'movement_analysis.dart';
export 'movement_point.dart';
export 'nest.dart';
export 'nest_analysis.dart';
export 'nest_reading.dart';
export 'raw_logger_reading.dart';
export 'rmu_info.dart';
export 'season_point.dart';
export 'season_reading.dart';
export 'season_simulation.dart';
export 'sex_ratio_pivot.dart';
export 'sex_ratio_prediction.dart';
export 'species_listing.dart';
export 'species_with_rmus.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_izl91ibh.AccelerometerReading>,
          _isc.getType<_iv6bbkh4.CalibratedReading>,
          _isc.getType<_ik7yzxgh.CalibrationPair>,
          _isc.getType<_iq3trsf7.DataloggerCalibration>,
          _isc.getType<_i2xez0c8.DataloggerUncertainty>,
          _isc.getType<_i4scetg6.HatchingSuccessPrediction>,
          _isc.getType<_ikee21yv.MovementAnalysis>,
          _isc.getType<_iwd774ul.MovementPoint>,
          _isc.getType<_i6fhmjbs.Nest>,
          _isc.getType<_ifrlvz7g.NestAnalysis>,
          _isc.getType<_iowmpkqx.NestReading>,
          _isc.getType<_ivjz2gz7.RawLoggerReading>,
          _isc.getType<_i325s35g.RmuInfo>,
          _isc.getType<_iezg90em.SeasonPoint>,
          _isc.getType<_i96buima.SeasonReading>,
          _isc.getType<_i7f6j451.SeasonSimulation>,
          _isc.getType<_ihriwh1u.SexRatioPivot>,
          _isc.getType<_ioqlzjrp.SexRatioPrediction>,
          _isc.getType<_ijlm4mi3.SpeciesListing>,
          _isc.getType<_iarca5an.SpeciesWithRmus>,
          _isc.getType<_izl91ibh.AccelerometerReading?>,
          _isc.getType<_iv6bbkh4.CalibratedReading?>,
          _isc.getType<_ik7yzxgh.CalibrationPair?>,
          _isc.getType<_iq3trsf7.DataloggerCalibration?>,
          _isc.getType<_i2xez0c8.DataloggerUncertainty?>,
          _isc.getType<_i4scetg6.HatchingSuccessPrediction?>,
          _isc.getType<_ikee21yv.MovementAnalysis?>,
          _isc.getType<_iwd774ul.MovementPoint?>,
          _isc.getType<_i6fhmjbs.Nest?>,
          _isc.getType<_ifrlvz7g.NestAnalysis?>,
          _isc.getType<_iowmpkqx.NestReading?>,
          _isc.getType<_ivjz2gz7.RawLoggerReading?>,
          _isc.getType<_i325s35g.RmuInfo?>,
          _isc.getType<_iezg90em.SeasonPoint?>,
          _isc.getType<_i96buima.SeasonReading?>,
          _isc.getType<_i7f6j451.SeasonSimulation?>,
          _isc.getType<_ihriwh1u.SexRatioPivot?>,
          _isc.getType<_ioqlzjrp.SexRatioPrediction?>,
          _isc.getType<_ijlm4mi3.SpeciesListing?>,
          _isc.getType<_iarca5an.SpeciesWithRmus?>,
          _isc.getType<List<_iv6bbkh4.CalibratedReading>>,
          _isc.getType<List<_iwd774ul.MovementPoint>>,
          _isc.getType<List<_iezg90em.SeasonPoint>>,
          _isc.getType<List<_iarca5an.SpeciesWithRmus>>,
          _isc.getType<List<_i325s35g.RmuInfo>>,
          _isc.getType<List<_i8sbfhnf.CalibrationPair>>,
          _isc.getType<List<_injp5ib0.RawLoggerReading>>,
          _isc.getType<List<_i41327yn.AccelerometerReading>>,
          _isc.getType<List<_iu5qz5bg.NestReading>>,
          _isc.getType<List<_i5d59xef.SeasonReading>>,
        ],
        modules: const [],
        classNames: const [
          'AccelerometerReading',
          'CalibratedReading',
          'CalibrationPair',
          'DataloggerCalibration',
          'DataloggerUncertainty',
          'HatchingSuccessPrediction',
          'MovementAnalysis',
          'MovementPoint',
          'Nest',
          'NestAnalysis',
          'NestReading',
          'RawLoggerReading',
          'RmuInfo',
          'SeasonPoint',
          'SeasonReading',
          'SeasonSimulation',
          'SexRatioPivot',
          'SexRatioPrediction',
          'SpeciesListing',
          'SpeciesWithRmus',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(dynamic data, [Type? t]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izl91ibh.AccelerometerReading) {
      return _izl91ibh.AccelerometerReading.fromJson(data) as T;
    }
    if (t == _iv6bbkh4.CalibratedReading) {
      return _iv6bbkh4.CalibratedReading.fromJson(data) as T;
    }
    if (t == _ik7yzxgh.CalibrationPair) {
      return _ik7yzxgh.CalibrationPair.fromJson(data) as T;
    }
    if (t == _iq3trsf7.DataloggerCalibration) {
      return _iq3trsf7.DataloggerCalibration.fromJson(data) as T;
    }
    if (t == _i2xez0c8.DataloggerUncertainty) {
      return _i2xez0c8.DataloggerUncertainty.fromJson(data) as T;
    }
    if (t == _i4scetg6.HatchingSuccessPrediction) {
      return _i4scetg6.HatchingSuccessPrediction.fromJson(data) as T;
    }
    if (t == _ikee21yv.MovementAnalysis) {
      return _ikee21yv.MovementAnalysis.fromJson(data) as T;
    }
    if (t == _iwd774ul.MovementPoint) {
      return _iwd774ul.MovementPoint.fromJson(data) as T;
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
    if (t == _ivjz2gz7.RawLoggerReading) {
      return _ivjz2gz7.RawLoggerReading.fromJson(data) as T;
    }
    if (t == _i325s35g.RmuInfo) {
      return _i325s35g.RmuInfo.fromJson(data) as T;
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
    if (t == _ihriwh1u.SexRatioPivot) {
      return _ihriwh1u.SexRatioPivot.fromJson(data) as T;
    }
    if (t == _ioqlzjrp.SexRatioPrediction) {
      return _ioqlzjrp.SexRatioPrediction.fromJson(data) as T;
    }
    if (t == _ijlm4mi3.SpeciesListing) {
      return _ijlm4mi3.SpeciesListing.fromJson(data) as T;
    }
    if (t == _iarca5an.SpeciesWithRmus) {
      return _iarca5an.SpeciesWithRmus.fromJson(data) as T;
    }
    if (t == _isc.getType<_izl91ibh.AccelerometerReading?>()) {
      return (data != null
              ? _izl91ibh.AccelerometerReading.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iv6bbkh4.CalibratedReading?>()) {
      return (data != null ? _iv6bbkh4.CalibratedReading.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ik7yzxgh.CalibrationPair?>()) {
      return (data != null ? _ik7yzxgh.CalibrationPair.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iq3trsf7.DataloggerCalibration?>()) {
      return (data != null
              ? _iq3trsf7.DataloggerCalibration.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i2xez0c8.DataloggerUncertainty?>()) {
      return (data != null
              ? _i2xez0c8.DataloggerUncertainty.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4scetg6.HatchingSuccessPrediction?>()) {
      return (data != null
              ? _i4scetg6.HatchingSuccessPrediction.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ikee21yv.MovementAnalysis?>()) {
      return (data != null ? _ikee21yv.MovementAnalysis.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwd774ul.MovementPoint?>()) {
      return (data != null ? _iwd774ul.MovementPoint.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6fhmjbs.Nest?>()) {
      return (data != null ? _i6fhmjbs.Nest.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ifrlvz7g.NestAnalysis?>()) {
      return (data != null ? _ifrlvz7g.NestAnalysis.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iowmpkqx.NestReading?>()) {
      return (data != null ? _iowmpkqx.NestReading.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivjz2gz7.RawLoggerReading?>()) {
      return (data != null ? _ivjz2gz7.RawLoggerReading.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i325s35g.RmuInfo?>()) {
      return (data != null ? _i325s35g.RmuInfo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iezg90em.SeasonPoint?>()) {
      return (data != null ? _iezg90em.SeasonPoint.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i96buima.SeasonReading?>()) {
      return (data != null ? _i96buima.SeasonReading.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i7f6j451.SeasonSimulation?>()) {
      return (data != null ? _i7f6j451.SeasonSimulation.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihriwh1u.SexRatioPivot?>()) {
      return (data != null ? _ihriwh1u.SexRatioPivot.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ioqlzjrp.SexRatioPrediction?>()) {
      return (data != null ? _ioqlzjrp.SexRatioPrediction.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ijlm4mi3.SpeciesListing?>()) {
      return (data != null ? _ijlm4mi3.SpeciesListing.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iarca5an.SpeciesWithRmus?>()) {
      return (data != null ? _iarca5an.SpeciesWithRmus.fromJson(data) : null)
          as T;
    }
    if (t == List<_iv6bbkh4.CalibratedReading>) {
      return (data as List)
              .map((e) => deserialize<_iv6bbkh4.CalibratedReading>(e))
              .toList()
          as T;
    }
    if (t == List<_iwd774ul.MovementPoint>) {
      return (data as List)
              .map((e) => deserialize<_iwd774ul.MovementPoint>(e))
              .toList()
          as T;
    }
    if (t == List<_iezg90em.SeasonPoint>) {
      return (data as List)
              .map((e) => deserialize<_iezg90em.SeasonPoint>(e))
              .toList()
          as T;
    }
    if (t == List<_iarca5an.SpeciesWithRmus>) {
      return (data as List)
              .map((e) => deserialize<_iarca5an.SpeciesWithRmus>(e))
              .toList()
          as T;
    }
    if (t == List<_i325s35g.RmuInfo>) {
      return (data as List)
              .map((e) => deserialize<_i325s35g.RmuInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_i8sbfhnf.CalibrationPair>) {
      return (data as List)
              .map((e) => deserialize<_i8sbfhnf.CalibrationPair>(e))
              .toList()
          as T;
    }
    if (t == List<_injp5ib0.RawLoggerReading>) {
      return (data as List)
              .map((e) => deserialize<_injp5ib0.RawLoggerReading>(e))
              .toList()
          as T;
    }
    if (t == List<_i41327yn.AccelerometerReading>) {
      return (data as List)
              .map((e) => deserialize<_i41327yn.AccelerometerReading>(e))
              .toList()
          as T;
    }
    if (t == List<_iu5qz5bg.NestReading>) {
      return (data as List)
              .map((e) => deserialize<_iu5qz5bg.NestReading>(e))
              .toList()
          as T;
    }
    if (t == List<_i5d59xef.SeasonReading>) {
      return (data as List)
              .map((e) => deserialize<_i5d59xef.SeasonReading>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izl91ibh.AccelerometerReading => 'AccelerometerReading',
      _iv6bbkh4.CalibratedReading => 'CalibratedReading',
      _ik7yzxgh.CalibrationPair => 'CalibrationPair',
      _iq3trsf7.DataloggerCalibration => 'DataloggerCalibration',
      _i2xez0c8.DataloggerUncertainty => 'DataloggerUncertainty',
      _i4scetg6.HatchingSuccessPrediction => 'HatchingSuccessPrediction',
      _ikee21yv.MovementAnalysis => 'MovementAnalysis',
      _iwd774ul.MovementPoint => 'MovementPoint',
      _i6fhmjbs.Nest => 'Nest',
      _ifrlvz7g.NestAnalysis => 'NestAnalysis',
      _iowmpkqx.NestReading => 'NestReading',
      _ivjz2gz7.RawLoggerReading => 'RawLoggerReading',
      _i325s35g.RmuInfo => 'RmuInfo',
      _iezg90em.SeasonPoint => 'SeasonPoint',
      _i96buima.SeasonReading => 'SeasonReading',
      _i7f6j451.SeasonSimulation => 'SeasonSimulation',
      _ihriwh1u.SexRatioPivot => 'SexRatioPivot',
      _ioqlzjrp.SexRatioPrediction => 'SexRatioPrediction',
      _ijlm4mi3.SpeciesListing => 'SpeciesListing',
      _iarca5an.SpeciesWithRmus => 'SpeciesWithRmus',
      _ => null,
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
      case _izl91ibh.AccelerometerReading():
        return 'AccelerometerReading';
      case _iv6bbkh4.CalibratedReading():
        return 'CalibratedReading';
      case _ik7yzxgh.CalibrationPair():
        return 'CalibrationPair';
      case _iq3trsf7.DataloggerCalibration():
        return 'DataloggerCalibration';
      case _i2xez0c8.DataloggerUncertainty():
        return 'DataloggerUncertainty';
      case _i4scetg6.HatchingSuccessPrediction():
        return 'HatchingSuccessPrediction';
      case _ikee21yv.MovementAnalysis():
        return 'MovementAnalysis';
      case _iwd774ul.MovementPoint():
        return 'MovementPoint';
      case _i6fhmjbs.Nest():
        return 'Nest';
      case _ifrlvz7g.NestAnalysis():
        return 'NestAnalysis';
      case _iowmpkqx.NestReading():
        return 'NestReading';
      case _ivjz2gz7.RawLoggerReading():
        return 'RawLoggerReading';
      case _i325s35g.RmuInfo():
        return 'RmuInfo';
      case _iezg90em.SeasonPoint():
        return 'SeasonPoint';
      case _i96buima.SeasonReading():
        return 'SeasonReading';
      case _i7f6j451.SeasonSimulation():
        return 'SeasonSimulation';
      case _ihriwh1u.SexRatioPivot():
        return 'SexRatioPivot';
      case _ioqlzjrp.SexRatioPrediction():
        return 'SexRatioPrediction';
      case _ijlm4mi3.SpeciesListing():
        return 'SpeciesListing';
      case _iarca5an.SpeciesWithRmus():
        return 'SpeciesWithRmus';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AccelerometerReading') {
      return deserialize<_izl91ibh.AccelerometerReading>(data['data']);
    }
    if (dataClassName == 'CalibratedReading') {
      return deserialize<_iv6bbkh4.CalibratedReading>(data['data']);
    }
    if (dataClassName == 'CalibrationPair') {
      return deserialize<_ik7yzxgh.CalibrationPair>(data['data']);
    }
    if (dataClassName == 'DataloggerCalibration') {
      return deserialize<_iq3trsf7.DataloggerCalibration>(data['data']);
    }
    if (dataClassName == 'DataloggerUncertainty') {
      return deserialize<_i2xez0c8.DataloggerUncertainty>(data['data']);
    }
    if (dataClassName == 'HatchingSuccessPrediction') {
      return deserialize<_i4scetg6.HatchingSuccessPrediction>(data['data']);
    }
    if (dataClassName == 'MovementAnalysis') {
      return deserialize<_ikee21yv.MovementAnalysis>(data['data']);
    }
    if (dataClassName == 'MovementPoint') {
      return deserialize<_iwd774ul.MovementPoint>(data['data']);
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
    if (dataClassName == 'RawLoggerReading') {
      return deserialize<_ivjz2gz7.RawLoggerReading>(data['data']);
    }
    if (dataClassName == 'RmuInfo') {
      return deserialize<_i325s35g.RmuInfo>(data['data']);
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
    if (dataClassName == 'SexRatioPivot') {
      return deserialize<_ihriwh1u.SexRatioPivot>(data['data']);
    }
    if (dataClassName == 'SexRatioPrediction') {
      return deserialize<_ioqlzjrp.SexRatioPrediction>(data['data']);
    }
    if (dataClassName == 'SpeciesListing') {
      return deserialize<_ijlm4mi3.SpeciesListing>(data['data']);
    }
    if (dataClassName == 'SpeciesWithRmus') {
      return deserialize<_iarca5an.SpeciesWithRmus>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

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
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
