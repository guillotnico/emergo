import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../../../shared/widgets/app_app_bar.dart';
import '../../domain/entities/nest_analysis.dart';
import '../../domain/entities/nest_reading.dart';
import '../providers/nest_analysis_providers.dart';

class NestAnalysisPage extends ConsumerStatefulWidget {
  const NestAnalysisPage({super.key});

  @override
  ConsumerState<NestAnalysisPage> createState() => _NestAnalysisPageState();
}

class _NestAnalysisPageState extends ConsumerState<NestAnalysisPage> {
  final _nestIdCtrl = TextEditingController(text: 'nid-1');
  final _csvCtrl = TextEditingController();

  @override
  void dispose() {
    _nestIdCtrl.dispose();
    _csvCtrl.dispose();
    super.dispose();
  }

  void _loadSample() {
    final buf = StringBuffer();
    for (var i = 0; i < 60; i++) {
      buf.writeln('${i * 1440},30.0');
    }
    _csvCtrl.text = buf.toString().trim();
    setState(() {});
  }

  List<NestReading>? _parseCsv(String raw) {
    final lines = raw
        .split(RegExp(r'[\r\n]+'))
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty && !l.startsWith('#'))
        .toList();
    if (lines.isEmpty) return null;
    final result = <NestReading>[];
    for (final line in lines) {
      final parts = line.split(RegExp(r'[,;\s\t]+'));
      if (parts.length < 2) return null;
      final minutes = int.tryParse(parts[0]);
      final temp = double.tryParse(parts[1].replaceAll(',', '.'));
      if (minutes == null || temp == null) return null;
      result.add(NestReading(
        minutesSinceLaying: minutes,
        temperatureCelsius: temp,
      ));
    }
    return result;
  }

  Future<void> _onSubmit() async {
    final readings = _parseCsv(_csvCtrl.text);
    if (readings == null || readings.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Il faut au moins 10 lignes au format "minute,temp".'),
        ),
      );
      return;
    }
    await ref.read(nestAnalysisControllerProvider.notifier).analyze(
          nestId: _nestIdCtrl.text.trim().isEmpty
              ? 'nid-1'
              : _nestIdCtrl.text.trim(),
          readings: readings,
        );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(nestAnalysisControllerProvider);
    return Scaffold(
      appBar: const AppAppBar(title: 'Analyse d\'un nid'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _nestIdCtrl,
                decoration: const InputDecoration(
                  labelText: 'Identifiant du nid',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Données du logger',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: AppSpacing.xs),
              const Text(
                'Une ligne par mesure, format : minute_depuis_ponte,temperature_celsius',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _csvCtrl,
                maxLines: 8,
                minLines: 6,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                ),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: '0,29.5\n60,29.6\n...',
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              OutlinedButton.icon(
                onPressed: _loadSample,
                icon: const Icon(Icons.auto_fix_high),
                label: const Text('Charger un exemple (60 j à 30°C)'),
              ),
              const SizedBox(height: AppSpacing.md),
              PrimaryButton(
                label: 'Analyser',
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

  final AsyncValue<NestAnalysis?> state;

  @override
  Widget build(BuildContext context) {
    return state.when(
      data: (data) => data == null
          ? const SizedBox.shrink()
          : _NestAnalysisCard(analysis: data),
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

class _NestAnalysisCard extends StatelessWidget {
  const _NestAnalysisCard({required this.analysis});

  final NestAnalysis analysis;

  String _days(double minutes) {
    final d = minutes / 1440;
    return '${d.toStringAsFixed(1)} j';
  }

  @override
  Widget build(BuildContext context) {
    final sr = analysis.maleFrequency;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${analysis.nestId} • ${analysis.readingCount} mesures',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: AppSpacing.md),
            _row(context, 'Durée d\'incubation',
                _days(analysis.incubationLengthMinutes)),
            _row(context, 'TSP',
                '${_days(analysis.tspBeginMinutes)} → ${_days(analysis.tspEndMinutes)} (${_days(analysis.tspLengthMinutes)})'),
            _row(
              context,
              'Température moyenne TSP',
              '${analysis.tspMeanTemperatureCelsius.toStringAsFixed(2)} °C',
            ),
            _row(
              context,
              'Température max',
              '${analysis.maxTemperatureCelsius.toStringAsFixed(2)} °C',
            ),
            const Divider(),
            if (sr != null)
              _row(
                context,
                'Sex-ratio (${analysis.species}, ${analysis.rmu})',
                '${(sr * 100).toStringAsFixed(1)} % de mâles',
                highlight: true,
              )
            else
              const Text('Sex-ratio indisponible pour cette population.'),
          ],
        ),
      ),
    );
  }

  Widget _row(BuildContext context, String label, String value,
      {bool highlight = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 3, child: Text(label)),
          Expanded(
            flex: 4,
            child: Text(
              value,
              style: TextStyle(
                fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
                fontSize: highlight ? 18 : 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
