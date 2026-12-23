/// Stubbed mobile FFmpeg backend: `ffmpeg_kit_next_flutter` is stripped in this fork.
library;

import 'package:fushi_engine/media/video/ffmpeg_backend.dart';
import 'package:fushi_engine/media/video/ffmpeg_watched_run.dart';

class KitFfmpegBackend implements FfmpegBackend, FfmpegWatchedRunner {
  const KitFfmpegBackend();

  static const FfmpegRunResult _disabled = FfmpegRunResult(
    returnCode: 1,
    output: 'ffmpeg_kit_next_flutter is disabled in this stripped fork.',
    executable: 'ffmpeg-kit',
  );

  @override
  Future<FfmpegRunResult> runWatched(
    List<String> args,
    FfmpegWatch watch,
  ) async => _disabled;

  @override
  Future<FfmpegRunResult> run(List<String> args, Duration timeout) async =>
      _disabled;

  @override
  Future<FfmpegRunResult> runQuery(List<String> args, Duration timeout) async =>
      _disabled;

  @override
  Future<FfmpegRunResult> runProbe(List<String> args, Duration timeout) async =>
      _disabled;
}
