import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/l10n.dart';
import '../core/widgets.dart';

class ScreenTestScreen extends StatelessWidget {
  const ScreenTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.toolScreenTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _TestTile(
            icon: Icons.grid_on_rounded,
            title: l.screenTouchTitle,
            subtitle: l.screenTouchSub,
            onTap: () => Navigator.push(context,
                MaterialPageRoute(fullscreenDialog: true, builder: (_) => const _TouchTestPage())),
          ),
          const SizedBox(height: 12),
          _TestTile(
            icon: Icons.palette_outlined,
            title: l.screenDeadPixelTitle,
            subtitle: l.screenDeadPixelSub,
            onTap: () => Navigator.push(context,
                MaterialPageRoute(fullscreenDialog: true, builder: (_) => const _ColorTestPage())),
          ),
          const SizedBox(height: 12),
          _TestTile(
            icon: Icons.gradient_rounded,
            title: l.screenGradientTitle,
            subtitle: l.screenGradientSub,
            onTap: () => Navigator.push(context,
                MaterialPageRoute(fullscreenDialog: true, builder: (_) => const _GradientPage())),
          ),
          const SizedBox(height: 20),
          InfoBox(text: l.screenInfo),
        ],
      ),
    );
  }
}

class _TestTile extends StatelessWidget {
  const _TestTile(
      {required this.icon, required this.title, required this.subtitle, required this.onTap});

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        leading: Icon(icon, size: 32, color: Theme.of(context).colorScheme.primary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Padding(padding: const EdgeInsets.only(top: 4), child: Text(subtitle)),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

/// Tam ekran sayfalar için ortak sistem arayüzü gizleme.
mixin _Immersive<T extends StatefulWidget> on State<T> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }
}

class _TouchTestPage extends StatefulWidget {
  const _TouchTestPage();

  @override
  State<_TouchTestPage> createState() => _TouchTestPageState();
}

class _TouchTestPageState extends State<_TouchTestPage> with _Immersive {
  static const _cols = 8;
  int _rows = 0;
  final Set<int> _touched = {};
  bool _done = false;

  void _mark(Offset pos, Size size) {
    if (_rows == 0) return;
    final cw = size.width / _cols;
    final ch = size.height / _rows;
    final c = (pos.dx / cw).floor().clamp(0, _cols - 1);
    final r = (pos.dy / ch).floor().clamp(0, _rows - 1);
    if (_touched.add(r * _cols + c)) {
      setState(() {});
      if (_touched.length == _rows * _cols && !_done) {
        _done = true;
        HapticFeedback.mediumImpact();
        _showDone();
      }
    }
  }

  Future<void> _showDone() async {
    final l = context.l10n;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.check_circle, color: Colors.green, size: 40),
        title: Text(l.touchDoneTitle),
        content: Text(l.touchDoneBody),
        actions: [
          FilledButton(onPressed: () => Navigator.pop(ctx), child: Text(l.ok)),
        ],
      ),
    );
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: LayoutBuilder(builder: (context, box) {
        final size = box.biggest;
        _rows = (size.height / (size.width / _cols)).round();
        final total = _rows * _cols;
        return Listener(
          onPointerDown: (e) => _mark(e.localPosition, size),
          onPointerMove: (e) => _mark(e.localPosition, size),
          child: Stack(children: [
            CustomPaint(size: size, painter: _GridPainter(_cols, _rows, _touched)),
            Positioned(
              top: 12,
              right: 12,
              child: IconButton.filledTonal(
                  onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
            ),
            Positioned(
              top: 20,
              left: 16,
              child: IgnorePointer(
                child: Text('${_touched.length} / $total',
                    style: const TextStyle(color: Colors.white70, fontSize: 16)),
              ),
            ),
          ]),
        );
      }),
    );
  }
}

class _GridPainter extends CustomPainter {
  _GridPainter(this.cols, this.rows, this.touched) : version = touched.length;

  final int cols;
  final int rows;
  final Set<int> touched;
  final int version;

  @override
  void paint(Canvas canvas, Size size) {
    final cw = size.width / cols;
    final ch = size.height / rows;
    final fill = Paint()..color = const Color(0xFF2EBD6B);
    final line = Paint()
      ..color = Colors.white24
      ..style = PaintingStyle.stroke;
    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        final rect = Rect.fromLTWH(c * cw, r * ch, cw, ch);
        if (touched.contains(r * cols + c)) canvas.drawRect(rect, fill);
        canvas.drawRect(rect, line);
      }
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) => old.version != version || old.rows != rows;
}

class _ColorTestPage extends StatefulWidget {
  const _ColorTestPage();

  @override
  State<_ColorTestPage> createState() => _ColorTestPageState();
}

class _ColorTestPageState extends State<_ColorTestPage> with _Immersive {
  static const _colors = <Color>[
    Colors.black,
    Colors.white,
    Color(0xFFFF0000),
    Color(0xFF00FF00),
    Color(0xFF0000FF),
    Color(0xFF808080),
  ];

  String _name(AppLocalizations l, int i) =>
      [l.colorBlack, l.colorWhite, l.colorRed, l.colorGreen, l.colorBlue, l.colorGray][i];
  int _i = 0;
  bool _showLabel = true;

  void _next() {
    if (_i == _colors.length - 1) {
      Navigator.pop(context);
      return;
    }
    setState(() {
      _i++;
      _showLabel = true;
    });
    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) setState(() => _showLabel = false);
    });
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) setState(() => _showLabel = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = _colors[_i];
    final name = _name(context.l10n, _i);
    final onColor = color.computeLuminance() > 0.5 ? Colors.black : Colors.white;
    return GestureDetector(
      onTap: _next,
      child: ColoredBox(
        color: color,
        child: Center(
          child: AnimatedOpacity(
            opacity: _showLabel ? 1 : 0,
            duration: const Duration(milliseconds: 300),
            child: Text('$name  (${_i + 1}/${_colors.length})',
                style: TextStyle(color: onColor, fontSize: 20, decoration: TextDecoration.none)),
          ),
        ),
      ),
    );
  }
}

class _GradientPage extends StatefulWidget {
  const _GradientPage();

  @override
  State<_GradientPage> createState() => _GradientPageState();
}

class _GradientPageState extends State<_GradientPage> with _Immersive {
  static const _gradients = [
    [Colors.black, Colors.white],
    [Colors.black, Color(0xFFFF0000)],
    [Colors.black, Color(0xFF00FF00)],
    [Colors.black, Color(0xFF0000FF)],
  ];
  int _i = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _i == _gradients.length - 1
          ? Navigator.pop(context)
          : setState(() => _i++),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: _gradients[_i],
          ),
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}
