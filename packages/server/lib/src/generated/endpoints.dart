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
import '../endpoints/greeting_endpoint.dart' as _imlzn9oq;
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
