import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../core/l10n.dart';
import '../core/widgets.dart';

class SensorTestScreen extends StatefulWidget {
  const SensorTestScreen({super.key});

  @override
  State<SensorTestScreen> createState() => _SensorTestScreenState();
}

class _Vec {
  const _Vec(this.x, this.y, this.z);
  final double x, y, z;
  double get magnitude => math.sqrt(x * x + y * y + z * z);
}

class _SensorTestScreenState extends State<SensorTestScreen> {
  static const _period = Duration(milliseconds: 100);

  final _subs = <StreamSubscription<dynamic>>[];
  final _auth = LocalAuthentication();

  _Vec? _acc, _gyro, _mag;
  final Map<String, bool> _unavailable = {};
  String? _bioResult;
  bool _bioBusy = false;

  @override
  void initState() {
    super.initState();
    _listen<AccelerometerEvent>('acc', accelerometerEventStream(samplingPeriod: _period),
        (e) => _acc = _Vec(e.x, e.y, e.z));
    _listen<GyroscopeEvent>('gyro', gyroscopeEventStream(samplingPeriod: _period),
        (e) => _gyro = _Vec(e.x, e.y, e.z));
    _listen<MagnetometerEvent>('mag', magnetometerEventStream(samplingPeriod: _period),
        (e) => _mag = _Vec(e.x, e.y, e.z));
  }

  void _listen<T>(String key, Stream<T> stream, void Function(T) onData) {
    _subs.add(stream.listen(
      (e) {
        if (mounted) setState(() => onData(e));
      },
      onError: (_) {
        if (mounted) setState(() => _unavailable[key] = true);
      },
      cancelOnError: true,
    ));
  }

  @override
  void dispose() {
    for (final s in _subs) {
      s.cancel();
    }
    super.dispose();
  }

  /// Telefon yere paralel tutulduğunda yaklaşık pusula yönü (derece).
  double? get _heading {
    final m = _mag;
    if (m == null) return null;
    final deg = math.atan2(m.y, m.x) * 180 / math.pi;
    return (90 - deg + 360) % 360;
  }

  String _direction(double h) {
    final names = context.l10n.compassDirections.split(',');
    return names[((h + 22.5) % 360 ~/ 45)];
  }

  Future<void> _testBiometric() async {
    final l = context.l10n;
    setState(() {
      _bioBusy = true;
      _bioResult = null;
    });
    String result;
    try {
      final supported = await _auth.isDeviceSupported();
      final types = await _auth.getAvailableBiometrics();
      if (!supported || types.isEmpty) {
        result = l.biometricNone;
      } else {
        final ok = await _auth.authenticate(
          localizedReason: l.biometricReason,
          biometricOnly: true,
        );
        final names = types.map((t) => _bioName(l, t)).toSet().join(', ');
        result = ok ? l.biometricSuccess(names) : l.biometricFailed;
      }
    } catch (e) {
      result = l.biometricError('$e');
    }
    if (mounted) {
      setState(() {
        _bioBusy = false;
        _bioResult = result;
      });
    }
  }

  String _bioName(AppLocalizations l, BiometricType t) => switch (t) {
        BiometricType.fingerprint => l.bioFingerprint,
        BiometricType.face => l.bioFace,
        BiometricType.iris => l.bioIris,
        _ => l.bioGeneric,
      };

  String _f(double v) => v.toStringAsFixed(2);

  Widget _vecCard(String key, String title, IconData icon, _Vec? v, String unit) {
    final l = context.l10n;
    return SectionCard(
      title: title,
      icon: icon,
      child: _unavailable[key] == true
          ? Text(l.sensorUnavailable)
          : v == null
              ? Text(l.waitingData)
              : Column(children: [
                  ValueRow(label: 'X', value: '${_f(v.x)} $unit'),
                  ValueRow(label: 'Y', value: '${_f(v.y)} $unit'),
                  ValueRow(label: 'Z', value: '${_f(v.z)} $unit'),
                  ValueRow(label: l.total, value: '${_f(v.magnitude)} $unit'),
                ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final h = _heading;
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.toolSensorTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SectionCard(
            title: l.compass,
            icon: Icons.explore_outlined,
            child: _unavailable['mag'] == true
                ? Text(l.compassUnavailable)
                : Row(children: [
                    Transform.rotate(
                      angle: -(h ?? 0) * math.pi / 180,
                      child: Icon(Icons.navigation_rounded,
                          size: 64, color: Theme.of(context).colorScheme.primary),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        h == null
                            ? l.waitingData
                            : '${h.round()}° ${_direction(h)}\n${l.compassHint}',
                      ),
                    ),
                  ]),
          ),
          const SizedBox(height: 12),
          _vecCard('acc', l.accelerometer, Icons.speed_rounded, _acc, 'm/s²'),
          const SizedBox(height: 12),
          _vecCard('gyro', l.gyroscope, Icons.threed_rotation_rounded, _gyro, 'rad/s'),
          const SizedBox(height: 12),
          _vecCard('mag', l.magnetometer, Icons.compass_calibration_outlined, _mag, 'µT'),
          const SizedBox(height: 12),
          SectionCard(
            title: l.biometricTitle,
            icon: Icons.fingerprint,
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              FilledButton.tonal(
                onPressed: _bioBusy ? null : _testBiometric,
                child: Text(_bioBusy ? l.biometricWaiting : l.biometricTest),
              ),
              if (_bioResult != null) ...[
                const SizedBox(height: 10),
                Text(_bioResult!),
              ],
            ]),
          ),
          const SizedBox(height: 20),
          InfoBox(text: l.sensorInfo),
        ],
      ),
    );
  }
}
