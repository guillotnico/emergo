import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ui_kit/ui_kit.dart';

class TemperatureInput extends StatelessWidget {
  const TemperatureInput({
    required this.value,
    required this.onChanged,
    this.min = 20,
    this.max = 40,
    this.step = 0.01,
    this.presets = const [26, 28, 29, 30, 31],
    this.label = 'Température constante',
    this.enabled = true,
    super.key,
  });

  final double value;
  final ValueChanged<double> onChanged;
  final double min;
  final double max;
  final double step;
  final List<double> presets;
  final String label;
  final bool enabled;

  int get _decimals {
    if (step >= 1) return 0;
    return math.max(0, (-math.log(step) / math.ln10).ceil());
  }

  double _clamp(double v) => v.clamp(min, max).toDouble();

  double _round(double v) {
    final factor = 1 / step;
    return (v * factor).roundToDouble() / factor;
  }

  void _setValue(double v) {
    final next = _round(_clamp(v));
    if ((next - value).abs() > step / 2) {
      HapticFeedback.selectionClick();
      onChanged(next);
    }
  }

  Future<void> _openManualEntry(BuildContext context) async {
    final result = await showModalBottomSheet<double>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => _ManualEntrySheet(
        initialValue: value,
        min: min,
        max: max,
        decimals: _decimals,
      ),
    );
    if (result != null) _setValue(result);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final canDecrement = enabled && value > min;
    final canIncrement = enabled && value < max;
    final decimals = _decimals;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              IconButton(
                tooltip: 'Saisir au clavier',
                onPressed: enabled ? () => _openManualEntry(context) : null,
                icon: const Icon(Icons.keyboard_outlined),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _StepButton(
                icon: Icons.remove,
                onPressed: canDecrement ? () => _setValue(value - step) : null,
                onLongPressTick:
                    canDecrement ? () => _setValue(value - step) : null,
                semanticLabel:
                    'Diminuer de ${step.toStringAsFixed(decimals)} degré',
              ),
              Expanded(
                child: Semantics(
                  label: 'Température',
                  value:
                      '${value.toStringAsFixed(decimals)} degrés Celsius',
                  button: true,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: enabled ? () => _openManualEntry(context) : null,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.sm,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            value.toStringAsFixed(decimals),
                            style: theme.textTheme.displayLarge?.copyWith(
                              fontSize: 48,
                              fontWeight: FontWeight.w700,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                              color: colors.onSurface,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            '°C',
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              _StepButton(
                icon: Icons.add,
                onPressed: canIncrement ? () => _setValue(value + step) : null,
                onLongPressTick:
                    canIncrement ? () => _setValue(value + step) : null,
                semanticLabel:
                    'Augmenter de ${step.toStringAsFixed(decimals)} degré',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 6,
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
            ),
            child: Slider(
              value: value.clamp(min, max).toDouble(),
              min: min,
              max: max,
              label: '${value.toStringAsFixed(decimals)} °C',
              onChanged: enabled ? _setValue : null,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${min.toStringAsFixed(0)} °C',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                Text(
                  '${max.toStringAsFixed(0)} °C',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            alignment: WrapAlignment.center,
            children: [
              for (final preset in presets)
                ChoiceChip(
                  label: Text('${preset.toStringAsFixed(0)} °C'),
                  selected: (value - preset).abs() < 0.05,
                  onSelected:
                      enabled ? (_) => _setValue(preset.toDouble()) : null,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.onPressed,
    required this.onLongPressTick,
    required this.semanticLabel,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPressTick;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final enabled = onPressed != null;
    return _LongPressRepeater(
      onTick: onLongPressTick,
      child: Material(
        color: enabled
            ? colors.primaryContainer
            : colors.surfaceContainerHighest,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: SizedBox.square(
            dimension: 56,
            child: Icon(
              icon,
              size: 28,
              color: enabled
                  ? colors.onPrimaryContainer
                  : colors.onSurfaceVariant.withValues(alpha: 0.5),
              semanticLabel: semanticLabel,
            ),
          ),
        ),
      ),
    );
  }
}

class _LongPressRepeater extends StatefulWidget {
  const _LongPressRepeater({required this.onTick, required this.child});

  final VoidCallback? onTick;
  final Widget child;

  @override
  State<_LongPressRepeater> createState() => _LongPressRepeaterState();
}

class _LongPressRepeaterState extends State<_LongPressRepeater> {
  static const _initialDelay = Duration(milliseconds: 350);
  static const _tickInterval = Duration(milliseconds: 40);

  bool _holding = false;

  Future<void> _start() async {
    if (widget.onTick == null) return;
    _holding = true;
    await Future<void>.delayed(_initialDelay);
    while (_holding && mounted && widget.onTick != null) {
      widget.onTick!();
      await Future<void>.delayed(_tickInterval);
    }
  }

  void _stop() => _holding = false;

  @override
  void dispose() {
    _holding = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => _start(),
      onPointerUp: (_) => _stop(),
      onPointerCancel: (_) => _stop(),
      child: widget.child,
    );
  }
}

class _ManualEntrySheet extends StatefulWidget {
  const _ManualEntrySheet({
    required this.initialValue,
    required this.min,
    required this.max,
    required this.decimals,
  });

  final double initialValue;
  final double min;
  final double max;
  final int decimals;

  @override
  State<_ManualEntrySheet> createState() => _ManualEntrySheetState();
}

class _ManualEntrySheetState extends State<_ManualEntrySheet> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialValue.toStringAsFixed(widget.decimals),
  );
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _validateAndSubmit() {
    final raw = _controller.text.trim().replaceAll(',', '.');
    final parsed = double.tryParse(raw);
    if (parsed == null) {
      setState(() => _error = 'Entre un nombre valide, ex. 29,84');
      return;
    }
    if (parsed < widget.min || parsed > widget.max) {
      setState(
        () => _error =
            'Reste entre ${widget.min.toStringAsFixed(0)} et '
            '${widget.max.toStringAsFixed(0)} °C',
      );
      return;
    }
    Navigator.of(context).pop(parsed);
  }

  @override
  Widget build(BuildContext context) {
    final insets = MediaQuery.viewInsetsOf(context);
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.sm,
        bottom: AppSpacing.lg + insets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Saisir la température',
            style: theme.textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.lg),
          TextField(
            controller: _controller,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _validateAndSubmit(),
            style: theme.textTheme.displayLarge?.copyWith(fontSize: 40),
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              suffixText: '°C',
              helperText: 'Deux décimales acceptées (ex. 29,84)',
              errorText: _error,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Plage acceptée : ${widget.min.toStringAsFixed(0)} '
            'à ${widget.max.toStringAsFixed(0)} °C',
            style: theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(label: 'Valider', onPressed: _validateAndSubmit),
        ],
      ),
    );
  }
}
