import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../core/tone_generator.dart';
import '../core/l10n.dart';
import '../core/widgets.dart';

enum _Mode { standard, intense }

class SpeakerCleanerScreen extends StatefulWidget {
  const SpeakerCleanerScreen({super.key});

  @override
  State<SpeakerCleanerScreen> createState() => _SpeakerCleanerScreenState();
}

class _SpeakerCleanerScreenState extends State<SpeakerCleanerScreen>
    with SingleTickerProviderStateMixin {
  static const _duration = Duration(seconds: 30);

  final _player = AudioPlayer();
  late final AnimationController _wave =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 900));

  _Mode _mode = _Mode.standard;
  bool _running = false;
  Duration _elapsed = Duration.zero;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    _player.dispose();
    _wave.dispose();
    WakelockPlus.disable();
    super.dispose();
  }

  Future<void> _start() async {
    final File file = _mode == _Mode.standard
        ? await ToneGenerator.sine(frequency: 165)
        : await ToneGenerator.sweep(from: 100, to: 450, seconds: 6);
    await _player.setReleaseMode(ReleaseMode.loop);
    await _player.setVolume(1.0);
    await _player.play(DeviceFileSource(file.path));
    await WakelockPlus.enable();
    _wave.repeat();
    setState(() {
      _running = true;
      _elapsed = Duration.zero;
    });
    _timer = Timer.periodic(const Duration(milliseconds: 200), (t) {
      setState(() => _elapsed += const Duration(milliseconds: 200));
      if (_elapsed >= _duration) _stop(finished: true);
    });
  }

  Future<void> _stop({bool finished = false}) async {
    _timer?.cancel();
    _wave.stop();
    await _player.stop();
    await WakelockPlus.disable();
    if (!mounted) return;
    setState(() => _running = false);
    if (finished) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.speakerDone)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final progress = _elapsed.inMilliseconds / _duration.inMilliseconds;
    final remaining = (_duration - _elapsed).inSeconds.clamp(0, 30);
    final l = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l.toolSpeakerTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SizedBox(
            height: 260,
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedBuilder(
                  animation: _wave,
                  builder: (_, _) => CustomPaint(
                    size: const Size(260, 260),
                    painter: _WavePainter(_running ? _wave.value : 0, scheme.primary),
                  ),
                ),
                SizedBox(
                  width: 170,
                  height: 170,
                  child: CircularProgressIndicator(
                    value: _running ? progress : 0,
                    strokeWidth: 8,
                    backgroundColor: scheme.surfaceContainerHighest,
                  ),
                ),
                Column(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.volume_up_rounded, size: 44, color: scheme.primary),
                  const SizedBox(height: 4),
                  Text(_running ? l.secondsShort(remaining) : l.ready,
                      style: Theme.of(context).textTheme.titleLarge),
                ]),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SegmentedButton<_Mode>(
            segments: [
              ButtonSegment(value: _Mode.standard, label: Text(l.speakerModeStandard)),
              ButtonSegment(value: _Mode.intense, label: Text(l.speakerModeIntense)),
            ],
            selected: {_mode},
            onSelectionChanged: _running ? null : (s) => setState(() => _mode = s.first),
          ),
          const SizedBox(height: 20),
          _running
              ? OutlinedButton.icon(
                  onPressed: _stop,
                  icon: const Icon(Icons.stop_rounded),
                  label: Text(l.stop))
              : FilledButton.icon(
                  onPressed: _start,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(l.speakerStart)),
          const SizedBox(height: 20),
          InfoBox(text: l.speakerInfo),
        ],
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  _WavePainter(this.t, this.color);

  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final maxR = size.width / 2;
    for (var i = 0; i < 3; i++) {
      final p = (t + i / 3) % 1.0;
      final r = 85 + (maxR - 85) * p;
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = color.withValues(alpha: (1 - p) * (t == 0 ? 0 : 0.5));
      canvas.drawCircle(center, r, paint);
    }
    // ince dekoratif dalga halkası
    final ring = Path();
    for (var a = 0.0; a <= 2 * math.pi + 0.01; a += 0.05) {
      final r = 92 + math.sin(a * 12 + t * 2 * math.pi) * (t == 0 ? 0 : 3);
      final pt = center + Offset(math.cos(a) * r, math.sin(a) * r);
      a == 0 ? ring.moveTo(pt.dx, pt.dy) : ring.lineTo(pt.dx, pt.dy);
    }
    canvas.drawPath(
        ring,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..color = color.withValues(alpha: 0.35));
  }

  @override
  bool shouldRepaint(_WavePainter old) => old.t != t;
}
