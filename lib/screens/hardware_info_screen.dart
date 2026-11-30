import 'dart:io';
import 'dart:math' as math;

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/l10n.dart';
import '../core/widgets.dart';

class HardwareInfoScreen extends StatefulWidget {
  const HardwareInfoScreen({super.key});

  @override
  State<HardwareInfoScreen> createState() => _HardwareInfoScreenState();
}

class _HardwareInfoScreenState extends State<HardwareInfoScreen> {
  static const _channel = MethodChannel('telefon_bakim/native');

  AndroidDeviceInfo? _android;
  IosDeviceInfo? _ios;
  Map<String, dynamic>? _extras;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final info = DeviceInfoPlugin();
      if (Platform.isAndroid) {
        final a = await info.androidInfo;
        final e = await _channel.invokeMapMethod<String, dynamic>('getHardwareExtras');
        if (mounted) {
          setState(() {
            _android = a;
            _extras = e;
          });
        }
      } else if (Platform.isIOS) {
        final i = await info.iosInfo;
        if (mounted) setState(() => _ios = i);
      }
    } catch (e) {
      if (mounted) setState(() => _error = context.l10n.hwLoadError('$e'));
    }
  }

  // ---- biçimlendirme yardımcıları ----

  static String _gb(num bytes) {
    final gb = bytes / (1024 * 1024 * 1024);
    return gb >= 100 ? '${gb.round()} GB' : '${gb.toStringAsFixed(1)} GB';
  }

  static String _mbToGb(num mb) => '${(mb / 1024).toStringAsFixed(1)} GB';

  static String _cap(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

  static String _uptime(AppLocalizations l, int ms) {
    final d = Duration(milliseconds: ms);
    final days = d.inDays, h = d.inHours % 24, m = d.inMinutes % 60;
    if (days > 0) return l.uptimeDaysHours(days, h);
    if (h > 0) return l.uptimeHoursMinutes(h, m);
    return l.minutesShort(m);
  }

  static String _androidName(int sdk) => switch (sdk) {
        >= 37 => '17',
        36 => '16',
        35 => '15',
        34 => '14',
        33 => '13',
        32 => '12L',
        31 => '12',
        30 => '11',
        29 => '10',
        28 => '9',
        _ => '?',
      };

  static Map<String, (String, IconData)> _featureNames(AppLocalizations l) => {
        'android.hardware.nfc': ('NFC', Icons.nfc_rounded),
        'android.hardware.bluetooth_le': ('Bluetooth LE', Icons.bluetooth_rounded),
        'android.hardware.wifi': ('Wi-Fi', Icons.wifi_rounded),
        'android.hardware.wifi.direct': ('Wi-Fi Direct', Icons.wifi_tethering_rounded),
        'android.hardware.telephony': (l.featMobile, Icons.signal_cellular_alt_rounded),
        'android.hardware.location.gps': ('GPS', Icons.gps_fixed_rounded),
        'android.hardware.fingerprint': (l.featFingerprint, Icons.fingerprint_rounded),
        'android.hardware.biometrics.face': (l.featFace, Icons.face_rounded),
        'android.hardware.camera.flash': (l.featFlash, Icons.flash_on_rounded),
        'android.hardware.camera.front': (l.featFrontCamera, Icons.camera_front_rounded),
        'android.hardware.sensor.barometer': (l.featBarometer, Icons.compress_rounded),
        'android.hardware.sensor.stepcounter': (l.featStepCounter, Icons.directions_walk_rounded),
        'android.hardware.sensor.heartrate': (l.featHeartRate, Icons.favorite_rounded),
        'android.hardware.consumerir': (l.featIr, Icons.settings_remote_rounded),
        'android.hardware.usb.host': ('USB OTG', Icons.usb_rounded),
        'android.hardware.uwb': ('UWB', Icons.radar_rounded),
        'android.hardware.sensor.compass': (l.featCompass, Icons.explore_rounded),
      };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.toolHardwareTitle)),
      body: _error != null
          ? Center(child: Padding(padding: const EdgeInsets.all(24), child: Text(_error!)))
          : (_android == null && _ios == null)
              ? const Center(child: CircularProgressIndicator())
              : ListView(
                  padding: const EdgeInsets.all(20),
                  children: _android != null ? _androidSections(context) : _iosSections(context),
                ),
    );
  }

  Widget _header(BuildContext context, String title, String subtitle, IconData icon) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
                color: scheme.primaryContainer, borderRadius: BorderRadius.circular(18)),
            child: Icon(icon, size: 36, color: scheme.onPrimaryContainer),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 2),
              Text(subtitle, style: TextStyle(color: scheme.onSurfaceVariant)),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _usage(BuildContext context, String title, IconData icon, num used, num total,
      String usedText, String totalText) {
    final ratio = total == 0 ? 0.0 : (used / total).clamp(0.0, 1.0).toDouble();
    final scheme = Theme.of(context).colorScheme;
    final color = ratio > 0.9 ? scheme.error : (ratio > 0.75 ? Colors.orange : scheme.primary);
    final l = context.l10n;
    return SectionCard(
      title: title,
      icon: icon,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
              value: ratio,
              minHeight: 10,
              color: color,
              backgroundColor: scheme.surfaceContainerHighest),
        ),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(child: Text(l.hwUsed(usedText))),
          const SizedBox(width: 8),
          Text(l.hwTotal(totalText), style: const TextStyle(fontWeight: FontWeight.w600)),
        ]),
      ]),
    );
  }

  Widget _screenSection(BuildContext context, {double? xdpi, double? ydpi}) {
    final view = View.of(context);
    final px = view.physicalSize;
    final w = math.min(px.width, px.height).round();
    final h = math.max(px.width, px.height).round();
    final hz = view.display.refreshRate;
    final l = context.l10n;
    String? inches;
    if (xdpi != null && ydpi != null && xdpi > 0 && ydpi > 0) {
      final wi = math.min(px.width, px.height) / xdpi;
      final hi = math.max(px.width, px.height) / ydpi;
      final diag = math.sqrt(wi * wi + hi * hi);
      // Bazı cihazlar xdpi değerini hatalı bildirir; makul aralık dışındaysa gösterme.
      if (diag > 3 && diag < 14) inches = '${diag.toStringAsFixed(1)}"';
    }
    return SectionCard(
      title: l.hwScreen,
      icon: Icons.smartphone_rounded,
      child: Column(children: [
        ValueRow(label: l.hwResolution, value: '$w × $h px'),
        if (inches != null) ValueRow(label: l.hwSizeApprox, value: inches),
        ValueRow(label: l.hwDensity, value: '${(view.devicePixelRatio * 160).round()} dpi'),
        ValueRow(label: l.hwRefresh, value: '${hz.round()} Hz'),
      ]),
    );
  }

  List<Widget> _androidSections(BuildContext context) {
    final a = _android!;
    final e = _extras ?? const {};
    final l = context.l10n;
    const gap = SizedBox(height: 12);
    final socModel = e['socModel'] as String?;
    final socMaker = e['socManufacturer'] as String?;
    final soc = [
      if (socMaker != null && socMaker.isNotEmpty && socMaker != 'unknown') socMaker,
      if (socModel != null && socModel.isNotEmpty && socModel != 'unknown') socModel,
    ].join(' ');
    final features = _featureNames(l).entries
        .where((f) => a.systemFeatures.contains(f.key))
        .map((f) => f.value)
        .toList();
    final sensors = (e['sensors'] as List?)?.cast<Map<dynamic, dynamic>>() ?? const [];

    return [
      _header(context, '${_cap(a.brand)} ${a.model}',
          '${_cap(a.manufacturer)} · ${a.device}${a.isPhysicalDevice ? '' : ' · ${l.hwEmulator}'}',
          Icons.phone_android_rounded),
      gap,
      SectionCard(
        title: l.hwSystem,
        icon: Icons.android_rounded,
        child: Column(children: [
          ValueRow(label: l.hwAndroidVersion, value: 'Android ${a.version.release}'),
          ValueRow(label: l.hwApiLevel, value: '${a.version.sdkInt} (Android ${_androidName(a.version.sdkInt)})'),
          if (a.version.securityPatch != null)
            ValueRow(label: l.hwSecurityPatch, value: a.version.securityPatch!),
          if (e['kernel'] != null) ValueRow(label: l.hwKernel, value: '${e['kernel']}'.split('-').first),
          ValueRow(label: l.hwBuild, value: a.display.length > 22 ? '${a.display.substring(0, 22)}…' : a.display),
          if (e['uptimeMs'] != null)
            ValueRow(label: l.hwUptime, value: _uptime(l, (e['uptimeMs'] as num).toInt())),
        ]),
      ),
      gap,
      SectionCard(
        title: l.hwProcessor,
        icon: Icons.memory_rounded,
        child: Column(children: [
          if (soc.isNotEmpty) ValueRow(label: l.hwChipset, value: soc),
          ValueRow(label: l.hwHardwareCode, value: a.hardware),
          ValueRow(label: l.hwCores, value: '${Platform.numberOfProcessors}'),
          // Emülatörler ve bazı cihazlar anlamsız (çok küçük) değer bildirir.
          if (e['cpuMaxMhz'] is num && (e['cpuMaxMhz'] as num) >= 300)
            ValueRow(
                label: l.hwMaxFreq,
                value: '${((e['cpuMaxMhz'] as num) / 1000).toStringAsFixed(2)} GHz'),
          if (a.supportedAbis.isNotEmpty) ValueRow(label: l.hwArch, value: a.supportedAbis.first),
          if (e['glEs'] != null) ValueRow(label: 'OpenGL ES', value: '${e['glEs']}'),
        ]),
      ),
      gap,
      _usage(context, l.hwRam, Icons.developer_board_rounded,
          a.physicalRamSize - a.availableRamSize, a.physicalRamSize,
          _mbToGb(a.physicalRamSize - a.availableRamSize), _mbToGb(a.physicalRamSize)),
      gap,
      _usage(context, l.hwStorage, Icons.sd_storage_rounded,
          a.totalDiskSize - a.freeDiskSize, a.totalDiskSize,
          _gb(a.totalDiskSize - a.freeDiskSize), _gb(a.totalDiskSize)),
      gap,
      _screenSection(context,
          xdpi: (e['xdpi'] as num?)?.toDouble(), ydpi: (e['ydpi'] as num?)?.toDouble()),
      if (features.isNotEmpty) ...[
        gap,
        SectionCard(
          title: l.hwFeatures,
          icon: Icons.checklist_rounded,
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (name, icon) in features)
                Chip(avatar: Icon(icon, size: 18), label: Text(name)),
            ],
          ),
        ),
      ],
      if (sensors.isNotEmpty) ...[
        gap,
        Card(
          clipBehavior: Clip.antiAlias,
          child: ExpansionTile(
            leading: Icon(Icons.sensors_rounded, color: Theme.of(context).colorScheme.primary),
            title: Text(l.hwSensors(sensors.length)),
            shape: const Border(),
            children: [
              for (final s in sensors)
                ListTile(
                  dense: true,
                  title: Text('${s['name']}'),
                  subtitle: Text('${s['vendor']}'),
                ),
            ],
          ),
        ),
      ],
      gap,
      InfoBox(text: l.hwInfo),
    ];
  }

  List<Widget> _iosSections(BuildContext context) {
    final i = _ios!;
    const gap = SizedBox(height: 12);
    final l = context.l10n;
    return [
      _header(context, i.modelName, '${i.utsname.machine}${i.isPhysicalDevice ? '' : ' · ${l.hwSimulator}'}',
          Icons.phone_iphone_rounded),
      gap,
      SectionCard(
        title: l.hwSystem,
        icon: Icons.apple,
        child: Column(children: [
          ValueRow(label: l.hwVersion, value: '${i.systemName} ${i.systemVersion}'),
          ValueRow(label: l.hwDeviceName, value: i.name),
          ValueRow(label: l.hwModelCode, value: i.utsname.machine),
          ValueRow(label: '${l.hwKernel} (Darwin)', value: i.utsname.release),
        ]),
      ),
      gap,
      SectionCard(
        title: l.hwProcessor,
        icon: Icons.memory_rounded,
        child: Column(children: [
          ValueRow(label: l.hwCores, value: '${Platform.numberOfProcessors}'),
        ]),
      ),
      gap,
      _usage(context, l.hwRam, Icons.developer_board_rounded, i.physicalRamSize - i.availableRamSize,
          i.physicalRamSize, _mbToGb(i.physicalRamSize - i.availableRamSize), _mbToGb(i.physicalRamSize)),
      gap,
      _usage(context, l.hwStorage, Icons.sd_storage_rounded, i.totalDiskSize - i.freeDiskSize,
          i.totalDiskSize, _gb(i.totalDiskSize - i.freeDiskSize), _gb(i.totalDiskSize)),
      gap,
      _screenSection(context),
    ];
  }
}
