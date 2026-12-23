/// Stubbed game stream receiver: `flutter_webrtc` and game streaming are stripped in this fork.
library;

import 'package:flutter/foundation.dart';
import 'package:fushi/src/sync/game_stream_client.dart';
import 'package:fushi_engine/sync/game_stream/game_stream_protocol.dart';

enum GameStreamReceiverState {
  idle,
  connecting,
  connected,
  reconnecting,
  failed,
  closed,
}

class FushiGameStreamReceiver extends ChangeNotifier {
  FushiGameStreamReceiver({
    required FushiGameStreamClient client,
    void Function(GameStreamTextEvent event)? onTextEvent,
    void Function(GameStreamInputAck ack)? onInputAck,
  });

  GameStreamReceiverState get state => GameStreamReceiverState.closed;
  String? get error => 'Game streaming is stripped in this fork.';

  Future<void> connect({
    required String sessionId,
    required String clientId,
    GameStreamVideoSettings settings = const GameStreamVideoSettings(),
  }) async {
    throw UnsupportedError('Game streaming is stripped in this fork.');
  }

  Future<GameStreamInputAck?> sendInput(GameStreamInputEvent event) async =>
      null;

  Future<void> disconnect() async {}

  Future<void> close() async {}
}
