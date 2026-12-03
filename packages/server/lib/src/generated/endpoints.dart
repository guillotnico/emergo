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
import 'package:emergo_server/src/generated/accelerometer_reading.dart'
    as _ivxh7x7s;
import 'package:emergo_server/src/generated/calibration_pair.dart' as _ippcztzw;
import 'package:emergo_server/src/generated/nest_reading.dart' as _ia26uoaj;
import 'package:emergo_server/src/generated/raw_logger_reading.dart'
    as _ixops5qb;
import 'package:emergo_server/src/generated/season_reading.dart' as _ifchqvuo;
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/datalogger_endpoint.dart' as _it7lysqx;
import '../endpoints/greeting_endpoint.dart' as _imlzn9oq;
import '../endpoints/hatching_success_endpoint.dart' as _iw1t6ez7;
import '../endpoints/nests_endpoint.dart' as _idi938pn;
import '../endpoints/season_endpoint.dart' as _i0aubc3j;
import '../endpoints/sex_ratio_endpoint.dart' as _iii1pvs6;
import '../endpoints/species_endpoint.dart' as _imd7nq0i;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'datalogger': _it7lysqx.DataloggerEndpoint()
        ..initialize(
          server,
          'datalogger',
          null,
        ),
      'greeting': _imlzn9oq.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'hatchingSuccess': _iw1t6ez7.HatchingSuccessEndpoint()
        ..initialize(
          server,
          'hatchingSuccess',
          null,
        ),
      'nests': _idi938pn.NestsEndpoint()
        ..initialize(
          server,
          'nests',
          null,
        ),
      'season': _i0aubc3j.SeasonEndpoint()
        ..initialize(
          server,
          'season',
          null,
        ),
      'sexRatio': _iii1pvs6.SexRatioEndpoint()
        ..initialize(
          server,
          'sexRatio',
          null,
        ),
      'species': _imd7nq0i.SpeciesEndpoint()
        ..initialize(
          server,
          'species',
          null,
        ),
    };
    connectors['datalogger'] = _is.EndpointConnector(
      name: 'datalogger',
      endpoint: endpoints['datalogger']!,
      methodConnectors: {
        'uncertainty': _is.MethodConnector(
          name: 'uncertainty',
          params: {
            'maxTimeMinutes': _is.ParameterDescription(
              name: 'maxTimeMinutes',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'sampleRateMinutes': _is.ParameterDescription(
              name: 'sampleRateMinutes',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'accuracyCelsius': _is.ParameterDescription(
              name: 'accuracyCelsius',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'resolutionCelsius': _is.ParameterDescription(
              name: 'resolutionCelsius',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['datalogger'] as _it7lysqx.DataloggerEndpoint)
                  .uncertainty(
            session,
            maxTimeMinutes: params['maxTimeMinutes'],
            sampleRateMinutes: params['sampleRateMinutes'],
            accuracyCelsius: params['accuracyCelsius'],
            resolutionCelsius: params['resolutionCelsius'],
          ),
        ),
        'calibrate': _is.MethodConnector(
          name: 'calibrate',
          params: {
            'pairs': _is.ParameterDescription(
              name: 'pairs',
              type: _is.getType<List<_ippcztzw.CalibrationPair>>(),
              nullable: false,
            ),
            'series': _is.ParameterDescription(
              name: 'series',
              type: _is.getType<List<_ixops5qb.RawLoggerReading>>(),
              nullable: false,
            ),
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['datalogger'] as _it7lysqx.DataloggerEndpoint)
                  .calibrate(
            session,
            pairs: params['pairs'],
            series: params['series'],
          ),
        ),
        'movement': _is.MethodConnector(
          name: 'movement',
          params: {
            'readings': _is.ParameterDescription(
              name: 'readings',
              type: _is.getType<List<_ivxh7x7s.AccelerometerReading>>(),
              nullable: false,
            ),
            'daysQuiet': _is.ParameterDescription(
              name: 'daysQuiet',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'skipDays': _is.ParameterDescription(
              name: 'skipDays',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'k': _is.ParameterDescription(
              name: 'k',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'windowSize': _is.ParameterDescription(
              name: 'windowSize',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['datalogger'] as _it7lysqx.DataloggerEndpoint)
                  .movement(
            session,
            readings: params['readings'],
            daysQuiet: params['daysQuiet'],
            skipDays: params['skipDays'],
            k: params['k'],
            windowSize: params['windowSize'],
          ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['greeting'] as _imlzn9oq.GreetingEndpoint).hello(
            session,
            params['name'],
          ),
        )
      },
    );
    connectors['hatchingSuccess'] = _is.EndpointConnector(
      name: 'hatchingSuccess',
      endpoint: endpoints['hatchingSuccess']!,
      methodConnectors: {
        'predict': _is.MethodConnector(
          name: 'predict',
          params: {
            'temperatureCelsius': _is.ParameterDescription(
              name: 'temperatureCelsius',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'species': _is.ParameterDescription(
              name: 'species',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['hatchingSuccess']
                      as _iw1t6ez7.HatchingSuccessEndpoint)
                  .predict(
            session,
            temperatureCelsius: params['temperatureCelsius'],
            species: params['species'],
          ),
        )
      },
    );
    connectors['nests'] = _is.EndpointConnector(
      name: 'nests',
      endpoint: endpoints['nests']!,
      methodConnectors: {
        'analyze': _is.MethodConnector(
          name: 'analyze',
          params: {
            'nestId': _is.ParameterDescription(
              name: 'nestId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'readings': _is.ParameterDescription(
              name: 'readings',
              type: _is.getType<List<_ia26uoaj.NestReading>>(),
              nullable: false,
            ),
            'species': _is.ParameterDescription(
              name: 'species',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'rmu': _is.ParameterDescription(
              name: 'rmu',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['nests'] as _idi938pn.NestsEndpoint).analyze(
            session,
            nestId: params['nestId'],
            readings: params['readings'],
            species: params['species'],
            rmu: params['rmu'],
          ),
        )
      },
    );
    connectors['season'] = _is.EndpointConnector(
      name: 'season',
      endpoint: endpoints['season']!,
      methodConnectors: {
        'simulate': _is.MethodConnector(
          name: 'simulate',
          params: {
            'readings': _is.ParameterDescription(
              name: 'readings',
              type: _is.getType<List<_ifchqvuo.SeasonReading>>(),
              nullable: false,
            ),
            'species': _is.ParameterDescription(
              name: 'species',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'rmu': _is.ParameterDescription(
              name: 'rmu',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'skipHours': _is.ParameterDescription(
              name: 'skipHours',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['season'] as _i0aubc3j.SeasonEndpoint).simulate(
            session,
            readings: params['readings'],
            species: params['species'],
            rmu: params['rmu'],
            skipHours: params['skipHours'],
          ),
        )
      },
    );
    connectors['sexRatio'] = _is.EndpointConnector(
      name: 'sexRatio',
      endpoint: endpoints['sexRatio']!,
      methodConnectors: {
        'predict': _is.MethodConnector(
          name: 'predict',
          params: {
            'temperatureCelsius': _is.ParameterDescription(
              name: 'temperatureCelsius',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'species': _is.ParameterDescription(
              name: 'species',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'rmu': _is.ParameterDescription(
              name: 'rmu',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['sexRatio'] as _iii1pvs6.SexRatioEndpoint).predict(
            session,
            temperatureCelsius: params['temperatureCelsius'],
            species: params['species'],
            rmu: params['rmu'],
          ),
        ),
        'getPivot': _is.MethodConnector(
          name: 'getPivot',
          params: {
            'species': _is.ParameterDescription(
              name: 'species',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'rmu': _is.ParameterDescription(
              name: 'rmu',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['sexRatio'] as _iii1pvs6.SexRatioEndpoint).getPivot(
            session,
            species: params['species'],
            rmu: params['rmu'],
          ),
        ),
      },
    );
    connectors['species'] = _is.EndpointConnector(
      name: 'species',
      endpoint: endpoints['species']!,
      methodConnectors: {
        'listTsd': _is.MethodConnector(
          name: 'listTsd',
          params: {},
          call: (
            _is.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['species'] as _imd7nq0i.SpeciesEndpoint)
                  .listTsd(session),
        )
      },
    );
  }
}
