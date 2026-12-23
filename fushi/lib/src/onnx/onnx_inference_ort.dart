/// Stubbed mobile ONNX session factory for this stripped fork.
///
/// `flutter_onnxruntime` (and its Android/iOS native runtime) was removed to
/// shrink the APK and drop unused ASR/manga-OCR overhead. Callers still compile
/// cleanly; `createSession` throws [UnsupportedError].
library;

import 'package:fushi_asr_core/asr_core.dart' hide kOnnxLogName;
import 'package:fushi_asr_onnx_ffi/asr_onnx_ffi.dart'
    show OnnxSessionInputResolver;

const String kOnnxLogName = 'fushi.onnx';

class OrtOnnxSessionFactory implements OnnxSessionFactory {
  OrtOnnxSessionFactory({
    Object? runtime,
    OnnxSessionInputResolver? resolveInputs,
    this.logName = kOnnxLogName,
  });

  final String logName;

  @override
  Future<int?> deviceMemoryBudgetBytes() async => null;

  @override
  Future<Set<OnnxExecutionProvider>> availableAcceleratedProviders() async =>
      const <OnnxExecutionProvider>{};

  @override
  Future<OnnxSession> createSession(
    String modelPath, {
    required List<OnnxExecutionProvider> providers,
    void Function(OnnxProviderResolution resolution)? onProviderResolved,
    int? intraOpNumThreads,
    Map<String, int>? freeDimensionOverrides,
  }) async {
    throw UnsupportedError(
      'flutter_onnxruntime was removed in this stripped fork',
    );
  }
}
