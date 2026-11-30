import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';
import 'package:vibration/vibration_presets.dart';

import '../core/l10n.dart';
import '../core/widgets.dart';

class VibrationTestScreen extends StatefulWidget {
  const VibrationTestScreen({super.key});

  @override
  State<VibrationTestScreen> createState() => _VibrationTestScreenState();
}

class _VibrationTestScreenState extends State<VibrationTestScreen> {
  bool? _hasVibrator;
  bool _hasAmplitude = false;
  double _amplitude = 255;

  @override
  void initState() {
    super.initState();
    _check();
  }

  @override
  void dispose() {
    Vibration.cancel();
    super.dispose();
  }

  Future<void> _check() async {
    final has = await Vibration.hasVibrator();
    final amp = has && await Vibration.hasAmplitudeControl();
    if (mounted) {
      setState(() {
        _hasVibrator = has;
        _hasAmplitude = amp;
      });
    }
  }

  int get _amp => _hasAmplitude ? _amplitude.round() : -1;

  @override
  Widget build(BuildContext context) {
    final has = _hasVibrator;
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.toolVibrationTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (has == null)
            const Center(child: CircularProgressIndicator())
          else if (!has)
            InfoBox(icon: Icons.error_outline, text: l.vibNoVibrator)
          else ...[
            SectionCard(
              title: l.vibBasicTests,
              icon: Icons.vibration_rounded,
              child: Column(children: [
                const SizedBox(height: 4),
                _btn(l.vibShort, () => Vibration.vibrate(duration: 150, amplitude: _amp)),
                _btn(l.vibLong,
                    () => Vibration.vibrate(duration: 2000, amplitude: _amp)),
                _btn(
                    l.vibHeartbeat,
                    () => Vibration.vibrate(
                        pattern: [0, 120, 100, 120, 600, 120, 100, 120], amplitude: _amp)),
                _btn(l.vibSos, () {
                  const s = 120, l = 400, g = 120;
                  Vibration.vibrate(
                    pattern: [0, s, g, s, g, s, g * 3, l, g, l, g, l, g * 3, s, g, s, g, s],
                    amplitude: _amp,
                  );
                }),
                _btn(l.vibSuccess,
                    () => Vibration.vibrate(preset: VibrationPreset.quickSuccessAlert)),
              ]),
            ),
            const SizedBox(height: 12),
            if (_hasAmplitude)
              SectionCard(
                title: l.vibStrength,
                icon: Icons.tune,
                child: Column(children: [
                  Slider(
                    value: _amplitude,
                    min: 1,
                    max: 255,
                    label: '${(_amplitude / 255 * 100).round()}%',
                    divisions: 20,
                    onChanged: (v) => setState(() => _amplitude = v),
                    onChangeEnd: (_) => Vibration.vibrate(duration: 300, amplitude: _amp),
                  ),
                  Text(l.vibStrengthHint,
                      style: Theme.of(context).textTheme.bodySmall),
                ]),
              ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
                onPressed: Vibration.cancel,
                icon: const Icon(Icons.stop_rounded),
                label: Text(l.stop)),
            const SizedBox(height: 20),
            InfoBox(text: l.vibInfo),
          ],
        ],
      ),
    );
  }

  Widget _btn(String text, VoidCallback onTap) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: FilledButton.tonal(onPressed: onTap, child: Text(text)),
      );
}
