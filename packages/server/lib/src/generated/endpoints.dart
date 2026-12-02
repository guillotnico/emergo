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
import 'package:emergo_server/src/generated/nest_reading.dart' as _ia26uoaj;
import 'package:emergo_server/src/generated/season_reading.dart' as _ifchqvuo;
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/greeting_endpoint.dart' as _imlzn9oq;
import '../endpoints/hatching_success_endpoint.dart' as _iw1t6ez7;
import '../endpoints/nests_endpoint.dart' as _idi938pn;
import '../endpoints/season_endpoint.dart' as _i0aubc3j;
import '../endpoints/sex_ratio_endpoint.dart' as _iii1pvs6;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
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
    };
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
        )
      },
    );
  }
}
