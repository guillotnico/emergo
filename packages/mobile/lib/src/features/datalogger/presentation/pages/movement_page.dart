import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../shared/widgets/app_app_bar.dart';
import '../../domain/entities/movement.dart';
import '../providers/datalogger_providers.dart';

class MovementPage extends ConsumerStatefulWidget {
  const MovementPage({super.key});

  @override
  ConsumerState<MovementPage> createState() => _MovementPageState();
}

class _MovementPageState extends ConsumerState<MovementPage> {
  Future<void> _runSample() async {
    // 400 points à 1Hz, un burst d'activité entre t=200 et t=220
    final rand = math.Random(1);
    double g() {
      final u1 = 1.0 - rand.nextDouble();
      final u2 = 1.0 - rand.nextDouble();
      return math.sqrt(-2.0 * math.log(u1)) * math.cos(2 * math.pi * u2);
    }

    final readings = <AccelerometerReading>[];
    for (var i = 0; i < 400; i++) {
      final isBurst = i >= 200 && i < 220;
      final burst = isBurst ? g() * 0.5 : 0.0;
      readings.add(AccelerometerReading(
        secondsFromStart: i.toDouble(),
        x: 0.02 + g() * 0.02 + burst,
        y: -0.01 + g() * 0.02 + burst,
        z: 0.98 + g() * 0.02,
      ));
    }
    await ref.read(movementControllerProvider.notifier).analyze(
          readings: readings,
          daysQuiet: 0.001,
          skipDays: 0.0005,
          k: 3,
          windowSize: 10,
        );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(movementControllerProvider);
    return Scaffold(
      appBar: const AppAppBar(title: 'Détection de mouvement'),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Analyse une série accéléromètre (x, y, z au cours du temps) '
                'et marque les périodes d\'activité significative, par exemple '
                'une éclosion dans un nid instrumenté.',
                style: TextStyle(fontSize: 13),
              ),
              const SizedBox(height: AppSpacing.md),
              PrimaryButton(
                label: 'Analyser un exemple (400 pts, burst à t=200-220)',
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

  final AsyncValue<MovementAnalysis?> state;

  @override
  Widget build(BuildContext context) {
    return state.when(
      data: (data) => data == null
          ? const Center(child: Text('Lance l\'analyse de l\'exemple.'))
          : _MovementChart(analysis: data),
      loading: () => const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: AppSpacing.md),
            Text('R analyse la série...'),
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

class _MovementChart extends StatelessWidget {
  const _MovementChart({required this.analysis});

  final MovementAnalysis analysis;

  @override
  Widget build(BuildContext context) {
    final points = analysis.points
        .where((p) => p.movementStandardized != null)
        .toList();
    final peaks = analysis.points.where((p) => p.isPeak).toList();

    if (points.isEmpty) {
      return const Center(
        child: Text('Pas de valeur de mouvement exploitable.'),
      );
    }

    final spots = [
      for (final p in points)
        FlSpot(p.secondsFromStart, p.movementStandardized!),
    ];
    final peakSpots = [
      for (final p in peaks)
        if (p.movementStandardized != null)
          FlSpot(p.secondsFromStart, p.movementStandardized!),
    ];
    final maxX = spots.last.x;
    final allYs = points.map((p) => p.movementStandardized!);
    final yMax = (allYs.reduce(math.max) + 0.1).ceilToDouble();
    final yMin = math.min(0.0, allYs.reduce(math.min)).floorToDouble();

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
                    '${analysis.pointCount} points analysés',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${peaks.length} pics d\'activité détectés '
                    '(fenêtre glissante ${analysis.windowSize} pts).',
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: SizedBox(
                height: 240,
                child: LineChart(
                  LineChartData(
                    minX: 0,
                    maxX: maxX,
                    minY: yMin,
                    maxY: yMax,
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
                          reservedSize: 32,
                          getTitlesWidget: (v, meta) => Text(
                            v.toStringAsFixed(1),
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
                              '${v.toStringAsFixed(0)}s',
                              style: const TextStyle(fontSize: 10),
                            ),
                          ),
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: spots,
                        isCurved: false,
                        color: AppColors.primary,
                        barWidth: 1,
                        dotData: const FlDotData(show: false),
                      ),
                      LineChartBarData(
                        spots: peakSpots,
                        color: AppColors.error,
                        barWidth: 0,
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, _, __, ___) =>
                              FlDotCirclePainter(
                            radius: 4,
                            color: AppColors.error,
                            strokeWidth: 0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
