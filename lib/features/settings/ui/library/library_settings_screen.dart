import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/router.dart';
import 'package:storii/app/init.dart';
import 'package:storii/features/settings/logic/settings_index.dart';
import 'package:storii/features/settings/ui/library/image_resolution_tiles.dart';
import 'package:storii/features/settings/ui/library/image_size_tiles.dart';
import 'package:storii/features/settings/ui/library/pagination_tiles.dart';
import 'package:storii/features/settings/ui/library/podcast_badge_type.dart';
import 'package:storii/features/settings/ui/library/remember_sort_tile.dart';
import 'package:storii/features/settings/ui/library/reorder_home_shelves.dart';
import 'package:storii/features/settings/ui/library/stacked_images_visible_tile.dart';
import 'package:storii/features/settings/ui/settings_flash_tile.dart';
import 'package:storii/features/settings/ui/settings_header.dart';
import 'package:storii/features/settings/ui/settings_reset_button.dart';

class LibrarySettingsTile extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      trailing: const Icon(Icons.chevron_right),
      leading: const Icon(Icons.library_books),
      title: Text(l10n.librarySettings),
      onTap: () {
        context.push(AppRoute.librarySettings.path);
      },
    );
  }
}

class LibrarySettingsScreen extends ConsumerStatefulWidget {
  final SettingId? targetId;

  const new({super.key, this.targetId});

  @override
  ConsumerState<LibrarySettingsScreen> createState() =>
      _LibrarySettingsScreenState();
}

class _LibrarySettingsScreenState extends ConsumerState<LibrarySettingsScreen> {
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
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(l10n.librarySettings, style: textTheme.titleLarge),
        actions: const [SettingsResetButton(category: .library)],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SettingsHeader(
              title: l10n.library,
              children: [
                FlashTile(
                  isTarget: widget.targetId == .libraryHomeShelves,
                  targetKey: _targetKey,
                  child: const ReorderHomeShelvesTile(),
                ),
                FlashTile(
                  isTarget: widget.targetId == .libraryRememberSort,
                  targetKey: _targetKey,
                  child: const RememberSortTile(),
                ),
                FlashTile(
                  isTarget: widget.targetId == .libraryEpisodeSort,
                  targetKey: _targetKey,
                  child: const EpisodeSortFilterTile(),
                ),
              ],
            ),
            SettingsHeader(
              title: l10n.display,
              children: [
                FlashTile(
                  isTarget: widget.targetId == .libraryStackedImages,
                  targetKey: _targetKey,
                  child: const StackedImagesVisibleTile(),
                ),
                FlashTile(
                  isTarget: widget.targetId == .libraryPodcastBadge,
                  targetKey: _targetKey,
                  child: const PodcastBadgeTypeTile(),
                ),
                FlashTile(
                  isTarget: widget.targetId == .libraryPagination,
                  targetKey: _targetKey,
                  child: const PaginationListTile(),
                ),
                FlashTile(
                  isTarget: widget.targetId == .libraryImageResolution,
                  targetKey: _targetKey,
                  child: const ImageResolutionListTile(),
                ),
                FlashTile(
                  isTarget: widget.targetId == .libraryImageSize,
                  targetKey: _targetKey,
                  child: const ImageSizeListTile(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
