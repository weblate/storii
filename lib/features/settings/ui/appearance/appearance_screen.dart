import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/router.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/settings/logic/settings_index.dart';
import 'package:storii/features/settings/ui/appearance/app_color_tile.dart';
import 'package:storii/features/settings/ui/appearance/app_progress_color_tile.dart';
import 'package:storii/features/settings/ui/appearance/binary_bytes_tile.dart';
import 'package:storii/features/settings/ui/appearance/datetime_format_tile.dart';
import 'package:storii/features/settings/ui/appearance/font_family.dart';
import 'package:storii/features/settings/ui/appearance/font_scale.dart';
import 'package:storii/features/settings/ui/appearance/marquee_speed_tile.dart';
import 'package:storii/features/settings/ui/appearance/system_theme_tile.dart';
import 'package:storii/features/settings/ui/settings_flash_tile.dart';
import 'package:storii/features/settings/ui/settings_header.dart';
import 'package:storii/features/settings/ui/settings_reset_button.dart';

class AppearanceTile extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final subtitle = switch (themeMode) {
      .system => l10n.system,
      .light => l10n.light,
      .dark => l10n.dark,
    };

    return ListTile(
      trailing: const Icon(Icons.chevron_right),
      leading: const Icon(Icons.settings_brightness_outlined),
      title: Text(l10n.appearance),
      subtitle: Text(subtitle),
      onTap: () {
        context.push(AppRoute.appearanceSettings.path);
      },
    );
  }
}

class AppearanceScreen extends ConsumerStatefulWidget {
  final SettingId? targetId;

  const new({super.key, this.targetId});

  @override
  ConsumerState<AppearanceScreen> createState() => _AppearanceScreenState();
}

class _AppearanceScreenState extends ConsumerState<AppearanceScreen> {
  final _targetKey = GlobalKey();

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
    final themeMode = ref.watch(themeModeProvider);
    final isPureBlack = ref.watch(usePureBlackProvider);
    final notifier = ref.read(appSettingsProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(
          l10n.appearance,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [SettingsResetButton(category: .appearance)],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SettingsHeader(
              title: l10n.theme,
              children: [
                FlashTile(
                  isTarget: widget.targetId == .appearanceThemeMode,
                  targetKey: _targetKey,
                  child: Padding(
                    padding: const .symmetric(horizontal: 16),
                    child: SegmentedButton<ThemeMode>(
                      segments: [
                        ButtonSegment(
                          value: .system,
                          icon: const Icon(Icons.settings_brightness),
                          label: Text(l10n.system),
                        ),
                        ButtonSegment(
                          value: .light,
                          icon: const Icon(Icons.light_mode),
                          label: Text(l10n.light),
                        ),
                        ButtonSegment(
                          value: .dark,
                          icon: const Icon(Icons.dark_mode),
                          label: Text(l10n.dark),
                        ),
                      ],
                      selected: {themeMode},
                      onSelectionChanged: (mode) {
                        notifier.setThemeMode(mode.first);
                      },
                    ),
                  ),
                ),
                FlashTile(
                  isTarget: widget.targetId == .appearancePureBlack,
                  targetKey: _targetKey,
                  child: SwitchListTile(
                    title: Text(l10n.pureBlack),
                    subtitle: Text(l10n.pureBlackSubtitle),
                    value: isPureBlack,
                    onChanged: notifier.setUsePureBlack,
                  ),
                ),
                FlashTile(
                  isTarget: widget.targetId == .appearanceNowPlayingTheme,
                  targetKey: _targetKey,
                  child: SwitchListTile(
                    title: Text(l10n.nowPlayingTheme),
                    subtitle: Text(l10n.nowPlayingThemeSubtitle),
                    value: ref.watch(useNowPlayingThemeProvider),
                    onChanged: (value) {
                      ref
                          .read(userSettingsProvider.notifier)
                          .setUseNowPlayingTheme(value);
                    },
                  ),
                ),
                FlashTile(
                  isTarget: widget.targetId == .appearanceAppColor,
                  targetKey: _targetKey,
                  child: const AppColorTile(),
                ),
                FlashTile(
                  isTarget: widget.targetId == .appearanceCompletedColor,
                  targetKey: _targetKey,
                  child: const AppProgressColorTile(isCompleted: true),
                ),
                FlashTile(
                  isTarget: widget.targetId == .appearanceInProgressColor,
                  targetKey: _targetKey,
                  child: const AppProgressColorTile(isCompleted: false),
                ),
                FlashTile(
                  isTarget: widget.targetId == .appearanceSystemTheme,
                  targetKey: _targetKey,
                  child: const SystemThemeTile(),
                ),
              ],
            ),
            SettingsHeader(
              title: l10n.display,
              children: [
                FlashTile(
                  isTarget: widget.targetId == .appearanceFontFamily,
                  targetKey: _targetKey,
                  child: const FontFamilyTile(),
                ),
                FlashTile(
                  isTarget: widget.targetId == .appearanceFontScale,
                  targetKey: _targetKey,
                  child: const FontScaleTile(),
                ),
                FlashTile(
                  isTarget: widget.targetId == .appearanceDateFormat,
                  targetKey: _targetKey,
                  child: const DateTimeFormatTile(),
                ),
                FlashTile(
                  isTarget: widget.targetId == .appearanceMarqueeSpeed,
                  targetKey: _targetKey,
                  child: const MarqueeSpeedTile(),
                ),
                FlashTile(
                  isTarget: widget.targetId == .appearanceBinaryBytes,
                  targetKey: _targetKey,
                  child: const BinaryBytesTile(),
                ),
              ],
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
