import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../router/routes.dart';
import '../../../../shared/widgets/app_app_bar.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const AppAppBar(title: 'Emergo', showBack: false),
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
              label: 'Analyser un nid',
              onPressed: () => context.push(AppRoutes.nestAnalysis),
            ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton(
              onPressed: () => context.push(AppRoutes.seasonSimulation),
              child: const Text('Simuler une saison'),
            ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton(
              onPressed: () => context.push(AppRoutes.sexRatio),
              child: const Text('Prédire un sex-ratio (température constante)'),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextButton(
              onPressed: () => context.push(AppRoutes.nests),
              child: const Text('Voir mes nids (WIP)'),
            ),
          ],
        ),
      ),
    );
  }
}
