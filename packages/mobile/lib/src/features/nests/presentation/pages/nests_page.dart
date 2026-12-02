import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../shared/widgets/app_app_bar.dart';
import '../providers/nests_providers.dart';

class NestsPage extends ConsumerWidget {
  const NestsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nestsAsync = ref.watch(nestsProvider);
    return Scaffold(
      appBar: const AppAppBar(title: 'Mes nids'),
      body: nestsAsync.when(
        loading: () => const LoadingIndicator(label: 'Chargement des nids'),
        error: (e, _) => Center(child: Text('Erreur : $e')),
        data: (nests) => ListView.separated(
          padding: const EdgeInsets.all(AppSpacing.md),
          itemCount: nests.length,
          separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
          itemBuilder: (context, index) {
            final nest = nests[index];
            return ListTile(
              title: Text(nest.label),
              subtitle: Text('Pondu le ${nest.layingDate.toIso8601String()}'),
              onTap: () => context.push('/nests/${nest.id}'),
            );
          },
        ),
      ),
    );
  }
}
