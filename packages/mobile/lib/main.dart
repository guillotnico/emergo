import 'dart:async';

import 'package:emergo_client/emergo_client.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'src/app.dart';
import 'src/features/sex_ratio/presentation/providers/sex_ratio_providers.dart';

const String _apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://localhost:8080/',
);

void main() {
  runZonedGuarded(
    () {
      WidgetsFlutterBinding.ensureInitialized();

      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
        if (kDebugMode) {
          debugPrint('FlutterError: ${details.exceptionAsString()}');
          if (details.stack != null) {
            debugPrintStack(stackTrace: details.stack, label: 'FlutterError');
          }
        }
      };

      PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
        if (kDebugMode) {
          debugPrint('PlatformDispatcher error: $error');
          debugPrintStack(stackTrace: stack, label: 'PlatformDispatcher');
        }
        return true;
      };

      final apiClient = Client(_apiBaseUrl);

      runApp(
        ProviderScope(
          observers: kDebugMode ? const [_DebugProviderObserver()] : const [],
          overrides: [
            apiClientProvider.overrideWithValue(apiClient),
          ],
          child: const EmergoApp(),
        ),
      );
    },
    (Object error, StackTrace stack) {
      if (kDebugMode) {
        debugPrint('Zone uncaught error: $error');
        debugPrintStack(stackTrace: stack, label: 'ZonedGuarded');
      }
    },
  );
}

base class _DebugProviderObserver extends ProviderObserver {
  const _DebugProviderObserver();

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) {
    debugPrint('Riverpod provider failed: ${context.provider} -> $error');
    debugPrintStack(stackTrace: stackTrace, label: 'Riverpod');
  }
}
