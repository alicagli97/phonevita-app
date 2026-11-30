import 'dart:async';
import 'dart:io';

import 'package:battery_plus/battery_plus.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/l10n.dart';
import '../core/widgets.dart';

class BatteryScreen extends StatefulWidget {
  const BatteryScreen({super.key});

  @override
  State<BatteryScreen> createState() => _BatteryScreenState();
}

class _BatteryScreenState extends State<BatteryScreen> {
  static const _channel = MethodChannel('telefon_bakim/native');

  final _battery = Battery();
  StreamSubscription<BatteryState>? _sub;
  Timer? _poll;

  int? _level;
  BatteryState _state = BatteryState.unknown;
  bool? _saver;
  Map<String, dynamic>? _details; // yalnızca Android

  @override
  void initState() {
    super.initState();
    _refresh();
    _sub = _battery.onBatteryStateChanged.listen((s) {
      if (mounted) setState(() => _state = s);
      _refresh();
    });
    _poll = Timer.periodic(const Duration(seconds: 5), (_) => _refresh());
  }

  @override
  void dispose() {
    _sub?.cancel();
    _poll?.cancel();
    super.dispose();
  }

  Future<void> _refresh() async {
    try {
      final level = await _battery.batteryLevel;
      final state = await _battery.batteryState;
      bool? saver;
      try {
        saver = await _battery.isInBatterySaveMode;
      } catch (_) {}
      Map<String, dynamic>? details;
      if (!kIsWeb && Platform.isAndroid) {
        final raw = await _channel.invokeMapMethod<String, dynamic>('getBatteryDetails');
        details = raw;
      }
      if (!mounted) return;
      setState(() {
        _level = level;
        _state = state;
        _saver = saver;
        _details = details;
      });
    } catch (_) {
      // Simülatörde pil bilgisi olmayabilir.
    }
  }

  String _stateText(AppLocalizations l) => switch (_state) {
        BatteryState.charging => l.batteryCharging,
        BatteryState.full => l.batteryFull,
        BatteryState.discharging => l.batteryDischarging,
        BatteryState.connectedNotCharging => l.batteryNotCharging,
        BatteryState.unknown => l.unknown,
      };

  String _healthText(AppLocalizations l, String? h) => switch (h) {
        'good' => l.healthGood,
        'overheat' => l.healthOverheat,
        'dead' => l.healthDead,
        'over_voltage' => l.healthOverVoltage,
        'cold' => l.healthCold,
        'failure' => l.healthFailure,
        _ => l.unknown,
      };

  String _pluggedText(AppLocalizations l, String? p) => switch (p) {
        'ac' => l.plugAc,
        'usb' => l.plugUsb,
        'wireless' => l.plugWireless,
        _ => l.plugNone,
      };

  List<String> _tips(AppLocalizations l) {
    final tips = <String>[];
    final temp = _details?['temperatureC'] as num?;
    if (temp != null && temp >= 40) tips.add(l.tipHot(temp.toStringAsFixed(1)));
    if ((_level ?? 100) <= 20 && _state != BatteryState.charging) tips.add(l.tipLow);
    tips.add(l.tip2080);
    tips.add(l.tipCharger);
    return tips;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final level = _level;
    final color = level == null
        ? scheme.primary
        : level <= 20
            ? scheme.error
            : level <= 50
                ? Colors.orange
                : Colors.green;
    final d = _details;
    final l = context.l10n;
    final stateText = _stateText(l);

    return Scaffold(
      appBar: AppBar(title: Text(l.toolBatteryTitle)),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: SizedBox(
                width: 180,
                height: 180,
                child: Stack(alignment: Alignment.center, children: [
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: (level ?? 0) / 100,
                      strokeWidth: 12,
                      color: color,
                      backgroundColor: scheme.surfaceContainerHighest,
                    ),
                  ),
                  Column(mainAxisSize: MainAxisSize.min, children: [
                    Text(level == null ? '--' : l.percent(level),
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(fontWeight: FontWeight.w700)),
                    Text(stateText),
                  ]),
                ]),
              ),
            ),
            const SizedBox(height: 24),
            SectionCard(
              title: l.batteryDetails,
              icon: Icons.battery_std_rounded,
              child: Column(children: [
                ValueRow(label: l.batteryStatus, value: stateText),
                if (_saver != null)
                  ValueRow(label: l.batterySaver, value: _saver! ? l.on : l.off),
                if (d != null) ...[
                  ValueRow(label: l.batteryHealth, value: _healthText(l, d['health'] as String?)),
                  ValueRow(label: l.powerSource, value: _pluggedText(l, d['plugged'] as String?)),
                  if (d['temperatureC'] != null)
                    ValueRow(
                        label: l.temperature,
                        value: '${(d['temperatureC'] as num).toStringAsFixed(1)} °C'),
                  if (d['voltageMv'] != null)
                    ValueRow(
                        label: l.voltage,
                        value: '${((d['voltageMv'] as num) / 1000).toStringAsFixed(2)} V'),
                  if (d['currentMa'] != null)
                    ValueRow(label: l.current, value: '${d['currentMa']} mA'),
                  if (d['technology'] != null)
                    ValueRow(label: l.technology, value: '${d['technology']}'),
                ],
              ]),
            ),
            if (!kIsWeb && Platform.isIOS) ...[
              const SizedBox(height: 12),
              InfoBox(text: l.batteryIosInfo),
            ],
            const SizedBox(height: 12),
            SectionCard(
              title: l.tips,
              icon: Icons.tips_and_updates_outlined,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final t in _tips(l))
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const Text('•  '),
                        Expanded(child: Text(t)),
                      ]),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
