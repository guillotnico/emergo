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

import 'package:emergo_client/src/protocol/nest_analysis.dart' as _izwcrzu1;
import 'package:emergo_client/src/protocol/nest_reading.dart' as _iu5qz5bg;
import 'package:emergo_client/src/protocol/sex_ratio_prediction.dart'
    as _ixrt2xft;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import 'protocol.dart' as _il2as5qe;

/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  _ida.Future<String> hello(String name) =>
      caller.callServerEndpoint<String>('greeting', 'hello', {'name': name});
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
    greeting = EndpointGreeting(this);
    nests = EndpointNests(this);
    sexRatio = EndpointSexRatio(this);
  }

  late final EndpointGreeting greeting;

  late final EndpointNests nests;

  late final EndpointSexRatio sexRatio;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'greeting': greeting,
    'nests': nests,
    'sexRatio': sexRatio,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
