import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/api/abs/abs_api.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/providers/media_progress_map_provider.dart';
import 'package:storii/features/player/logic/audio_providers.dart';
import 'package:storii/features/player/logic/queue_providers.dart';
import 'package:storii/features/player/logic/session_notifier.dart';
import 'package:storii/shared/helpers/abs_model_extensions.dart';
import 'package:storii/shared/helpers/extensions.dart';
import 'package:storii/shared/widgets/app_buttons.dart';

class PlayButton extends ConsumerWidget {
  const new(this.item, {super.key});

  final LibraryItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final isLoading = ref.watch(
      audioPlayerProvider.select((s) => s.loadingItemId == item.id),
    );

    final isCurrentItem = ref.watch(
      sessionProvider.select((s) => s?.libraryItemId == item.id),
    );
    final isPlaying = isCurrentItem && ref.watch(isPlayingProvider);

    final mediaProgress = ref
        .watch(mediaProgressFromMapProvider(item.id))
        .value;
    final progress = mediaProgress?.progress ?? 0.0;

    final isPodcast = item.isPodcast;

    String? remaining;
    String label;
    String? episodeId;

    if (isPodcast) {
      label = isPlaying ? l10n.pause : l10n.play;
      if (!isCurrentItem) {
        final unfinished = item.episodes
            .where(
              (e) =>
                  ref
                      .watch(mediaProgressFromMapProvider(item.id, e.id))
                      .value
                      ?.isFinished !=
                  true,
            )
            .toList();

        if (item.isSerial) {
          unfinished.sort((a, b) {
            final cmp = (a.index ?? 999999).compareTo(b.index ?? 999999);
            if (cmp != 0) return cmp;
            return a.addedAt.compareTo(b.addedAt);
          });
        } else {
          unfinished.sort((a, b) {
            final cmp = b.addedAt.compareTo(a.addedAt);
            if (cmp != 0) return cmp;
            return (b.publishedAt ?? kZeroEpoch).compareTo(
              a.publishedAt ?? kZeroEpoch,
            );
          });
        }

        episodeId = unfinished.firstOrNull?.id;
      }
    } else {
      remaining =
          (item.duration - (mediaProgress?.currentTime ?? Duration.zero))
              .toReadableDuration(isLeft: true);
      label = isPlaying
          ? l10n.pause
          : progress == 1.0
          ? l10n.replay
          : progress > 0
          ? '${l10n.resume} $kDot $remaining'
          : l10n.play;
    }

    return Row(
      spacing: 8,
      children: [
        Expanded(
          child: AppFilledButton(
            loading: isLoading,
            onPressed: () async {
              if (isCurrentItem) {
                await audioHandler.togglePlay();
              } else {
                await ref
                    .read(queueProvider.notifier)
                    .play(itemId: item.id, episodeId: episodeId);
              }
            },
            icon: Icon(
              isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
            ),
            text: label,
          ),
        ),
        if (isCurrentItem)
          IconButton.outlined(
            tooltip: l10n.stop,
            icon: const Icon(Icons.stop_outlined),
            onPressed: () async {
              await audioHandler.stop();
            },
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: .circular(kRadius)),
              side: .new(color: scheme.onError),
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
            ),
          ),
      ],
    );
  }
}
