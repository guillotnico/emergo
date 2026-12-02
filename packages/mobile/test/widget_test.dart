import 'package:emergo/src/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('L\'app démarre et affiche l\'accueil', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: EmergoApp()));
    await tester.pumpAndSettle();

    expect(find.text('Emergo'), findsOneWidget);
    expect(find.text('Bienvenue sur Emergo'), findsOneWidget);
  });
}
