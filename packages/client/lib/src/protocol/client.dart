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
import 'dart:async' as _ida;

import 'package:emergo_client/src/protocol/accelerometer_reading.dart'
    as _i41327yn;
import 'package:emergo_client/src/protocol/calibration_pair.dart' as _i8sbfhnf;
import 'package:emergo_client/src/protocol/datalogger_calibration.dart'
    as _ijugtcrd;
import 'package:emergo_client/src/protocol/datalogger_uncertainty.dart'
    as _iuq5di12;
import 'package:emergo_client/src/protocol/hatching_success_prediction.dart'
    as _ivf69t8x;
import 'package:emergo_client/src/protocol/movement_analysis.dart' as _i83kp8v1;
import 'package:emergo_client/src/protocol/nest_analysis.dart' as _izwcrzu1;
import 'package:emergo_client/src/protocol/nest_reading.dart' as _iu5qz5bg;
import 'package:emergo_client/src/protocol/raw_logger_reading.dart'
    as _injp5ib0;
import 'package:emergo_client/src/protocol/season_reading.dart' as _i5d59xef;
import 'package:emergo_client/src/protocol/season_simulation.dart' as _iwo2qa11;
import 'package:emergo_client/src/protocol/sex_ratio_pivot.dart' as _ioy5e5a5;
import 'package:emergo_client/src/protocol/sex_ratio_prediction.dart'
    as _ixrt2xft;
import 'package:emergo_client/src/protocol/species_listing.dart' as _inn21jx7;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import 'protocol.dart' as _il2as5qe;

/// {@category Endpoint}
class EndpointDatalogger extends _isc.EndpointRef {
  EndpointDatalogger(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'datalogger';

  _ida.Future<_iuq5di12.DataloggerUncertainty> uncertainty({
    required double maxTimeMinutes,
    required double sampleRateMinutes,
    required double accuracyCelsius,
    required double resolutionCelsius,
  }) => caller.callServerEndpoint<_iuq5di12.DataloggerUncertainty>(
    'datalogger',
    'uncertainty',
    {
      'maxTimeMinutes': maxTimeMinutes,
      'sampleRateMinutes': sampleRateMinutes,
      'accuracyCelsius': accuracyCelsius,
      'resolutionCelsius': resolutionCelsius,
    },
  );

  _ida.Future<_ijugtcrd.DataloggerCalibration> calibrate({
    required List<_i8sbfhnf.CalibrationPair> pairs,
    required List<_injp5ib0.RawLoggerReading> series,
  }) => caller.callServerEndpoint<_ijugtcrd.DataloggerCalibration>(
    'datalogger',
    'calibrate',
    {'pairs': pairs, 'series': series},
  );

  _ida.Future<_i83kp8v1.MovementAnalysis> movement({
    required List<_i41327yn.AccelerometerReading> readings,
    double? daysQuiet,
    double? skipDays,
    double? k,
    int? windowSize,
  }) => caller.callServerEndpoint<_i83kp8v1.MovementAnalysis>(
    'datalogger',
    'movement',
    {
      'readings': readings,
      'daysQuiet': daysQuiet,
      'skipDays': skipDays,
      'k': k,
      'windowSize': windowSize,
    },
  );
}

/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  _ida.Future<String> hello(String name) =>
      caller.callServerEndpoint<String>('greeting', 'hello', {'name': name});
}

/// {@category Endpoint}
class EndpointHatchingSuccess extends _isc.EndpointRef {
  EndpointHatchingSuccess(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'hatchingSuccess';

  _ida.Future<_ivf69t8x.HatchingSuccessPrediction> predict({
    required double temperatureCelsius,
    String? species,
  }) => caller.callServerEndpoint<_ivf69t8x.HatchingSuccessPrediction>(
    'hatchingSuccess',
    'predict',
    {'temperatureCelsius': temperatureCelsius, 'species': species},
  );
}

/// {@category Endpoint}
class EndpointNests extends _isc.EndpointRef {
  EndpointNests(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'nests';

  _ida.Future<_izwcrzu1.NestAnalysis> analyze({
    required String nestId,
    required List<_iu5qz5bg.NestReading> readings,
    String? species,
    String? rmu,
  }) => caller.callServerEndpoint<_izwcrzu1.NestAnalysis>('nests', 'analyze', {
    'nestId': nestId,
    'readings': readings,
    'species': species,
    'rmu': rmu,
  });
}

/// {@category Endpoint}
class EndpointSeason extends _isc.EndpointRef {
  EndpointSeason(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'season';

  _ida.Future<_iwo2qa11.SeasonSimulation> simulate({
    required List<_i5d59xef.SeasonReading> readings,
    String? species,
    String? rmu,
    int? skipHours,
  }) => caller.callServerEndpoint<_iwo2qa11.SeasonSimulation>(
    'season',
    'simulate',
    {
      'readings': readings,
      'species': species,
      'rmu': rmu,
      'skipHours': skipHours,
    },
  );
}

/// {@category Endpoint}
class EndpointSexRatio extends _isc.EndpointRef {
  EndpointSexRatio(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'sexRatio';

  _ida.Future<_ixrt2xft.SexRatioPrediction> predict({
    required double temperatureCelsius,
    String? species,
    String? rmu,
  }) => caller.callServerEndpoint<_ixrt2xft.SexRatioPrediction>(
    'sexRatio',
    'predict',
    {'temperatureCelsius': temperatureCelsius, 'species': species, 'rmu': rmu},
  );

  _ida.Future<_ioy5e5a5.SexRatioPivot> getPivot({
    String? species,
    String? rmu,
  }) => caller.callServerEndpoint<_ioy5e5a5.SexRatioPivot>(
    'sexRatio',
    'getPivot',
    {'species': species, 'rmu': rmu},
  );
}

/// {@category Endpoint}
class EndpointSpecies extends _isc.EndpointRef {
  EndpointSpecies(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'species';

  _ida.Future<_inn21jx7.SpeciesListing> listTsd() => caller
      .callServerEndpoint<_inn21jx7.SpeciesListing>('species', 'listTsd', {});
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(_isc.MethodCallContext, Object, StackTrace)? onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    datalogger = EndpointDatalogger(this);
    greeting = EndpointGreeting(this);
    hatchingSuccess = EndpointHatchingSuccess(this);
    nests = EndpointNests(this);
    season = EndpointSeason(this);
    sexRatio = EndpointSexRatio(this);
    species = EndpointSpecies(this);
  }

  late final EndpointDatalogger datalogger;

  late final EndpointGreeting greeting;

  late final EndpointHatchingSuccess hatchingSuccess;

  late final EndpointNests nests;

  late final EndpointSeason season;

  late final EndpointSexRatio sexRatio;

  late final EndpointSpecies species;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'datalogger': datalogger,
    'greeting': greeting,
    'hatchingSuccess': hatchingSuccess,
    'nests': nests,
    'season': season,
    'sexRatio': sexRatio,
    'species': species,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
