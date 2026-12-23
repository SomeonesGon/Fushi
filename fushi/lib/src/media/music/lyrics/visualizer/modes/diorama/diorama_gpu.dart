/// Stubbed Diorama GPU renderer: `flutter_gpu` is stripped in this fork.
library;

import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:fushi/src/media/music/lyrics/visualizer/modes/diorama/diorama_camera_rig.dart';
import 'package:fushi/src/media/music/lyrics/visualizer/modes/diorama/diorama_render_frame.dart';

const String dioramaShaderBundleAsset =
    'build/shaderbundles/diorama.shaderbundle';

const double dioramaGpuFar = 200;

class DioramaGpuPipelines {
  const DioramaGpuPipelines._();
}

abstract final class DioramaGpu {
  static DioramaGpuPipelines? get pipelines => null;
  static bool get resolved => true;
  static Future<DioramaGpuPipelines?> load() async => null;
  static void debugReset() {}
}

void dioramaGpuWriteView(Float32List m, int o, DioramaCamera c) {}
void dioramaGpuWriteProjection(Float32List m, int o, DioramaCamera c) {}

class DioramaGpuRenderer {
  DioramaGpuRenderer(DioramaGpuPipelines _);

  void dispose() {}
  ui.Image? render(DioramaRenderFrame f, int w, int h) => null;
}
