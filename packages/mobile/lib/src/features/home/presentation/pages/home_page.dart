import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../router/routes.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergo')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Bienvenue sur Emergo',
              style: Theme.of(context).textTheme.displayLarge,
            ),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'Suis tes nids de tortues et leurs prédictions d\'incubation.',
            ),
            const Spacer(),
            PrimaryButton(
              label: 'Prédire un sex-ratio',
              onPressed: () => context.go(AppRoutes.sexRatio),
            ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton(
              onPressed: () => context.go(AppRoutes.nests),
              child: const Text('Voir mes nids'),
            ),
          ],
        ),
      ),
    );
  }
}
