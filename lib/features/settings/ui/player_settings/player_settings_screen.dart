import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/router.dart';
import 'package:storii/app/init.dart';
import 'package:storii/features/settings/logic/settings_index.dart';
import 'package:storii/features/settings/ui/player_settings/audio_buffer_tile.dart';
import 'package:storii/features/settings/ui/player_settings/fade_on_sleep_tile.dart';
import 'package:storii/features/settings/ui/player_settings/interrupt_skip_tile.dart';
import 'package:storii/features/settings/ui/player_settings/miniplayer_subtitle_mode_tile.dart';
import 'package:storii/features/settings/ui/player_settings/os_notification_button_tiles.dart';
import 'package:storii/features/settings/ui/player_settings/play_on_startup_tile.dart';
import 'package:storii/features/settings/ui/player_settings/playback_controls_layout_tile.dart';
import 'package:storii/features/settings/ui/player_settings/player_background_theme_tile.dart';
import 'package:storii/features/settings/ui/player_settings/shake_sleep_tile.dart';
import 'package:storii/features/settings/ui/player_settings/show_cover_tile.dart';
import 'package:storii/features/settings/ui/player_settings/show_seek_buttons_tile.dart';
import 'package:storii/features/settings/ui/player_settings/skip_tiles.dart';
import 'package:storii/features/settings/ui/player_settings/sleep_window_tile.dart';
import 'package:storii/features/settings/ui/player_settings/speed_tile.dart';
import 'package:storii/features/settings/ui/player_settings/sync_interval_tile.dart';
import 'package:storii/features/settings/ui/settings_flash_tile.dart';
import 'package:storii/features/settings/ui/settings_header.dart';
import 'package:storii/features/settings/ui/settings_reset_button.dart';
import 'package:storii/shared/widgets/app_scrollbar.dart';

class PlayerSettingsTile extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      trailing: const Icon(Icons.chevron_right),
      leading: const Icon(Icons.play_circle_outline),
      title: Text(l10n.playerSettings),
      onTap: () {
        context.push(AppRoute.playerSettings.path);
      },
    );
  }
}

class PlayerSettingsScreen extends StatefulWidget {
  final SettingId? targetId;

  const new({super.key, this.targetId});

  @override
  State<PlayerSettingsScreen> createState() => _PlayerSettingsScreenState();
}

class _PlayerSettingsScreenState extends State<PlayerSettingsScreen> {
  final _controller = ScrollController();
  final _targetKey = GlobalKey();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      scrollToTarget(_targetKey);
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(l10n.playerSettings, style: textTheme.titleLarge),
        actions: const [SettingsResetButton(category: .player)],
      ),
      body: AppScrollbar(
        controller: _controller,
        child: SingleChildScrollView(
          controller: _controller,
          child: Column(
            children: [
              SettingsHeader(
                title: l10n.playback,
                children: [
                  FlashTile(
                    isTarget: widget.targetId == .playerSkipForward,
                    targetKey: _targetKey,
                    child: const SkipForwardTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerSkipBackward,
                    targetKey: _targetKey,
                    child: const SkipBackwardTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerInterruptionSkip,
                    targetKey: _targetKey,
                    child: const InterruptSkipTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerSyncInterval,
                    targetKey: _targetKey,
                    child: const SyncIntervalTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerSpeed,
                    targetKey: _targetKey,
                    child: const SpeedTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerAudioBuffer,
                    targetKey: _targetKey,
                    child: const AudioBufferTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerPlayOnStartup,
                    targetKey: _targetKey,
                    child: const PlayOnStartupTile(),
                  ),
                ],
              ),
              SettingsHeader(
                title: l10n.miniPlayer,
                children: [
                  FlashTile(
                    isTarget: widget.targetId == .playerShowSeekButtons,
                    targetKey: _targetKey,
                    child: const ShowSeekButtonsTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerMiniplayerSubtitle,
                    targetKey: _targetKey,
                    child: const MiniplayerSubtitleModeTile(),
                  ),
                ],
              ),
              SettingsHeader(
                title: l10n.fullPlayer,
                children: [
                  FlashTile(
                    isTarget: widget.targetId == .playerBackgroundTheme,
                    targetKey: _targetKey,
                    child: const PlayerBackgroundThemeTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerPlaybackControlsLayout,
                    targetKey: _targetKey,
                    child: const PlaybackControlsLayoutTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerShowCover,
                    targetKey: _targetKey,
                    child: const ShowCoverInFullPlayerTile(),
                  ),
                ],
              ),
              SettingsHeader(
                title: l10n.sleepTimer,
                children: [
                  FlashTile(
                    isTarget: widget.targetId == .playerShakeSleepTimer,
                    targetKey: _targetKey,
                    child: const ShakeSleepTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerSleepWindow,
                    targetKey: _targetKey,
                    child: const SleepWindowTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerShakeSensitivity,
                    targetKey: _targetKey,
                    child: const ShakeSensitivityTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerFadeOnSleep,
                    targetKey: _targetKey,
                    child: const FadeOnSleepTile(),
                  ),
                ],
              ),
              SettingsHeader(
                title: l10n.osNotification,
                children: [
                  FlashTile(
                    isTarget: widget.targetId == .playerOsSeek,
                    targetKey: _targetKey,
                    child: const OsNotificationCanSeekTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerOsSkip,
                    targetKey: _targetKey,
                    child: const OsNotificationCanSkipTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerOsSkipChapter,
                    targetKey: _targetKey,
                    child: const OsNotificationCanSkipChapterTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerOsStop,
                    targetKey: _targetKey,
                    child: const OsNotificationCanStopTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerOsSpeed,
                    targetKey: _targetKey,
                    child: const OsNotificationCanSpeedTile(),
                  ),
                  FlashTile(
                    isTarget: widget.targetId == .playerHardwareClick,
                    targetKey: _targetKey,
                    child: const HardwareClickToSkipChaptersTile(),
                  ),
                ],
              ),
              const SizedBox(height: 200),
            ],
          ),
        ),
      ),
    );
  }
}
