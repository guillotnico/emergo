import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../shared/widgets/app_app_bar.dart';
import '../../domain/entities/sex_ratio_pivot.dart';
import '../../domain/entities/sex_ratio_prediction.dart';
import '../../domain/entities/species_info.dart';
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
  String? _species;
  String? _rmu;

  @override
  Widget build(BuildContext context) {
    final speciesAsync = ref.watch(speciesTsdProvider);
    final predictState = ref.watch(sexRatioControllerProvider);

    return Scaffold(
      appBar: const AppAppBar(title: 'Sex-ratio'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              speciesAsync.when(
                data: (list) => _SpeciesPicker(
                  species: list,
                  selectedSpecies: _species,
                  selectedRmu: _rmu,
                  onChanged: (s, r) {
                    setState(() {
                      _species = s;
                      _rmu = r;
                    });
                  },
                ),
                loading: () => const Padding(
                  padding: EdgeInsets.all(AppSpacing.md),
                  child: LinearProgressIndicator(),
                ),
                error: (e, _) => Text(
                  'Chargement des espèces impossible : $e',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              TemperatureInput(
                value: _temperature,
                onChanged: (v) => setState(() => _temperature = v),
                enabled: !predictState.isLoading,
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton(
                label: 'Prédire',
                isLoading: predictState.isLoading,
                onPressed: predictState.isLoading
                    ? null
                    : () => ref
                        .read(sexRatioControllerProvider.notifier)
                        .predict(
                          temperatureCelsius: _temperature,
                          species: _species,
                          rmu: _rmu,
                        ),
              ),
              const SizedBox(height: AppSpacing.xl),
              _ResultPanel(state: predictState),
              if (_species != null && _rmu != null) ...[
                const SizedBox(height: AppSpacing.md),
                _PivotChartCard(
                  species: _species!,
                  rmu: _rmu!,
                  userTemperature: _temperature,
                  predictedMaleFreq: predictState.value?.maleFrequency,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SpeciesPicker extends StatelessWidget {
  const _SpeciesPicker({
    required this.species,
    required this.selectedSpecies,
    required this.selectedRmu,
    required this.onChanged,
  });

  final List<SpeciesWithRmus> species;
  final String? selectedSpecies;
  final String? selectedRmu;
  final void Function(String? species, String? rmu) onChanged;

  @override
  Widget build(BuildContext context) {
    final selectedEntry = selectedSpecies == null
        ? null
        : species.firstWhere(
            (s) => s.species == selectedSpecies,
            orElse: () => species.first,
          );
    final currentRmus = selectedEntry?.rmus ?? const <RmuInfo>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<String>(
          initialValue: selectedSpecies,
          decoration: const InputDecoration(
            labelText: 'Espèce',
            border: OutlineInputBorder(),
          ),
          isExpanded: true,
          items: [
            for (final s in species)
              DropdownMenuItem(value: s.species, child: Text(s.species)),
          ],
          onChanged: (s) {
            if (s == null) {
              onChanged(null, null);
              return;
            }
            final entry = species.firstWhere((e) => e.species == s);
            final first = entry.rmus.isNotEmpty ? entry.rmus.first.rmu : null;
            onChanged(s, first);
          },
        ),
        const SizedBox(height: AppSpacing.sm),
        DropdownButtonFormField<String>(
          initialValue: selectedRmu,
          decoration: const InputDecoration(
            labelText: 'RMU 2023',
            border: OutlineInputBorder(),
          ),
          isExpanded: true,
          items: [
            for (final r in currentRmus)
              DropdownMenuItem(
                value: r.rmu,
                child: Text(
                  '${r.rmu}  (${r.sampleSexed} sexés)',
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          onChanged: currentRmus.isEmpty
              ? null
              : (r) => onChanged(selectedSpecies, r),
        ),
      ],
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
              'Choisis une espèce + RMU, ajuste la température, puis Prédire.',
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

class _PivotChartCard extends ConsumerWidget {
  const _PivotChartCard({
    required this.species,
    required this.rmu,
    required this.userTemperature,
    required this.predictedMaleFreq,
  });

  final String species;
  final String rmu;
  final double userTemperature;
  final double? predictedMaleFreq;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pivotAsync = ref.watch(
      sexRatioPivotProvider(species: species, rmu: rmu),
    );
    return pivotAsync.when(
      loading: () => const Card(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.md),
          child: Center(child: LinearProgressIndicator()),
        ),
      ),
      error: (e, _) => Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Text(
            'Pivot indisponible : $e',
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ),
      ),
      data: (pivot) => _ChartContent(
        pivot: pivot,
        userTemperature: userTemperature,
        predictedMaleFreq: predictedMaleFreq,
      ),
    );
  }
}

class _ChartContent extends StatelessWidget {
  const _ChartContent({
    required this.pivot,
    required this.userTemperature,
    required this.predictedMaleFreq,
  });

  final SexRatioPivot pivot;
  final double userTemperature;
  final double? predictedMaleFreq;

  double _logistic(double t) =>
      1 / (1 + math.exp((1 / pivot.slopeS) * (pivot.pivotCelsius - t)));

  @override
  Widget build(BuildContext context) {
    final span = math.max(3.0, pivot.trtCelsius * 1.5);
    final minX = pivot.pivotCelsius - span;
    final maxX = pivot.pivotCelsius + span;

    final curve = <FlSpot>[];
    const steps = 80;
    for (var i = 0; i <= steps; i++) {
      final t = minX + (maxX - minX) * i / steps;
      curve.add(FlSpot(t, _logistic(t) * 100));
    }

    final userSpots = [
      FlSpot(
        userTemperature,
        predictedMaleFreq != null
            ? predictedMaleFreq! * 100
            : _logistic(userTemperature) * 100,
      ),
    ];

    final trtBandSpots = <FlSpot>[
      FlSpot(pivot.trtLowCelsius, 0),
      FlSpot(pivot.trtLowCelsius, 100),
    ];
    final trtBandSpotsHigh = <FlSpot>[
      FlSpot(pivot.trtHighCelsius, 0),
      FlSpot(pivot.trtHighCelsius, 100),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Courbe de sexualisation',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Pivot ${pivot.pivotCelsius.toStringAsFixed(2)} °C '
              '(IC95 ${pivot.pivotLowCelsius.toStringAsFixed(2)} à '
              '${pivot.pivotHighCelsius.toStringAsFixed(2)})',
              style: const TextStyle(fontSize: 12),
            ),
            Text(
              'TRT 5 % : ${pivot.trtLowCelsius.toStringAsFixed(2)} → '
              '${pivot.trtHighCelsius.toStringAsFixed(2)} °C '
              '(${pivot.trtCelsius.toStringAsFixed(2)} °C de large)',
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              height: 240,
              child: LineChart(
                LineChartData(
                  minX: minX,
                  maxX: maxX,
                  minY: 0,
                  maxY: 100,
                  gridData:
                      const FlGridData(show: true, drawVerticalLine: false),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 36,
                        getTitlesWidget: (v, meta) => Text(
                          '${v.toStringAsFixed(0)} %',
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 24,
                        getTitlesWidget: (v, meta) => Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            '${v.toStringAsFixed(1)}°C',
                            style: const TextStyle(fontSize: 10),
                          ),
                        ),
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  extraLinesData: ExtraLinesData(
                    verticalLines: [
                      VerticalLine(
                        x: pivot.pivotCelsius,
                        color: AppColors.primary.withValues(alpha: 0.7),
                        strokeWidth: 1,
                        dashArray: const [4, 4],
                      ),
                      VerticalLine(
                        x: pivot.trtLowCelsius,
                        color: Colors.grey.withValues(alpha: 0.6),
                        strokeWidth: 1,
                        dashArray: const [2, 4],
                      ),
                      VerticalLine(
                        x: pivot.trtHighCelsius,
                        color: Colors.grey.withValues(alpha: 0.6),
                        strokeWidth: 1,
                        dashArray: const [2, 4],
                      ),
                    ],
                    horizontalLines: [
                      HorizontalLine(
                        y: 50,
                        color: AppColors.primary.withValues(alpha: 0.4),
                        strokeWidth: 1,
                        dashArray: const [2, 4],
                      ),
                    ],
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: curve,
                      isCurved: false,
                      color: AppColors.male,
                      barWidth: 2,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        color: AppColors.maleSurface.withValues(alpha: 0.4),
                      ),
                    ),
                    LineChartBarData(
                      spots: trtBandSpots,
                      color: Colors.transparent,
                      dotData: const FlDotData(show: false),
                    ),
                    LineChartBarData(
                      spots: trtBandSpotsHigh,
                      color: Colors.transparent,
                      dotData: const FlDotData(show: false),
                    ),
                    LineChartBarData(
                      spots: userSpots,
                      color: AppColors.error,
                      barWidth: 0,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, _, __, ___) => FlDotCirclePainter(
                          radius: 6,
                          color: AppColors.error,
                          strokeWidth: 2,
                          strokeColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
