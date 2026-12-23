import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/models/enums.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/player/logic/audio_providers.dart';
import 'package:storii/features/player/logic/player_cover_geometry.dart';
import 'package:storii/features/player/logic/player_providers.dart';
import 'package:storii/features/player/logic/session_notifier.dart';
import 'package:storii/features/player/ui/book_slider.dart';
import 'package:storii/features/player/ui/button_layout_big.dart';
import 'package:storii/features/player/ui/button_layout_compact.dart';
import 'package:storii/features/player/ui/button_layout_default.dart';
import 'package:storii/features/player/ui/full_player_actions.dart';
import 'package:storii/features/player/ui/more_actions_sheet.dart';
import 'package:storii/features/player/ui/progress_label.dart';

class FullPlayer extends ConsumerWidget {
  const new({super.key, required this.expandFactor});

  final double expandFactor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSessionActive = ref.watch(sessionProvider.select((s) => s != null));
    if (!isSessionActive) return const SizedBox.shrink();

    final showCoverInFullPlayer = ref.watch(showCoverInFullPlayerProvider);
    final screen = MediaQuery.sizeOf(context);
    final isLandscape = screen.width > screen.height;
    final topInset = isLandscape
        ? statusBarHeight(context)
        : fullPlayerTopInset(context);
    final (:left, :size, :top) = playerCoverGeometry(
      screenWidth: screen.width,
      screenHeight: screen.height,
      expandFactor: expandFactor,
      topInset: topInset,
    );

    if (isLandscape) {
      final statusBar = statusBarHeight(context);
      return Row(
        children: [
          const _PlayerHeader(isVertical: true),
          Expanded(
            child: Padding(
              padding: .only(
                left: showCoverInFullPlayer ? size : 0,
                top: statusBar,
              ),
              child: const _PlayerBody(),
            ),
          ),
        ],
      );
    }

    return Column(
      mainAxisAlignment: showCoverInFullPlayer ? .start : .center,
      children: [
        const _PlayerHeader(),
        SizedBox(
          height: showCoverInFullPlayer ? size + playerCoverContentGap : 0,
        ),
        const Expanded(child: _PlayerBody()),
      ],
    );
  }
}

class _PlayerBody extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);
    if (session == null) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final currentChapter = ref.watch(currentChapterProvider).value;
    final layout = ref.watch(playbackControlsLayoutProvider);
    final title = currentChapter?.title ?? session.displayTitle ?? l10n.noTitle;

    return Column(
      mainAxisAlignment: .spaceEvenly,
      children: [
        Padding(
          padding: const .symmetric(horizontal: 24),
          child: Text(
            title,
            textAlign: .center,
            maxLines: 2,
            overflow: .ellipsis,
            style: theme.textTheme.titleLarge?.copyWith(fontSize: 22),
          ),
        ),
        const Padding(padding: .symmetric(horizontal: 24), child: BookSlider()),
        Directionality(
          textDirection: .ltr,
          child: switch (layout) {
            .defaultLayout => const ButtonLayoutDefault(),
            .compact => const ButtonLayoutCompact(),
            .big => const ButtonLayoutBig(),
          },
        ),
        if (layout != .big) FullPlayerActionsWidget(session),
        SizedBox(height: MediaQuery.paddingOf(context).bottom),
      ],
    );
  }
}

double fullPlayerTopInset(BuildContext context) =>
    fullPlayerHeaderHeight + statusBarHeight(context);

double statusBarHeight(BuildContext context) =>
    MediaQueryData.fromView(View.of(context)).padding.top;

class _PlayerHeader extends ConsumerWidget {
  const new({this.isVertical = false});
  final bool isVertical;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);
    final globalPosition =
        ref.watch(globalPositionProvider).value ?? Duration.zero;
    final localSpeed = ref.watch(localSpeedProvider);
    final scaleTimeBySpeed = ref.watch(scaleTimeBySpeedProvider);
    final layout = ref.watch(playbackControlsLayoutProvider);

    Duration scale(Duration d) => scaleTimeBySpeed
        ? Duration(microseconds: (d.inMicroseconds / localSpeed).round())
        : d;

    final totalDuration = session?.duration ?? Duration.zero;
    final remaining = scale(totalDuration - globalPosition);

    final pinned = ref.watch(pinnedPlayerActionsProvider);
    final actionsRemaining = FullPlayerActions.values
        .where((a) => !pinned.contains(a))
        .toList();

    final progressLabel = ProgressLabel(
      currentPosition: globalPosition,
      totalDuration: totalDuration,
      remaining: remaining,
    );

    final collapseButton = IconButton(
      tooltip: l10n.collapse,
      onPressed: () => ref.read(playerModeProvider.notifier).toMini(),
      icon: const Icon(Icons.keyboard_arrow_down),
    );

    final label = isVertical
        ? RotatedBox(
            quarterTurns: 3,
            child: FittedBox(fit: .scaleDown, child: progressLabel),
          )
        : progressLabel;

    return SizedBox(
      width: isVertical ? fullPlayerHeaderHeight : null,
      height: isVertical ? null : fullPlayerTopInset(context),
      child: Padding(
        padding: .only(top: statusBarHeight(context)),
        child: Stack(
          children: [
            Positioned.fill(child: Center(child: label)),
            Align(
              alignment: isVertical ? .topCenter : .centerLeft,
              child: collapseButton,
            ),
            if (layout != .big)
              Align(
                alignment: isVertical ? .bottomCenter : .centerRight,
                child: IconButton(
                  tooltip: l10n.more,
                  onPressed: () {
                    final s = session;
                    if (s == null) return;
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: .vertical(top: .circular(kRadiusXl)),
                      ),
                      useSafeArea: true,
                      isScrollControlled: true,
                      builder: (context) => MoreActionsSheet(
                        remaining: actionsRemaining,
                        session: s,
                      ),
                    );
                  },
                  icon: const Icon(Icons.more_horiz),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
