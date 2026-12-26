import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/api/abs/abs_api.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/models/enums.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/player/logic/audio_providers.dart';
import 'package:storii/features/player/logic/player_cover_geometry.dart';
import 'package:storii/features/player/logic/player_providers.dart';
import 'package:storii/features/player/ui/more_actions_sheet.dart';
import 'package:storii/features/player/ui/progress_label.dart';

double fullPlayerTopInset(BuildContext context) =>
    fullPlayerHeaderHeight + statusBarHeight(context);

double statusBarHeight(BuildContext context) =>
    MediaQueryData.fromView(View.of(context)).padding.top;

class PlayerHeader extends ConsumerWidget {
  const new(this.session, {this.isVertical = false, super.key});

  final PlaybackSession session;
  final bool isVertical;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final globalPosition =
        ref.watch(globalPositionProvider).value ?? Duration.zero;
    final localSpeed = ref.watch(localSpeedProvider);
    final scaleTimeBySpeed = ref.watch(scaleTimeBySpeedProvider);

    Duration scale(Duration d) => scaleTimeBySpeed
        ? Duration(microseconds: (d.inMicroseconds / localSpeed).round())
        : d;

    final totalDuration = session.duration;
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
              child: IconButton(
                tooltip: l10n.collapse,
                onPressed: () => ref.read(playerModeProvider.notifier).toMini(),
                icon: const Icon(Icons.keyboard_arrow_down),
                color: theme.colorScheme.onSurface,
              ),
            ),
            Align(
              alignment: isVertical ? .bottomCenter : .centerRight,
              child: IconButton(
                tooltip: l10n.more,
                color: theme.colorScheme.onSurface,
                onPressed: () {
                  final s = session;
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
