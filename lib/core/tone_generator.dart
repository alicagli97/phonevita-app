import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

/// Cihazda PCM WAV ses dosyası üretir. Hazır ses dosyası taşımaya gerek kalmaz.
class ToneGenerator {
  static const int sampleRate = 44100;

  /// Sabit frekanslı sinüs. Döngüde (loop) kesintisiz çalması için süre,
  /// tam sayıda dalga içerecek şekilde yuvarlanır.
  static Future<File> sine({
    required double frequency,
    double seconds = 2,
    double volume = 1.0,
  }) {
    final cycles = (frequency * seconds).roundToDouble();
    final exactSeconds = cycles / frequency;
    final count = (exactSeconds * sampleRate).round();
    final samples = Float64List(count);
    for (var i = 0; i < count; i++) {
      samples[i] = math.sin(2 * math.pi * frequency * i / sampleRate) * volume;
    }
    return _write('sine_${frequency.toStringAsFixed(0)}.wav', samples);
  }

  /// [from] Hz'den [to] Hz'e logaritmik frekans taraması, sonra geri döner.
  /// Döngüde başa sardığında frekans atlamaz.
  static Future<File> sweep({
    required double from,
    required double to,
    double seconds = 6,
    double volume = 1.0,
  }) {
    final count = (seconds * sampleRate).round();
    final half = count ~/ 2;
    final samples = Float64List(count);
    var phase = 0.0;
    final ratio = to / from;
    for (var i = 0; i < count; i++) {
      final t = i < half ? i / half : (count - i) / (count - half);
      final f = from * math.pow(ratio, t);
      phase += 2 * math.pi * f / sampleRate;
      samples[i] = math.sin(phase) * volume;
    }
    return _write(
        'sweep_${from.toStringAsFixed(0)}_${to.toStringAsFixed(0)}.wav', samples);
  }

  /// Darbeli (açık/kapalı) ton: şarj portu ve titreşimli temizlik modu için.
  static Future<File> pulse({
    required double frequency,
    double onSeconds = 0.4,
    double offSeconds = 0.2,
    double volume = 1.0,
  }) {
    final on = (onSeconds * sampleRate).round();
    final off = (offSeconds * sampleRate).round();
    final samples = Float64List(on + off);
    const fade = 400; // tık sesini önlemek için kısa yumuşatma
    for (var i = 0; i < on; i++) {
      var env = 1.0;
      if (i < fade) env = i / fade;
      if (i > on - fade) env = (on - i) / fade;
      samples[i] = math.sin(2 * math.pi * frequency * i / sampleRate) * volume * env;
    }
    return _write('pulse_${frequency.toStringAsFixed(0)}.wav', samples);
  }

  static Future<File> _write(String name, Float64List samples) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$name');
    if (await file.exists()) return file;

    final dataLength = samples.length * 2;
    final bytes = ByteData(44 + dataLength);
    void ascii(int offset, String s) {
      for (var i = 0; i < s.length; i++) {
        bytes.setUint8(offset + i, s.codeUnitAt(i));
      }
    }

    ascii(0, 'RIFF');
    bytes.setUint32(4, 36 + dataLength, Endian.little);
    ascii(8, 'WAVE');
    ascii(12, 'fmt ');
    bytes.setUint32(16, 16, Endian.little); // fmt bölüm boyutu
    bytes.setUint16(20, 1, Endian.little); // PCM
    bytes.setUint16(22, 1, Endian.little); // mono
    bytes.setUint32(24, sampleRate, Endian.little);
    bytes.setUint32(28, sampleRate * 2, Endian.little); // byte rate
    bytes.setUint16(32, 2, Endian.little); // block align
    bytes.setUint16(34, 16, Endian.little); // bit derinliği
    ascii(36, 'data');
    bytes.setUint32(40, dataLength, Endian.little);
    for (var i = 0; i < samples.length; i++) {
      final v = (samples[i].clamp(-1.0, 1.0) * 32767).round();
      bytes.setInt16(44 + i * 2, v, Endian.little);
    }
    await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
    return file;
  }
}
