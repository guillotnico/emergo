import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../router/routes.dart';
import '../../../../shared/widgets/app_app_bar.dart';

class DataloggerToolsPage extends ConsumerWidget {
  const DataloggerToolsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const AppAppBar(title: 'Outils capteur'),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _ToolCard(
                icon: Icons.insights_outlined,
                title: 'Incertitude de la moyenne',
                subtitle:
                    'Selon la précision, la résolution et la cadence du logger.',
                onTap: () => context.push(AppRoutes.dataloggerUncertainty),
              ),
              const SizedBox(height: AppSpacing.md),
              _ToolCard(
                icon: Icons.tune_outlined,
                title: 'Étalonnage',
                subtitle:
                    'Corrige une série à partir de points étalons (vrai vs lu).',
                onTap: () => context.push(AppRoutes.dataloggerCalibration),
              ),
              const SizedBox(height: AppSpacing.md),
              _ToolCard(
                icon: Icons.graphic_eq,
                title: 'Détection de mouvement',
                subtitle:
                    'Analyse une série accéléromètre, détecte les pics d\'activité.',
                onTap: () => context.push(AppRoutes.dataloggerMovement),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ToolCard extends StatelessWidget {
  const _ToolCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              Icon(icon, size: 32, color: AppColors.primary),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(subtitle, style: const TextStyle(fontSize: 13)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
