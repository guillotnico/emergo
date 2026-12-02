import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../shared/widgets/app_app_bar.dart';
import '../providers/nests_providers.dart';

class NestDetailPage extends ConsumerWidget {
  const NestDetailPage({required this.nestId, super.key});

  final String nestId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nestAsync = ref.watch(nestByIdProvider(nestId));
    return Scaffold(
      appBar: const AppAppBar(title: 'Détail du nid'),
      body: nestAsync.when(
        loading: () => const LoadingIndicator(),
        error: (e, _) => Center(child: Text('Erreur : $e')),
        data: (nest) => Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(nest.label,
                  style: Theme.of(context).textTheme.displayLarge),
              const SizedBox(height: AppSpacing.md),
              Text('Date de ponte : ${nest.layingDate.toIso8601String()}'),
              if (nest.predictedHatchDate != null)
                Text(
                  'Éclosion prédite : '
                  '${nest.predictedHatchDate!.toIso8601String()}',
                ),
            ],
          ),
        ),
      ),
    );
  }
}
