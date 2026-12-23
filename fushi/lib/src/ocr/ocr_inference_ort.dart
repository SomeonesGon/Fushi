/// Stubbed mobile OCR session factory for this stripped fork.
///
/// `flutter_onnxruntime` was removed to shrink the APK and drop unused manga
/// OCR / ASR overhead.
library;

import 'dart:developer' as developer;

import 'package:flutter/services.dart'
    show BackgroundIsolateBinaryMessenger, RootIsolateToken;
import 'package:fushi_engine/ocr/ocr_inference.dart';
export 'package:fushi_engine/ocr/ocr_inference.dart'
    show
        createOcrSessionWithProviderFallback,
        isLocalOnnxRuntimeAvailable,
        kOcrLogName,
        resolveOcrSessionInputs;
import 'package:fushi/src/onnx/onnx_backend.dart';
import 'package:fushi/src/onnx/onnx_inference_ort.dart';

Map<String, OcrTensor> _resolveOcrInputs(
  Map<String, OcrTensor> inputs,
  List<String> sessionInputNames,
) {
  return resolveOcrSessionInputs(
    inputs: inputs,
    sessionInputNames: sessionInputNames,
  );
}

class OrtOcrSessionFactory extends OrtOnnxSessionFactory {
  OrtOcrSessionFactory({Object? runtime})
    : super(
        runtime: runtime,
        resolveInputs: _resolveOcrInputs,
        logName: kOcrLogName,
      );
}

OcrSessionFactory buildAppOcrFactory() => buildAppOnnxSessionFactory(
  logName: kOcrLogName,
  resolveInputs: _resolveOcrInputs,
);

void fushiOcrIsolateBootstrap(Object? token) {
  if (token is RootIsolateToken) {
    BackgroundIsolateBinaryMessenger.ensureInitialized(token);
    return;
  }
  developer.log(
    'manga OCR volume job started without a RootIsolateToken; '
    'ORT MethodChannel calls from this isolate will fail',
    name: kOcrLogName,
  );
}
