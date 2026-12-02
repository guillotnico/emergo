# client

Client Serverpod typé partagé entre mobile et dashboard.

Le contenu de `lib/` est généré automatiquement à partir du server :

```bash
cd packages/server
serverpod generate
```

Après génération, tu peux l'utiliser ainsi côté Flutter :

```dart
import 'package:emergo_client/emergo_client.dart';

final apiClient = Client('http://localhost:8080/')
  ..connectivityMonitor = FlutterConnectivityMonitor();

final greeting = await apiClient.greeting.hello('Nicolas');
```

> `FlutterConnectivityMonitor` vient de `serverpod_flutter`, ajoute-le
> au `pubspec.yaml` du mobile/dashboard si tu en as besoin.
