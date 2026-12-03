import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../shared/widgets/app_app_bar.dart';
import '../../domain/entities/calibration.dart';
import '../providers/datalogger_providers.dart';

class CalibrationPage extends ConsumerStatefulWidget {
  const CalibrationPage({super.key});

  @override
  ConsumerState<CalibrationPage> createState() => _CalibrationPageState();
}

class _CalibrationPageState extends ConsumerState<CalibrationPage> {
  final _pairsCtrl = TextEditingController();
  final _seriesCtrl = TextEditingController();

  @override
  void dispose() {
    _pairsCtrl.dispose();
    _seriesCtrl.dispose();
    super.dispose();
  }

  void _loadSample() {
    _pairsCtrl.text = '20.0,20.4\n'
        '24.0,24.1\n'
        '28.0,27.6\n'
        '32.0,31.1';
    _seriesCtrl.text = '0,28.0\n'
        '60,29.5\n'
        '120,30.5\n'
        '180,31.0';
    setState(() {});
  }

  List<List<String>>? _parseCsv(String raw, int expected) {
    final lines = raw
        .split(RegExp(r'[\r\n]+'))
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty && !l.startsWith('#'))
        .toList();
    if (lines.isEmpty) return null;
    final result = <List<String>>[];
    for (final line in lines) {
      final parts =
          line.split(RegExp(r'[,;\s\t]+')).where((p) => p.isNotEmpty).toList();
      if (parts.length < expected) return null;
      result.add(parts);
    }
    return result;
  }

  Future<void> _onSubmit() async {
    final rawPairs = _parseCsv(_pairsCtrl.text, 2);
    final rawSeries = _parseCsv(_seriesCtrl.text, 2);
    if (rawPairs == null || rawPairs.length < 3) {
      _snack('Donne au moins 3 pairs "vrai,lu".');
      return;
    }
    if (rawSeries == null || rawSeries.isEmpty) {
      _snack('Donne au moins une ligne dans la série.');
      return;
    }

    final pairs = <CalibrationPair>[];
    for (final p in rawPairs) {
      final c = double.tryParse(p[0].replaceAll(',', '.'));
      final r = double.tryParse(p[1].replaceAll(',', '.'));
      if (c == null || r == null) {
        _snack('Pair invalide : ${p.join(",")}');
        return;
      }
      pairs.add(CalibrationPair(controlCelsius: c, readCelsius: r));
    }

    final series = <RawLoggerReading>[];
    for (final s in rawSeries) {
      final m = int.tryParse(s[0]);
      final r = double.tryParse(s[1].replaceAll(',', '.'));
      if (m == null || r == null) {
        _snack('Ligne invalide : ${s.join(",")}');
        return;
      }
      series.add(RawLoggerReading(minutesFromStart: m, readCelsius: r));
    }

    await ref
        .read(calibrationControllerProvider.notifier)
        .calibrate(pairs: pairs, series: series);
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(calibrationControllerProvider);
    return Scaffold(
      appBar: const AppAppBar(title: 'Étalonnage'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Points étalons',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const Text(
                'Une paire par ligne, format : vrai,lu (°C)',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _pairsCtrl,
                maxLines: 5,
                minLines: 4,
                style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: '20.0,20.4\n24.0,24.1\n...',
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Série à corriger',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const Text(
                'Une ligne par mesure, format : minute,temperature_lue',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _seriesCtrl,
                maxLines: 6,
                minLines: 4,
                style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: '0,28.0\n60,29.5\n...',
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              OutlinedButton.icon(
                onPressed: _loadSample,
                icon: const Icon(Icons.auto_fix_high),
                label: const Text('Charger un exemple'),
              ),
              const SizedBox(height: AppSpacing.md),
              PrimaryButton(
                label: 'Étalonner',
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

  final AsyncValue<DataloggerCalibration?> state;

  @override
  Widget build(BuildContext context) {
    return state.when(
      data: (data) {
        if (data == null) return const SizedBox.shrink();
        final csv = data.corrected
            .map((c) => '${c.minutesFromStart},'
                '${c.temperatureCelsius.toStringAsFixed(3)}')
            .join('\n');
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Série corrigée (${data.seriesCount} points, '
                  '${data.pairCount} étalons)',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: AppSpacing.md),
                for (final c in data.corrected) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('t = ${c.minutesFromStart} min'),
                      Text(
                        '${c.temperatureCelsius.toStringAsFixed(2)} °C'
                        '${c.seCelsius != null ? '  ± ${c.seCelsius!.toStringAsFixed(3)}' : ''}',
                        style: const TextStyle(fontFamily: 'monospace'),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                ],
                const Divider(),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Format "minute,temperature" réutilisable dans '
                        'Analyser un nid.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Copier',
                      icon: const Icon(Icons.content_copy),
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: csv));
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Série copiée dans le presse-papier'),
                          ),
                        );
                      },
                    ),
                  ],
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
