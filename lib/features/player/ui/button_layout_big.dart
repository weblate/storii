import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/features/player/logic/audio_providers.dart';
import 'package:storii/features/player/logic/player_theme.dart';
import 'package:storii/features/player/ui/play_button.dart';
import 'package:storii/features/player/ui/seek_button.dart';

class ButtonLayoutBig extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const .symmetric(horizontal: 12),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final totalWidth = constraints.maxWidth;
          final unit = totalWidth / 13;
          final sideWidth = unit * 4;
          final sideHeight = sideWidth / 1.5;
          final playWidth = unit * 5;

          return Row(
            children: [
              Column(
                mainAxisSize: .min,
                children: [
                  SizedBox(
                    width: sideWidth,
                    height: sideWidth,
                    child: const AppSeekButtonBig(isForward: false),
                  ),
                  SizedBox(
                    width: sideWidth,
                    height: sideHeight,
                    child: const _SkipButtonBig(isForward: false),
                  ),
                ],
              ),
              SizedBox(
                width: playWidth,
                height: sideWidth,
                child: const PlayButtonBig(),
              ),
              Column(
                mainAxisSize: .min,
                children: [
                  SizedBox(
                    width: sideWidth,
                    height: sideWidth,
                    child: const AppSeekButtonBig(isForward: true),
                  ),
                  SizedBox(
                    width: sideWidth,
                    height: sideHeight,
                    child: const _SkipButtonBig(isForward: true),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SkipButtonBig extends ConsumerWidget {
  final bool isForward;

  const new({required this.isForward});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isNone = !ref.watch(playerThemeActiveProvider);
    final scheme = Theme.of(context).colorScheme;

    return Material(
      color: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: .circular(kRadius)),
      clipBehavior: .antiAlias,
      child: InkWell(
        onTap: () {
          if (isForward) {
            audioHandler.skipToNext();
          } else {
            audioHandler.skipToPrevious();
          }
        },
        child: Icon(
          isForward ? Icons.skip_next : Icons.skip_previous,
          size: 40,
          color: isNone ? scheme.onSurface : scheme.onPrimaryContainer,
        ),
      ),
    );
  }
}
