import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/library/ui/image_widget.dart';
import 'package:storii/features/player/logic/audio_providers.dart';
import 'package:storii/features/player/logic/session_notifier.dart';
import 'package:storii/shared/widgets/placeholder_image.dart';

class PlayerCover extends ConsumerWidget {
  const new({super.key, required this.expandFactor});

  final double expandFactor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final libraryItemId = ref.watch(
      sessionProvider.select((s) => s?.libraryItemId),
    );
    final imageRadius = lerpDouble(4, kRadius, expandFactor)!;
    final isFull = expandFactor >= 1.0;
    final isPlaying = ref.watch(isPlayingProvider);
    final scheme = Theme.of(context).colorScheme;
    final layout = ref.watch(playbackControlsLayoutProvider);

    return Semantics(
      label: isFull ? (isPlaying ? l10n.pause : l10n.play) : null,
      child: GestureDetector(
        onTap: isFull ? audioHandler.togglePlay : null,
        child: Material(
          borderRadius: .circular(imageRadius),
          clipBehavior: .hardEdge,
          child: libraryItemId != null
              ? Stack(
                  alignment: .center,
                  children: [
                    Positioned.fill(
                      child: ImageWidget(
                        id: libraryItemId,
                        type: .item,
                        isRaw: true,
                      ),
                    ),
                    if (layout == .compact && isFull)
                      DecoratedBox(
                        decoration: BoxDecoration(
                          shape: .circle,
                          color: scheme.surface.withValues(alpha: 0.3),
                          border: .all(
                            color: scheme.onSurface.withValues(alpha: 0.1),
                            width: 1,
                          ),
                        ),
                        child: SizedBox(
                          width: 64,
                          height: 64,
                          child: Icon(
                            isPlaying
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                            size: 36,
                            color: scheme.onSurface.withValues(alpha: 0.8),
                          ),
                        ),
                      ),
                  ],
                )
              : const PlaceholderImage(),
        ),
      ),
    );
  }
}
