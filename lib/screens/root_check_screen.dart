import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/l10n.dart';
import '../core/screenshot_mode.dart';
import '../core/widgets.dart';

/// Tek bir kontrolün sonucu. Metinler ekranda, o anki dile göre [id]'den üretilir.
class _Check {
  const _Check(this.id, this.detected, {this.detail});

  final String id;
  final bool detected;
  final String? detail;

  /// Zayıf belirtiler tek başına root anlamına gelmez (ör. bootloader kilidi açık).
  static const _weak = {'test_keys', 'unsafe_props', 'bootloader_unlocked'};
  bool get strong => !_weak.contains(id);
}

(String, String) _checkTexts(AppLocalizations l, String id) => switch (id) {
      'su_binary' => (l.chkSuBinaryT, l.chkSuBinaryD),
      'which_su' => (l.chkWhichSuT, l.chkWhichSuD),
      'root_traces' => (l.chkTracesT, l.chkTracesD),
      'root_apps' => (l.chkAppsT, l.chkAppsD),
      'test_keys' => (l.chkTestKeysT, l.chkTestKeysD),
      'unsafe_props' => (l.chkPropsT, l.chkPropsD),
      'system_rw' => (l.chkSystemRwT, l.chkSystemRwD),
      'bootloader_unlocked' => (l.chkBootloaderT, l.chkBootloaderD),
      _ => (id, ''),
    };

enum _Verdict { clean, warning, rooted }

/// Root kontrolü. Yalnızca Android'de gösterilir (iOS sürümünde bu araç yok).
class RootCheckScreen extends StatefulWidget {
  const RootCheckScreen({super.key});

  @override
  State<RootCheckScreen> createState() => _RootCheckScreenState();
}

class _RootCheckScreenState extends State<RootCheckScreen> {
  static const _channel = MethodChannel('telefon_bakim/native');
  static const _androidIds = {
    'su_binary', 'which_su', 'root_traces', 'root_apps',
    'test_keys', 'unsafe_props', 'system_rw', 'bootloader_unlocked',
  };

  bool _loading = true;
  bool _isEmulator = false;
  List<_Check> _checks = [];

  @override
  void initState() {
    super.initState();
    _scan();
  }

  Future<void> _scan() async {
    setState(() => _loading = true);
    final started = DateTime.now();
    final android = await DeviceInfoPlugin().androidInfo;
    final emulator = !android.isPhysicalDevice;
    final checks = await _androidChecks();
    // Tarama çok hızlı biter; sonucun "anında" görünmesi güven vermez.
    final wait = const Duration(milliseconds: 1200) - DateTime.now().difference(started);
    if (wait > Duration.zero) await Future.delayed(wait);
    if (!mounted) return;
    setState(() {
      _checks = checks;
      _isEmulator = emulator;
      _loading = false;
    });
  }

  Future<List<_Check>> _androidChecks() async {
    final raw = await _channel.invokeListMethod<Map<dynamic, dynamic>>('getRootChecks') ?? [];
    return [
      for (final m in raw)
        if (_androidIds.contains(m['id']))
          _Check(
            m['id'] as String,
            m['detected'] == true,
            detail: (m['detail'] as String?)?.trim().isEmpty ?? true ? null : m['detail'] as String,
          ),
    ];
  }

  _Verdict get _verdict {
    if (_checks.any((c) => c.detected && c.strong)) return _Verdict.rooted;
    if (_checks.any((c) => c.detected)) return _Verdict.warning;
    return _Verdict.clean;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.toolRootTitle)),
      body: _loading
          ? Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const SizedBox(width: 56, height: 56, child: CircularProgressIndicator()),
                const SizedBox(height: 16),
                Text(l.rootScanning, style: Theme.of(context).textTheme.titleMedium),
              ]),
            )
          : RefreshIndicator(
              onRefresh: _scan,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  _summary(context, l),
                  if (_isEmulator && !kScreenshot) ...[
                    const SizedBox(height: 12),
                    InfoBox(icon: Icons.computer_rounded, text: l.rootEmulatorInfo),
                  ],
                  const SizedBox(height: 16),
                  Text(l.rootChecksTitle, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Card(
                    child: Column(children: [
                      for (var i = 0; i < _checks.length; i++) ...[
                        if (i > 0) const Divider(height: 1, indent: 56),
                        _CheckTile(check: _checks[i]),
                      ],
                    ]),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: _scan,
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(l.rootRescan),
                  ),
                  const SizedBox(height: 16),
                  InfoBox(text: l.rootInfoAndroid),
                ],
              ),
            ),
    );
  }

  Widget _summary(BuildContext context, AppLocalizations l) {
    final scheme = Theme.of(context).colorScheme;
    final (color, icon, title, subtitle) = switch (_verdict) {
      _Verdict.clean => (
          Colors.green,
          Icons.verified_user_rounded,
          l.rootCleanTitle,
          l.verdictCleanSub
        ),
      _Verdict.warning => (
          Colors.orange,
          Icons.gpp_maybe_rounded,
          l.rootWarnTitle,
          l.verdictWarnSub
        ),
      _Verdict.rooted => (
          scheme.error,
          Icons.gpp_bad_rounded,
          l.rootDetectedTitle,
          l.verdictDetectedSub
        ),
    };
    final found = _checks.where((c) => c.detected).length;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(color: color.withValues(alpha: 0.15), shape: BoxShape.circle),
            child: Icon(icon, size: 56, color: color),
          ),
          const SizedBox(height: 14),
          Text(title,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w700, color: color)),
          const SizedBox(height: 6),
          Text(subtitle, textAlign: TextAlign.center),
          const SizedBox(height: 10),
          Text(l.rootSummary(_checks.length, found),
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: scheme.onSurfaceVariant)),
        ]),
      ),
    );
  }
}

class _CheckTile extends StatelessWidget {
  const _CheckTile({required this.check});

  final _Check check;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final (title, description) = _checkTexts(l, check.id);
    final scheme = Theme.of(context).colorScheme;
    final color = !check.detected
        ? Colors.green
        : check.strong
            ? scheme.error
            : Colors.orange;
    return ListTile(
      leading: Icon(
        check.detected ? Icons.error_rounded : Icons.check_circle_rounded,
        color: color,
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(description),
        if (check.detected && check.detail != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(check.detail!,
                style: TextStyle(fontSize: 12, color: color, fontFamily: 'monospace')),
          ),
      ]),
      trailing: Text(check.detected ? l.checkFound : l.checkClean,
          style: TextStyle(color: color, fontWeight: FontWeight.w600)),
    );
  }
}
