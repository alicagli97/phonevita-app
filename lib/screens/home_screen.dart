import 'package:flutter/material.dart';

import '../core/l10n.dart';
import '../core/screenshot_mode.dart';
import 'battery_screen.dart';
import 'camera_test_screen.dart';
import 'hardware_info_screen.dart';
import 'mic_test_screen.dart';
import 'pixel_fixer_screen.dart';
import 'port_cleaner_screen.dart';
import 'root_check_screen.dart';
import 'screen_test_screen.dart';
import 'sensor_test_screen.dart';
import 'speaker_cleaner_screen.dart';
import 'vibration_test_screen.dart';

class _Tool {
  const _Tool(this.title, this.subtitle, this.icon, this.color, this.builder);

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final WidgetBuilder builder;
}

List<_Tool> _tools(AppLocalizations l) => [
      _Tool(l.toolSpeakerTitle, l.toolSpeakerSub, Icons.volume_up_rounded,
          const Color(0xFF1E88E5), (_) => const SpeakerCleanerScreen()),
      _Tool(l.toolPixelTitle, l.toolPixelSub, Icons.auto_fix_high_rounded,
          const Color(0xFF8E24AA), (_) => const PixelFixerScreen()),
      _Tool(l.toolScreenTitle, l.toolScreenSub, Icons.touch_app_rounded,
          const Color(0xFF00897B), (_) => const ScreenTestScreen()),
      _Tool(l.toolCameraTitle, l.toolCameraSub, Icons.camera_alt_rounded,
          const Color(0xFFF4511E), (_) => const CameraTestScreen()),
      _Tool(l.toolMicTitle, l.toolMicSub, Icons.mic_rounded, const Color(0xFFD81B60),
          (_) => const MicTestScreen()),
      _Tool(l.toolPortTitle, l.toolPortSub, Icons.usb_rounded, const Color(0xFF6D4C41),
          (_) => const PortCleanerScreen()),
      _Tool(l.toolVibrationTitle, l.toolVibrationSub, Icons.vibration_rounded,
          const Color(0xFF3949AB), (_) => const VibrationTestScreen()),
      _Tool(l.toolSensorTitle, l.toolSensorSub, Icons.sensors_rounded,
          const Color(0xFF43A047), (_) => const SensorTestScreen()),
      _Tool(l.toolBatteryTitle, l.toolBatterySub, Icons.battery_charging_full_rounded,
          const Color(0xFFFB8C00), (_) => const BatteryScreen()),
      _Tool(l.toolHardwareTitle, l.toolHardwareSub, Icons.memory_rounded,
          const Color(0xFF546E7A), (_) => const HardwareInfoScreen()),
      // Root kontrolü yalnızca Android'de; iOS sürümünde bu araç yok.
      if (!isIosUi)
        _Tool(l.toolRootTitle, l.toolRootSub, Icons.admin_panel_settings_rounded,
            const Color(0xFFE53935), (_) => const RootCheckScreen()),
    ];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l = context.l10n;
    final tools = _tools(l);
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset('assets/branding/icon.png', width: 52, height: 52),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.appTitle,
                              style: text.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
                          const SizedBox(height: 2),
                          Text(l.appTagline,
                              style: text.bodyMedium?.copyWith(
                                  color: Theme.of(context).colorScheme.onSurfaceVariant)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              sliver: SliverGrid.builder(
                itemCount: tools.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.95,
                ),
                itemBuilder: (context, i) => _ToolCard(tool: tools[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToolCard extends StatelessWidget {
  const _ToolCard({required this.tool});

  final _Tool tool;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: tool.builder)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: tool.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(tool.icon, color: tool.color, size: 28),
              ),
              const Spacer(),
              Text(tool.title,
                  style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis),
              const SizedBox(height: 4),
              Text(tool.subtitle,
                  style: text.bodySmall
                      ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
      ),
    );
  }
}
