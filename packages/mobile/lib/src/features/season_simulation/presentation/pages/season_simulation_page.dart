import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../domain/entities/season_point.dart';
import '../../domain/entities/season_simulation.dart';
import '../../domain/repositories/season_repository.dart';
import '../providers/season_providers.dart';

class SeasonSimulationPage extends ConsumerStatefulWidget {
  const SeasonSimulationPage({super.key});

  @override
  ConsumerState<SeasonSimulationPage> createState() =>
      _SeasonSimulationPageState();
}

class _SeasonSimulationPageState extends ConsumerState<SeasonSimulationPage> {
  Future<void> _runSample() async {
    // Saison de 180 jours, sinusoïde 22 → 32°C, échantillonnage horaire.
    final readings = <SeasonReadingInput>[];
    for (var i = 0; i < 4320; i++) {
      final day = i / 24.0;
      final temp = 22.0 + 10.0 * math.sin(day / 180.0 * math.pi);
      readings.add(SeasonReadingInput(
        minutesFromStart: i * 60,
        temperatureCelsius: double.parse(temp.toStringAsFixed(2)),
      ));
    }
    await ref
        .read(seasonControllerProvider.notifier)
        .simulate(readings: readings, skipHours: 48);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(seasonControllerProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Simulation saisonnière')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Simule une incubation pour chaque date de ponte possible '
                "le long d'une saison, puis trace la fréquence de mâles "
                'et la durée d\'incubation prédites.',
                style: TextStyle(fontSize: 13),
              ),
              const SizedBox(height: AppSpacing.md),
              PrimaryButton(
                label: 'Simuler une saison méditerranéenne (180 j)',
                isLoading: state.isLoading,
                onPressed: state.isLoading ? null : _runSample,
              ),
              const SizedBox(height: AppSpacing.lg),
              Expanded(child: _ResultPanel(state: state)),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultPanel extends StatelessWidget {
  const _ResultPanel({required this.state});

  final AsyncValue<SeasonSimulation?> state;

  @override
  Widget build(BuildContext context) {
    return state.when(
      data: (sim) {
        if (sim == null) {
          return const Center(
            child: Text(
              'Appuie sur le bouton pour simuler.',
              textAlign: TextAlign.center,
            ),
          );
        }
        return _SeasonCharts(simulation: sim);
      },
      loading: () => const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: AppSpacing.md),
            Text('R simule une incubation par date de ponte...'),
          ],
        ),
      ),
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

class _SeasonCharts extends StatelessWidget {
  const _SeasonCharts({required this.simulation});

  final SeasonSimulation simulation;

  @override
  Widget build(BuildContext context) {
    final validPoints = simulation.points
        .where((p) => p.maleFrequency != null)
        .toList();
    final totalPoints = simulation.points.length;
    final maxDay = simulation.points.isEmpty
        ? 0.0
        : simulation.points.last.layingDayFromStart;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${simulation.species} - ${simulation.rmu}',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${validPoints.length} dates de ponte calculables '
                    'sur $totalPoints (saison de ${maxDay.toStringAsFixed(0)} j).',
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          _ChartCard(
            title: 'Fréquence de mâles (%)',
            points: validPoints,
            valueOf: (p) => p.maleFrequency! * 100,
            minY: 0,
            maxY: 100,
            color: AppColors.male,
            fillColor: AppColors.maleSurface,
            unit: '%',
            referenceLine: 50,
          ),
          const SizedBox(height: AppSpacing.md),
          _ChartCard(
            title: 'Durée d\'incubation (jours)',
            points: validPoints,
            valueOf: (p) => (p.incubationLengthMinutes ?? 0) / 1440,
            minY: _niceMin(
              validPoints.map(
                (p) => (p.incubationLengthMinutes ?? 0) / 1440,
              ),
            ),
            maxY: _niceMax(
              validPoints.map(
                (p) => (p.incubationLengthMinutes ?? 0) / 1440,
              ),
            ),
            color: AppColors.primary,
            fillColor: AppColors.primary.withValues(alpha: 0.12),
            unit: ' j',
          ),
          const SizedBox(height: AppSpacing.md),
          _ChartCard(
            title: 'Température moyenne TSP (°C)',
            points: validPoints,
            valueOf: (p) => p.tspTemperatureCelsius!,
            minY: _niceMin(
              validPoints.map((p) => p.tspTemperatureCelsius!),
            ),
            maxY: _niceMax(
              validPoints.map((p) => p.tspTemperatureCelsius!),
            ),
            color: AppColors.secondary,
            fillColor: AppColors.secondary.withValues(alpha: 0.12),
            unit: '°C',
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }

  double _niceMin(Iterable<double> values) {
    if (values.isEmpty) return 0;
    final m = values.reduce(math.min);
    return (m - 1).floorToDouble();
  }

  double _niceMax(Iterable<double> values) {
    if (values.isEmpty) return 10;
    final m = values.reduce(math.max);
    return (m + 1).ceilToDouble();
  }
}

class _ChartCard extends StatelessWidget {
  const _ChartCard({
    required this.title,
    required this.points,
    required this.valueOf,
    required this.minY,
    required this.maxY,
    required this.color,
    required this.fillColor,
    required this.unit,
    this.referenceLine,
  });

  final String title;
  final List<SeasonPoint> points;
  final double Function(SeasonPoint) valueOf;
  final double minY;
  final double maxY;
  final Color color;
  final Color fillColor;
  final String unit;
  final double? referenceLine;

  @override
  Widget build(BuildContext context) {
    final spots = [
      for (final p in points) FlSpot(p.layingDayFromStart, valueOf(p)),
    ];
    final maxX = spots.isEmpty ? 1.0 : spots.last.x;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  minX: 0,
                  maxX: maxX,
                  minY: minY,
                  maxY: maxY,
                  gridData: const FlGridData(show: true, drawVerticalLine: false),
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
                        reservedSize: 40,
                        getTitlesWidget: (v, meta) => Text(
                          '${v.toStringAsFixed(0)}$unit',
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
                            'j${v.toStringAsFixed(0)}',
                            style: const TextStyle(fontSize: 10),
                          ),
                        ),
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  extraLinesData: referenceLine == null
                      ? const ExtraLinesData()
                      : ExtraLinesData(
                          horizontalLines: [
                            HorizontalLine(
                              y: referenceLine!,
                              color: Colors.grey.withValues(alpha: 0.5),
                              strokeWidth: 1,
                              dashArray: const [4, 4],
                            ),
                          ],
                        ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      color: color,
                      barWidth: 2,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(show: true, color: fillColor),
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
