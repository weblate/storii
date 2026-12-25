import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:storii/api/abs/abs_api.dart';
import 'package:storii/app/models/enums.dart';
import 'package:storii/app/providers/media_progress_map_provider.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/item/models/episode_filter_state.dart';
import 'package:storii/shared/helpers/abs_model_extensions.dart';
import 'package:storii/storage/local/downloads_store.dart';
import 'package:storii/storage/local/episode_sort_filter_store.dart';

part 'episode_filter_provider.g.dart';

@riverpod
class EpisodeFilterNotifier extends _$EpisodeFilterNotifier {
  bool get _remember => ref.watch(rememberEpisodeSortProvider);

  @override
  EpisodeFilterState build(String itemId) {
    if (!_remember) return const EpisodeFilterState();
    final saved = ref.read(episodeSortFilterStoreProvider).get(itemId);
    return saved ?? const EpisodeFilterState();
  }

  void setFilter(EpisodeFilter filter) {
    state = state.copyWith(filter: filter);
    _persist();
  }

  void setSort(EpisodeSort sort) {
    state = state.copyWith(sort: sort);
    _persist();
  }

  void toggleAscending() {
    state = state.copyWith(ascending: !state.ascending);
    _persist();
  }

  Future<void> _persist() async {
    if (!_remember) return;
    await ref
        .read(episodeSortFilterStoreProvider)
        .save(itemId, state.copyWith());
  }
}

@riverpod
List<PodcastEpisode> filteredEpisodes(
  Ref ref, {
  required List<PodcastEpisode> episodes,
  required String itemId,
}) {
  final filterState = ref.watch(episodeFilterProvider(itemId));
  final progressMap = ref.watch(mediaProgressMapProvider).value ?? {};
  final downloads = ref.watch(downloadsProvider).value ?? const {};
  final downloadedKeys = {
    for (final download in downloads.values)
      if (download.isComplete) download.key,
  };

  var list = List<PodcastEpisode>.from(episodes);

  list = list.where((ep) {
    final key = mediaItemIdKey(itemId, ep.id);
    final progress = progressMap[key];
    return switch (filterState.filter) {
      .all => true,
      .incomplete => progress == null || progress.isFinished == false,
      .inProgress =>
        progress != null &&
            progress.progress != null &&
            progress.progress! > 0 &&
            !(progress.isFinished ?? false),
      .completed => progress?.isFinished ?? false,
      .downloaded => downloadedKeys.contains(key),
    };
  }).toList();

  list.sort((a, b) {
    final cmp = switch (filterState.sort) {
      .published => (a.publishedAt ?? DateTime.now()).compareTo(
        b.publishedAt ?? DateTime.now(),
      ),
      .title => (a.title ?? '').compareTo(b.title ?? ''),
      .seasonEpisode => _seasonEpisodeCompare(a, b),
      .duration => (a.duration ?? Duration.zero).compareTo(
        b.duration ?? Duration.zero,
      ),
    };
    return filterState.ascending ? cmp : -cmp;
  });

  return list;
}

int _seasonEpisodeCompare(PodcastEpisode a, PodcastEpisode b) {
  final sA = int.tryParse(a.season ?? '') ?? 0;
  final sB = int.tryParse(b.season ?? '') ?? 0;
  if (sA != sB) return sA.compareTo(sB);
  return (int.tryParse(a.episode ?? '0') ?? 0).compareTo(
    int.tryParse(b.episode ?? '0') ?? 0,
  );
}
