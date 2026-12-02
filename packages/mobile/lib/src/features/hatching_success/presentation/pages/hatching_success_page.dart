import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../shared/widgets/app_app_bar.dart';
import '../../domain/entities/hatching_success_prediction.dart';
import '../providers/hatching_success_providers.dart';

class HatchingSuccessPage extends ConsumerStatefulWidget {
  const HatchingSuccessPage({super.key});

  @override
  ConsumerState<HatchingSuccessPage> createState() =>
      _HatchingSuccessPageState();
}

class _HatchingSuccessPageState extends ConsumerState<HatchingSuccessPage> {
  double _temperature = 29.5;

  Future<void> _onSubmit() async {
    await ref
        .read(hatchingSuccessControllerProvider.notifier)
        .predict(temperatureCelsius: _temperature);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(hatchingSuccessControllerProvider);
    return Scaffold(
      appBar: const AppAppBar(title: 'Succès d\'éclosion'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Caretta caretta',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const Text(
                'Toutes populations confondues (DatabaseTSD).',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                '${_temperature.toStringAsFixed(1)} °C',
                style: Theme.of(context).textTheme.displayLarge,
                textAlign: TextAlign.center,
              ),
              Slider(
                value: _temperature,
                min: 20,
                max: 36,
                divisions: 160,
                label: '${_temperature.toStringAsFixed(1)} °C',
                onChanged: state.isLoading
                    ? null
                    : (v) => setState(() => _temperature = v),
              ),
              const SizedBox(height: AppSpacing.md),
              PrimaryButton(
                label: 'Prédire le succès',
                isLoading: state.isLoading,
                onPressed: state.isLoading ? null : _onSubmit,
              ),
              const SizedBox(height: AppSpacing.xl),
              _ResultPanel(state: state),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultPanel extends StatelessWidget {
  const _ResultPanel({required this.state});

  final AsyncValue<HatchingSuccessPrediction?> state;

  @override
  Widget build(BuildContext context) {
    return state.when(
      data: (data) {
        if (data == null) {
          return const Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: Text(
              'Ajuste la température et appuie sur Prédire.',
              textAlign: TextAlign.center,
            ),
          );
        }
        final pct = data.hatchingSuccess * 100;
        final color = _colorForSuccess(pct);
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'À ${data.temperatureCelsius.toStringAsFixed(1)} °C',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  '${pct.toStringAsFixed(1)} % des œufs éclosent',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        color: color,
                      ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(_interpretation(pct)),
              ],
            ),
          ),
        );
      },
      loading: () => const Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Text(
          'Erreur : $e',
          textAlign: TextAlign.center,
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ),
    );
  }

  Color _colorForSuccess(double pct) {
    if (pct < 20) return AppColors.error;
    if (pct < 60) return AppColors.secondary;
    return AppColors.primary;
  }

  String _interpretation(double pct) {
    if (pct < 5) return 'Mortalité quasi totale.';
    if (pct < 30) return 'Mortalité élevée.';
    if (pct < 60) return 'Succès modéré.';
    if (pct < 80) return 'Bon succès.';
    return 'Conditions thermiques optimales.';
  }
}
