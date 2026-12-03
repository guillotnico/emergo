import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../shared/widgets/app_app_bar.dart';
import '../../domain/entities/uncertainty.dart';
import '../providers/datalogger_providers.dart';

class UncertaintyPage extends ConsumerStatefulWidget {
  const UncertaintyPage({super.key});

  @override
  ConsumerState<UncertaintyPage> createState() => _UncertaintyPageState();
}

class _UncertaintyPageState extends ConsumerState<UncertaintyPage> {
  double _durationHours = 24;
  double _sampleRateMinutes = 30;
  double _accuracyCelsius = 0.5;
  double _resolutionCelsius = 0.5;

  Future<void> _onSubmit() async {
    await ref.read(uncertaintyControllerProvider.notifier).compute(
          maxTimeMinutes: _durationHours * 60,
          sampleRateMinutes: _sampleRateMinutes,
          accuracyCelsius: _accuracyCelsius,
          resolutionCelsius: _resolutionCelsius,
        );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(uncertaintyControllerProvider);
    return Scaffold(
      appBar: const AppAppBar(title: 'Incertitude moyenne'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Largeur de l\'intervalle de confiance à 95 % de la moyenne '
                'de température selon les caractéristiques de ton capteur.',
                style: TextStyle(fontSize: 13),
              ),
              const SizedBox(height: AppSpacing.lg),
              _SliderRow(
                label: 'Durée d\'enregistrement',
                value: _durationHours,
                min: 1,
                max: 720,
                divisions: 719,
                unit: ' h',
                onChanged: (v) => setState(() => _durationHours = v),
              ),
              _SliderRow(
                label: 'Cadence d\'échantillonnage',
                value: _sampleRateMinutes,
                min: 1,
                max: 240,
                divisions: 239,
                unit: ' min',
                onChanged: (v) => setState(() => _sampleRateMinutes = v),
              ),
              _SliderRow(
                label: 'Précision (± °C)',
                value: _accuracyCelsius,
                min: 0.1,
                max: 2,
                divisions: 19,
                unit: ' °C',
                onChanged: (v) => setState(() => _accuracyCelsius = v),
              ),
              _SliderRow(
                label: 'Résolution',
                value: _resolutionCelsius,
                min: 0.1,
                max: 2,
                divisions: 19,
                unit: ' °C',
                onChanged: (v) => setState(() => _resolutionCelsius = v),
              ),
              const SizedBox(height: AppSpacing.md),
              PrimaryButton(
                label: 'Calculer',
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

class _SliderRow extends StatelessWidget {
  const _SliderRow({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.unit,
    required this.onChanged,
  });

  final String label;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final String unit;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: Theme.of(context).textTheme.labelLarge),
            Text(
              '${value.toStringAsFixed(value < 10 ? 1 : 0)}$unit',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: divisions,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

class _ResultPanel extends StatelessWidget {
  const _ResultPanel({required this.state});

  final AsyncValue<DataloggerUncertainty?> state;

  @override
  Widget build(BuildContext context) {
    return state.when(
      data: (data) {
        if (data == null) {
          return const Center(
            child: Text('Ajuste les curseurs puis appuie sur Calculer.'),
          );
        }
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Intervalle 95 % de la moyenne',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  '± ${(data.widthCelsius / 2).toStringAsFixed(3)} °C',
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Largeur totale : ${data.widthCelsius.toStringAsFixed(3)} °C',
                ),
              ],
            ),
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(
        child: Text(
          'Erreur : $e',
          textAlign: TextAlign.center,
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ),
    );
  }
}
