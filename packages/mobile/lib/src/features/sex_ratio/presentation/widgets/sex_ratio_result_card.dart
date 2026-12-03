import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

import '../../domain/entities/sex_ratio_prediction.dart';

class SexRatioResultCard extends StatelessWidget {
  const SexRatioResultCard({required this.prediction, super.key});

  final SexRatioPrediction prediction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final malePct = prediction.maleFrequency.clamp(0.0, 1.0);
    final femalePct = 1 - malePct;
    final maleLow = prediction.maleFrequencyLow;
    final maleHigh = prediction.maleFrequencyHigh;
    final femaleLow = (1 - maleHigh).clamp(0.0, 1.0);
    final femaleHigh = (1 - maleLow).clamp(0.0, 1.0);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  Icons.thermostat,
                  size: 20,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  'À ${prediction.temperatureCelsius.toStringAsFixed(1)} °C',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            _RatioBar(malePct: malePct, femalePct: femalePct),
            const SizedBox(height: AppSpacing.lg),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _SexTile(
                    icon: Icons.male,
                    color: AppColors.male,
                    surface: AppColors.maleSurface,
                    onSurface: AppColors.maleOnSurface,
                    label: 'Mâles',
                    pct: malePct,
                    low: maleLow,
                    high: maleHigh,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _SexTile(
                    icon: Icons.female,
                    color: AppColors.female,
                    surface: AppColors.femaleSurface,
                    onSurface: AppColors.femaleOnSurface,
                    label: 'Femelles',
                    pct: femalePct,
                    low: femaleLow,
                    high: femaleHigh,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RatioBar extends StatelessWidget {
  const _RatioBar({required this.malePct, required this.femalePct});

  final double malePct;
  final double femalePct;

  @override
  Widget build(BuildContext context) {
    final maleFlex = (malePct * 1000).round().clamp(0, 1000);
    final femaleFlex = (femalePct * 1000).round().clamp(0, 1000);
    return Semantics(
      label:
          'Répartition : ${(malePct * 100).toStringAsFixed(0)} pourcent de '
          'mâles, ${(femalePct * 100).toStringAsFixed(0)} pourcent de femelles',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(999),
        child: SizedBox(
          height: 14,
          child: Row(
            children: [
              if (maleFlex > 0)
                Expanded(
                  flex: maleFlex,
                  child: Container(color: AppColors.male),
                ),
              if (femaleFlex > 0)
                Expanded(
                  flex: femaleFlex,
                  child: Container(color: AppColors.female),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SexTile extends StatelessWidget {
  const _SexTile({
    required this.icon,
    required this.color,
    required this.surface,
    required this.onSurface,
    required this.label,
    required this.pct,
    required this.low,
    required this.high,
  });

  final IconData icon;
  final Color color;
  final Color surface;
  final Color onSurface;
  final String label;
  final double pct;
  final double low;
  final double high;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pctText = (pct * 100).toStringAsFixed(1);
    final lowText = (low * 100).toStringAsFixed(1);
    final highText = (high * 100).toStringAsFixed(1);
    final softOnSurface = Color.alphaBlend(
      onSurface.withValues(alpha: 0.75),
      surface,
    );

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 18, color: Colors.white),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                label,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          RichText(
            text: TextSpan(
              style: theme.textTheme.displayLarge?.copyWith(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                color: onSurface,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
              children: [
                TextSpan(text: pctText),
                TextSpan(
                  text: ' %',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'IC 95 % : $lowText à $highText %',
            style: theme.textTheme.bodySmall?.copyWith(
              color: softOnSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
