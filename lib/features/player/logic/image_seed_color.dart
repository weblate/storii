import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:storii/features/settings/logic/app_cache.dart';

part 'image_seed_color.g.dart';

@riverpod
Future<Color?> imageSeedColor(Ref ref, String coverUrl) async {
  final bytes = await AppImageCacheManager.instance.getCachedBytes(coverUrl);
  if (bytes == null) return null;
  return extractSeedColor(bytes);
}

const _maxSide = 128;
const _maxColors = 128;
const _minAlpha = 125;

Future<Color?> extractSeedColor(Uint8List encoded) async {
  final pixels = await _samplePixels(encoded);
  if (pixels.isEmpty) return null;
  final argb = await compute(_quantizeAndScore, pixels);
  return argb == null ? null : Color(argb);
}

Future<Int32List> _samplePixels(Uint8List encoded) async {
  final buffer = await ImmutableBuffer.fromUint8List(encoded);
  final codec = await instantiateImageCodecWithSize(
    buffer,
    getTargetSize: (w, h) {
      if (math.max(w, h) <= _maxSide) return const TargetImageSize();
      return w >= h
          ? const TargetImageSize(width: _maxSide)
          : const TargetImageSize(height: _maxSide);
    },
  );

  Image? image;
  try {
    image = (await codec.getNextFrame()).image;

    final data = await image.toByteData(format: .rawStraightRgba);
    if (data == null) throw StateError('Cannot read cover pixels');
    final rgba = data.buffer.asUint8List(
      data.offsetInBytes,
      data.lengthInBytes,
    );

    final out = Int32List(rgba.length ~/ 4);
    var n = 0;
    for (var i = 0; i + 3 < rgba.length; i += 4) {
      if (rgba[i + 3] < _minAlpha) continue;
      out[n++] =
          0xFF000000 | (rgba[i] << 16) | (rgba[i + 1] << 8) | rgba[i + 2];
    }
    return Int32List.sublistView(out, 0, n);
  } finally {
    image?.dispose();
    codec.dispose();
  }
}

Future<int?> _quantizeAndScore(Int32List pixels) async {
  final result = await QuantizerCelebi().quantize(
    pixels.map((p) => p & 0xFFFFFFFF),
    _maxColors,
  );
  final best = Score.score(
    result.colorToCount,
    desired: 1,
    fallbackColorARGB: 0,
  ).first;
  return best == 0 ? null : best;
}
