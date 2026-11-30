import 'dart:async';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../core/l10n.dart';
import '../core/widgets.dart';

enum _State { idle, recording, recorded, playing }

class MicTestScreen extends StatefulWidget {
  const MicTestScreen({super.key});

  @override
  State<MicTestScreen> createState() => _MicTestScreenState();
}

class _MicTestScreenState extends State<MicTestScreen> {
  static const _maxSeconds = 5;

  final _recorder = AudioRecorder();
  final _player = AudioPlayer();
  StreamSubscription<Amplitude>? _ampSub;
  StreamSubscription<void>? _doneSub;
  Timer? _timer;

  _State _state = _State.idle;
  String? _path;
  double _level = 0; // 0..1
  double _peakDb = -160;
  int _seconds = 0;

  @override
  void initState() {
    super.initState();
    _doneSub = _player.onPlayerComplete.listen((_) {
      if (mounted) setState(() => _state = _State.recorded);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ampSub?.cancel();
    _doneSub?.cancel();
    _recorder.dispose();
    _player.dispose();
    super.dispose();
  }

  Future<void> _record() async {
    if (!await _recorder.hasPermission()) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.micPermission)));
      return;
    }
    final dir = await getTemporaryDirectory();
    final path = '${dir.path}/mic_test.m4a';
    final f = File(path);
    if (await f.exists()) await f.delete();

    await _recorder.start(const RecordConfig(encoder: AudioEncoder.aacLc), path: path);
    _peakDb = -160;
    _ampSub = _recorder.onAmplitudeChanged(const Duration(milliseconds: 80)).listen((a) {
      // dBFS: -60 sessiz, 0 en yüksek. 0..1 aralığına çevir.
      final db = a.current.isFinite ? a.current : -160.0;
      if (db > _peakDb) _peakDb = db;
      setState(() => _level = ((db + 60) / 60).clamp(0.0, 1.0));
    });
    setState(() {
      _state = _State.recording;
      _seconds = 0;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() => _seconds++);
      if (_seconds >= _maxSeconds) _stopRecording();
    });
  }

  Future<void> _stopRecording() async {
    _timer?.cancel();
    await _ampSub?.cancel();
    _ampSub = null;
    final path = await _recorder.stop();
    if (!mounted) return;
    setState(() {
      _path = path;
      _level = 0;
      _state = path == null ? _State.idle : _State.recorded;
    });
  }

  Future<void> _play() async {
    final p = _path;
    if (p == null) return;
    await _player.play(DeviceFileSource(p));
    setState(() => _state = _State.playing);
  }

  Future<void> _stopPlaying() async {
    await _player.stop();
    setState(() => _state = _State.recorded);
  }

  String _verdict(AppLocalizations l) {
    if (_peakDb <= -159) return '';
    if (_peakDb < -45) return l.micVerdictLow;
    if (_peakDb < -25) return l.micVerdictMedium;
    return l.micVerdictGood;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final recording = _state == _State.recording;
    final l = context.l10n;
    final verdict = _verdict(l);
    return Scaffold(
      appBar: AppBar(title: Text(l.toolMicTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 12),
          Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 80),
              width: 140 + _level * 80,
              height: 140 + _level * 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (recording ? scheme.error : scheme.primary).withValues(alpha: 0.15),
              ),
              child: Center(
                child: Icon(recording ? Icons.mic : Icons.mic_none_rounded,
                    size: 64, color: recording ? scheme.error : scheme.primary),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            switch (_state) {
              _State.idle => l.micIdle(_maxSeconds),
              _State.recording => l.micRecording(_maxSeconds - _seconds),
              _State.recorded => l.micRecorded,
              _State.playing => l.micPlaying,
            },
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(value: _level, minHeight: 10),
          ),
          const SizedBox(height: 24),
          if (recording)
            OutlinedButton.icon(
                onPressed: _stopRecording,
                icon: const Icon(Icons.stop_rounded),
                label: Text(l.micStopRecording))
          else
            FilledButton.icon(
                onPressed: _state == _State.playing ? null : _record,
                icon: const Icon(Icons.fiber_manual_record_rounded),
                label: Text(_path == null ? l.micStartRecording : l.micRecordAgain)),
          const SizedBox(height: 12),
          if (_state == _State.recorded || _state == _State.playing)
            OutlinedButton.icon(
              onPressed: _state == _State.playing ? _stopPlaying : _play,
              icon: Icon(_state == _State.playing ? Icons.stop_rounded : Icons.play_arrow_rounded),
              label: Text(_state == _State.playing ? l.stop : l.micListen),
            ),
          if (verdict.isNotEmpty && !recording) ...[
            const SizedBox(height: 20),
            InfoBox(icon: Icons.analytics_outlined, text: verdict),
          ],
          const SizedBox(height: 12),
          InfoBox(text: l.micInfo),
        ],
      ),
    );
  }
}
