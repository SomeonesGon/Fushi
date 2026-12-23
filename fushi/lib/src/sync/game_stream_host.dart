/// Stubbed game stream host: `flutter_webrtc` and game streaming are stripped in this fork.
library;

import 'package:flutter/foundation.dart';
import 'package:fushi_engine/sync/game_stream/game_stream_protocol.dart';
import 'package:fushi_engine/sync/game_stream/game_stream_service.dart';

typedef GameStreamHostInput = Future<void> Function(GameStreamInputEvent event);

class FushiGameStreamHost extends ChangeNotifier {
  FushiGameStreamHost({
    required this.service,
    this.onInput,
    @visibleForTesting Duration Function()? monotonicClock,
  });

  final FushiRemoteGameStreamService service;
  final GameStreamHostInput? onInput;

  bool get started => false;
  bool get connected => false;
  bool get isActive => false;
  GameStreamSession? get session => service.session;
  String? get error => null;

  Future<GameStreamSession> start({
    required int hwnd,
    GameStreamVideoSettings settings = const GameStreamVideoSettings(),
    String? gameId,
    String? gameTitle,
    String? launchId,
  }) async {
    throw UnsupportedError('Game streaming is stripped in this fork.');
  }

  Future<void> applySettings(GameStreamVideoSettings settings) async {}

  Future<void> stop({String reason = 'stopped'}) async {}
}
