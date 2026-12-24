import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/api/abs/abs_api.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/player/logic/audio_providers.dart';
import 'package:storii/features/player/logic/player_cover_geometry.dart';
import 'package:storii/features/player/logic/session_notifier.dart';
import 'package:storii/features/player/ui/book_slider.dart';
import 'package:storii/features/player/ui/button_layout_big.dart';
import 'package:storii/features/player/ui/button_layout_compact.dart';
import 'package:storii/features/player/ui/button_layout_default.dart';
import 'package:storii/features/player/ui/full_player_actions.dart';
import 'package:storii/features/player/ui/full_player_widgets.dart';

class FullPlayer extends ConsumerWidget {
  const new({super.key, required this.expandFactor});

  final double expandFactor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);
    if (session == null) return const SizedBox.shrink();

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
          PlayerHeader(session, isVertical: true),
          Expanded(
            child: Padding(
              padding: .only(
                left: showCoverInFullPlayer ? size : 0,
                top: statusBar,
              ),
              child: _PlayerBody(session),
            ),
          ),
        ],
      );
    }

    return Column(
      mainAxisAlignment: showCoverInFullPlayer ? .start : .center,
      children: [
        PlayerHeader(session),
        SizedBox(height: showCoverInFullPlayer ? size : 0),
        Expanded(child: _PlayerBody(session)),
      ],
    );
  }
}

class _PlayerBody extends ConsumerWidget {
  const new(this.session);

  final PlaybackSession session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final layout = ref.watch(playbackControlsLayoutProvider);
    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            physics: const ClampingScrollPhysics(),
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  children: [
                    const Spacer(),
                    _PlayerTitle(session),
                    const Spacer(),
                    const Padding(
                      padding: .symmetric(horizontal: 24),
                      child: BookSlider(),
                    ),
                    const Spacer(),
                    Directionality(
                      textDirection: .ltr,
                      child: switch (layout) {
                        .defaultLayout => const ButtonLayoutDefault(),
                        .compact => const ButtonLayoutCompact(),
                        .big => const ButtonLayoutBig(),
                      },
                    ),
                    const Spacer(flex: 2),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: .only(
            bottom: MediaQuery.paddingOf(context).bottom + 12,
            top: 12,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface.withValues(alpha: 0.6),
            borderRadius: const .only(
              topLeft: .circular(kRadiusXl),
              topRight: .circular(kRadiusXl),
            ),
          ),
          child: FullPlayerActionsWidget(session),
        ),
      ],
    );
  }
}

class _PlayerTitle extends ConsumerWidget {
  const new(this.session);

  final PlaybackSession session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final currentChapter = ref.watch(currentChapterProvider).value;
    final title = currentChapter?.title ?? session.displayTitle ?? l10n.noTitle;
    final subtitle = currentChapter != null
        ? session.displayTitle ?? l10n.noTitle
        : session.displayAuthor ?? l10n.noAuthor;

    return Padding(
      padding: const .fromLTRB(24, 12, 24, 0),
      child: Column(
        spacing: 6,
        children: [
          Text(
            title,
            textAlign: .center,
            maxLines: 2,
            overflow: .ellipsis,
            style: theme.textTheme.titleLarge?.copyWith(fontSize: 22),
          ),
          Text(
            subtitle,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: .center,
            maxLines: 1,
            overflow: .ellipsis,
          ),
        ],
      ),
    );
  }
}
