import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../core/tone_generator.dart';
import '../core/l10n.dart';
import '../core/widgets.dart';

class PortCleanerScreen extends StatefulWidget {
  const PortCleanerScreen({super.key});

  @override
  State<PortCleanerScreen> createState() => _PortCleanerScreenState();
}

class _PortCleanerScreenState extends State<PortCleanerScreen>
    with SingleTickerProviderStateMixin {
  static const _duration = Duration(seconds: 20);

  final _player = AudioPlayer();
  late final AnimationController _shake =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 90));
  Timer? _timer;
  Timer? _vibeTimer;
  bool _running = false;
  int _elapsedMs = 0;

  @override
  void dispose() {
    _timer?.cancel();
    _vibeTimer?.cancel();
    Vibration.cancel();
    _player.dispose();
    _shake.dispose();
    WakelockPlus.disable();
    super.dispose();
  }

  Future<void> _start() async {
    final file = await ToneGenerator.pulse(frequency: 110);
    await _player.setReleaseMode(ReleaseMode.loop);
    await _player.play(DeviceFileSource(file.path));
    await WakelockPlus.enable();
    _shake.repeat(reverse: true);

    final hasVibrator = await Vibration.hasVibrator();
    if (hasVibrator) {
      // Ses darbesiyle aynı ritimde titreşim: 400 ms açık, 200 ms kapalı.
      void vibe() => Vibration.vibrate(pattern: [0, 400, 200, 400, 200, 400], amplitude: 255);
      vibe();
      _vibeTimer = Timer.periodic(const Duration(milliseconds: 1800), (_) => vibe());
    }

    setState(() {
      _running = true;
      _elapsedMs = 0;
    });
    _timer = Timer.periodic(const Duration(milliseconds: 200), (_) {
      setState(() => _elapsedMs += 200);
      if (_elapsedMs >= _duration.inMilliseconds) _stop();
    });
  }

  Future<void> _stop() async {
    _timer?.cancel();
    _vibeTimer?.cancel();
    _shake.stop();
    _shake.value = 0;
    await Vibration.cancel();
    await _player.stop();
    await WakelockPlus.disable();
    if (mounted) setState(() => _running = false);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final progress = _elapsedMs / _duration.inMilliseconds;
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.toolPortTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SizedBox(
            height: 220,
            child: Center(
              child: AnimatedBuilder(
                animation: _shake,
                builder: (_, child) => Transform.translate(
                  offset: Offset((_shake.value - 0.5) * 8, 0),
                  child: child,
                ),
                child: Icon(Icons.usb_rounded, size: 120, color: scheme.primary),
              ),
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(value: _running ? progress : 0, minHeight: 10),
          ),
          const SizedBox(height: 8),
          Text(
            _running
                ? l.portRunning(((_duration.inMilliseconds - _elapsedMs) / 1000).ceil())
                : l.ready,
            textAlign: TextAlign.center,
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
                  label: Text(l.start)),
          const SizedBox(height: 20),
          InfoBox(text: l.portInfo),
          const SizedBox(height: 12),
          InfoBox(icon: Icons.water_drop_outlined, text: l.portWetInfo),
        ],
      ),
    );
  }
}
