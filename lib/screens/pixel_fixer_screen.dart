import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../core/l10n.dart';
import '../core/widgets.dart';

class PixelFixerScreen extends StatefulWidget {
  const PixelFixerScreen({super.key});

  @override
  State<PixelFixerScreen> createState() => _PixelFixerScreenState();
}

class _PixelFixerScreenState extends State<PixelFixerScreen> {
  int _minutes = 10;
  bool _noise = false;

  Future<void> _start() async {
    if (!await confirmFlashingWarning(context) || !mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => _FlashingPage(duration: Duration(minutes: _minutes), noise: _noise),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.toolPixelTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          InfoBox(icon: Icons.lightbulb_outline, text: l.pixelInfo),
          const SizedBox(height: 20),
          SectionCard(
            title: l.pixelDuration,
            icon: Icons.timer_outlined,
            child: Wrap(
              spacing: 8,
              children: [5, 10, 20, 30]
                  .map((m) => ChoiceChip(
                        label: Text(l.minutesShort(m)),
                        selected: _minutes == m,
                        onSelected: (_) => setState(() => _minutes = m),
                      ))
                  .toList(),
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: l.pixelMethod,
            icon: Icons.tune,
            child: Column(children: [
              RadioGroup<bool>(
                groupValue: _noise,
                onChanged: (v) => setState(() => _noise = v ?? false),
                child: Column(children: [
                  RadioListTile<bool>(
                    contentPadding: EdgeInsets.zero,
                    value: false,
                    title: Text(l.pixelCycleTitle),
                    subtitle: Text(l.pixelCycleSub),
                  ),
                  RadioListTile<bool>(
                    contentPadding: EdgeInsets.zero,
                    value: true,
                    title: Text(l.pixelNoiseTitle),
                    subtitle: Text(l.pixelNoiseSub),
                  ),
                ]),
              ),
            ]),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _start,
            icon: const Icon(Icons.auto_fix_high_rounded),
            label: Text(l.pixelStart),
          ),
          const SizedBox(height: 12),
          Text(l.pixelTapToStop,
              textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _FlashingPage extends StatefulWidget {
  const _FlashingPage({required this.duration, required this.noise});

  final Duration duration;
  final bool noise;

  @override
  State<_FlashingPage> createState() => _FlashingPageState();
}

class _FlashingPageState extends State<_FlashingPage> with SingleTickerProviderStateMixin {
  static const _colors = [Colors.red, Color(0xFF00FF00), Colors.blue, Colors.white, Colors.black];

  late final Ticker _ticker;
  final _rand = math.Random();
  int _frame = 0;
  Duration _elapsed = Duration.zero;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    WakelockPlus.enable();
    _ticker = createTicker((elapsed) {
      _elapsed = elapsed;
      if (elapsed >= widget.duration) {
        _close();
        return;
      }
      setState(() => _frame++);
    })
      ..start();
  }

  void _close() {
    if (_ticker.isActive) _ticker.stop();
    if (mounted) Navigator.pop(context);
  }

  @override
  void dispose() {
    _ticker.dispose();
    WakelockPlus.disable();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final left = widget.duration - _elapsed;
    final mm = left.inMinutes.toString().padLeft(2, '0');
    final ss = (left.inSeconds % 60).toString().padLeft(2, '0');
    return GestureDetector(
      onTap: _close,
      child: Stack(fit: StackFit.expand, children: [
        widget.noise
            ? CustomPaint(painter: _NoisePainter(_rand, _frame))
            : ColoredBox(color: _colors[_frame % _colors.length]),
        Positioned(
          bottom: 24,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                  color: Colors.black54, borderRadius: BorderRadius.circular(20)),
              child: Text(context.l10n.pixelRunning('$mm:$ss'),
                  style: const TextStyle(color: Colors.white, fontSize: 13)),
            ),
          ),
        ),
      ]),
    );
  }
}

class _NoisePainter extends CustomPainter {
  _NoisePainter(this.rand, this.frame);

  final math.Random rand;
  final int frame;
  static const _palette = [Colors.red, Color(0xFF00FF00), Colors.blue, Colors.white, Colors.black];

  @override
  void paint(Canvas canvas, Size size) {
    const cell = 12.0;
    final paint = Paint();
    for (var y = 0.0; y < size.height; y += cell) {
      for (var x = 0.0; x < size.width; x += cell) {
        paint.color = _palette[rand.nextInt(_palette.length)];
        canvas.drawRect(Rect.fromLTWH(x, y, cell, cell), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_NoisePainter old) => old.frame != frame;
}
