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
              icon: Icons.biotech_outlined,
              onPressed: () => context.push(AppRoutes.nestAnalysis),
            ),
            const SizedBox(height: AppSpacing.md),
            OutlinedButton.icon(
              onPressed: () => context.push(AppRoutes.seasonSimulation),
              icon: const Icon(Icons.calendar_month_outlined),
              label: const Text('Simuler une saison'),
            ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              onPressed: () => context.push(AppRoutes.sexRatio),
              icon: const Icon(Icons.thermostat_outlined),
              label: const Text('Prédire un sex-ratio'),
            ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              onPressed: () => context.push(AppRoutes.hatchingSuccess),
              icon: const Icon(Icons.egg_alt_outlined),
              label: const Text('Prédire le succès d\'éclosion'),
            ),
            const SizedBox(height: AppSpacing.md),
            OutlinedButton.icon(
              onPressed: () => context.push(AppRoutes.dataloggerTools),
              icon: const Icon(Icons.settings_input_antenna_outlined),
              label: const Text('Outils capteur'),
            ),
            const SizedBox(height: AppSpacing.md),
            TextButton.icon(
              onPressed: () => context.push(AppRoutes.nests),
              icon: const Icon(Icons.list_alt_outlined, size: 20),
              label: const Text('Voir mes nids (WIP)'),
            ),
          ],
        ),
      ),
    );
  }
}
