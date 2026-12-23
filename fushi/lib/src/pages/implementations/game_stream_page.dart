/// Stubbed game stream page: `flutter_webrtc` and game streaming are stripped in this fork.
library;

import 'package:material_ui/material_ui.dart';
import 'package:fushi/src/models/game_stream_button_profile.dart';
import 'package:fushi/src/models/game_stream_lookup_layout.dart';
import 'package:fushi/src/second_screen/game_stream_panel_host.dart';
import 'package:fushi/src/second_screen/input/controller_lookup_mode.dart';
import 'package:fushi/src/sync/game_stream_client.dart';
import 'package:fushi/src/sync/game_stream_receiver.dart';
import 'package:fushi_engine/sync/game_stream/game_stream_protocol.dart';

String gameStreamMineMessage(GameStreamMineResult? result) =>
    'Game streaming is disabled in this fork.';

class GameStreamPage extends StatelessWidget {
  const GameStreamPage({
    required this.sessionId,
    required this.clientId,
    required this.inputComposer,
    this.lookupController,
    this.receiver,
    this.videoPlaceholder,
    this.session,
    this.settings = const GameStreamVideoSettings(),
    this.onSettingsChanged,
    this.lookupLayout = const GameStreamLookupLayout(),
    this.onLookupLayoutChanged,
    this.buttonProfile = const GameStreamButtonProfile(),
    this.onButtonProfileChanged,
    this.companionDisplay,
    this.secondScreen = GameStreamSecondScreen.auto,
    this.onSecondScreenChanged,
    ControllerLookupMode? controllerLookupMode,
    super.key,
  });

  final String sessionId;
  final String clientId;
  final GameStreamInputComposer inputComposer;
  final GameStreamLookupController? lookupController;
  final FushiGameStreamReceiver? receiver;
  final Widget? videoPlaceholder;
  final GameStreamSession? session;
  final GameStreamVideoSettings settings;
  final ValueChanged<GameStreamVideoSettings>? onSettingsChanged;
  final GameStreamLookupLayout lookupLayout;
  final ValueChanged<GameStreamLookupLayout>? onLookupLayoutChanged;
  final GameStreamButtonProfile buttonProfile;
  final ValueChanged<GameStreamButtonProfile>? onButtonProfileChanged;
  final GameStreamPanelHost? companionDisplay;
  final GameStreamSecondScreen secondScreen;
  final ValueChanged<GameStreamSecondScreen>? onSecondScreenChanged;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
