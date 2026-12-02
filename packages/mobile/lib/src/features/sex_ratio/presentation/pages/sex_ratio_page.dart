import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../shared/widgets/app_app_bar.dart';
import '../../domain/entities/sex_ratio_prediction.dart';
import '../providers/sex_ratio_providers.dart';
import '../widgets/sex_ratio_result_card.dart';
import '../widgets/temperature_input.dart';

class SexRatioPage extends ConsumerStatefulWidget {
  const SexRatioPage({super.key});

  @override
  ConsumerState<SexRatioPage> createState() => _SexRatioPageState();
}

class _SexRatioPageState extends ConsumerState<SexRatioPage> {
  double _temperature = 29.5;

  Future<void> _onSubmit() async {
    await ref
        .read(sexRatioControllerProvider.notifier)
        .predict(temperatureCelsius: _temperature);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(sexRatioControllerProvider);
    return Scaffold(
      appBar: const AppAppBar(title: 'Sex-ratio'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Eretmochelys imbricata',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              Text(
                'RMU Northwest Atlantic',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.lg),
              TemperatureInput(
                value: _temperature,
                onChanged: (v) => setState(() => _temperature = v),
                enabled: !state.isLoading,
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                label: 'Prédire',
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

  final AsyncValue<SexRatioPrediction?> state;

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
        return SexRatioResultCard(prediction: data);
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
}
