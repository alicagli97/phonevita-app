import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

import '../core/l10n.dart';
import '../core/widgets.dart';

class CameraTestScreen extends StatefulWidget {
  const CameraTestScreen({super.key});

  @override
  State<CameraTestScreen> createState() => _CameraTestScreenState();
}

class _CameraTestScreenState extends State<CameraTestScreen> with WidgetsBindingObserver {
  List<CameraDescription> _cameras = [];
  CameraController? _controller;
  int _index = 0;
  String? _error;
  bool _torch = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _init();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;
    if (state == AppLifecycleState.inactive) {
      c.dispose();
      _controller = null;
    } else if (state == AppLifecycleState.resumed) {
      _open(_index);
    }
  }

  Future<void> _init() async {
    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        if (mounted) setState(() => _error = context.l10n.cameraNotFound);
        return;
      }
      await _open(0);
    } on CameraException catch (e) {
      if (mounted) setState(() => _error = _describe(e));
    }
  }

  Future<void> _open(int index) async {
    final old = _controller;
    _controller = null;
    setState(() {});
    await old?.dispose();

    final c = CameraController(_cameras[index], ResolutionPreset.high, enableAudio: false);
    try {
      await c.initialize();
      if (!mounted) {
        await c.dispose();
        return;
      }
      setState(() {
        _controller = c;
        _index = index;
        _torch = false;
        _error = null;
      });
    } on CameraException catch (e) {
      await c.dispose();
      if (mounted) setState(() => _error = _describe(e));
    }
  }

  String _describe(CameraException e) {
    final l = context.l10n;
    if (e.code.contains('AccessDenied') || e.code.contains('Permission')) {
      return l.cameraPermissionDenied;
    }
    return l.cameraOpenError(e.description ?? e.code);
  }

  String _label(CameraDescription d) => switch (d.lensDirection) {
        CameraLensDirection.front => context.l10n.cameraFront,
        CameraLensDirection.back => context.l10n.cameraBack,
        CameraLensDirection.external => context.l10n.cameraExternal,
      };

  Future<void> _toggleTorch() async {
    final c = _controller;
    if (c == null) return;
    try {
      await c.setFlashMode(_torch ? FlashMode.off : FlashMode.torch);
      setState(() => _torch = !_torch);
    } on CameraException {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.cameraNoFlash)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller;
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.toolCameraTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AspectRatio(
              aspectRatio: 3 / 4,
              child: ColoredBox(
                color: Colors.black,
                child: _error != null
                    ? Center(
                        child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(_error!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white)),
                      ))
                    : (c == null || !c.value.isInitialized)
                        ? const Center(child: CircularProgressIndicator())
                        : FittedBox(
                            fit: BoxFit.cover,
                            child: SizedBox(
                              width: c.value.previewSize?.height ?? 300,
                              height: c.value.previewSize?.width ?? 400,
                              child: CameraPreview(c),
                            ),
                          ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (_cameras.length > 1)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var i = 0; i < _cameras.length; i++)
                  ChoiceChip(
                    label: Text('${_label(_cameras[i])}${_cameras.length > 2 ? ' ${i + 1}' : ''}'),
                    selected: _index == i,
                    onSelected: (_) => _open(i),
                  ),
              ],
            ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: c == null ? null : _toggleTorch,
            icon: Icon(_torch ? Icons.flash_off_rounded : Icons.flash_on_rounded),
            label: Text(_torch ? l.flashOff : l.flashTest),
          ),
          const SizedBox(height: 20),
          InfoBox(icon: Icons.cleaning_services_outlined, text: l.cameraInfo),
        ],
      ),
    );
  }
}
