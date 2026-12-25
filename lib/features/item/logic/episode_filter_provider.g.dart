// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'episode_filter_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(EpisodeFilterNotifier)
final episodeFilterProvider = EpisodeFilterNotifierFamily._();

final class EpisodeFilterNotifierProvider
    extends $NotifierProvider<EpisodeFilterNotifier, EpisodeFilterState> {
  EpisodeFilterNotifierProvider._({
    required EpisodeFilterNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'episodeFilterProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$episodeFilterNotifierHash();

  @override
  String toString() {
    return r'episodeFilterProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  EpisodeFilterNotifier create() => EpisodeFilterNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EpisodeFilterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EpisodeFilterState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is EpisodeFilterNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$episodeFilterNotifierHash() =>
    r'f55d4be9df91c0b8c78bf19806ffd5fef57a62ca';

final class EpisodeFilterNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          EpisodeFilterNotifier,
          EpisodeFilterState,
          EpisodeFilterState,
          EpisodeFilterState,
          String
        > {
  EpisodeFilterNotifierFamily._()
    : super(
        retry: null,
        name: r'episodeFilterProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  EpisodeFilterNotifierProvider call(String itemId) =>
      EpisodeFilterNotifierProvider._(argument: itemId, from: this);

  @override
  String toString() => r'episodeFilterProvider';
}

abstract class _$EpisodeFilterNotifier extends $Notifier<EpisodeFilterState> {
  late final _$args = ref.$arg as String;
  String get itemId => _$args;

  EpisodeFilterState build(String itemId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<EpisodeFilterState, EpisodeFilterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<EpisodeFilterState, EpisodeFilterState>,
              EpisodeFilterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(filteredEpisodes)
final filteredEpisodesProvider = FilteredEpisodesFamily._();

final class FilteredEpisodesProvider
    extends
        $FunctionalProvider<
          List<PodcastEpisode>,
          List<PodcastEpisode>,
          List<PodcastEpisode>
        >
    with $Provider<List<PodcastEpisode>> {
  FilteredEpisodesProvider._({
    required FilteredEpisodesFamily super.from,
    required ({List<PodcastEpisode> episodes, String itemId}) super.argument,
  }) : super(
         retry: null,
         name: r'filteredEpisodesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$filteredEpisodesHash();

  @override
  String toString() {
    return r'filteredEpisodesProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<List<PodcastEpisode>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<PodcastEpisode> create(Ref ref) {
    final argument =
        this.argument as ({List<PodcastEpisode> episodes, String itemId});
    return filteredEpisodes(
      ref,
      episodes: argument.episodes,
      itemId: argument.itemId,
    );
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<PodcastEpisode> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<PodcastEpisode>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is FilteredEpisodesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$filteredEpisodesHash() => r'f6088fb5c9de4475ba78794f81af11c70d45db9b';

final class FilteredEpisodesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          List<PodcastEpisode>,
          ({List<PodcastEpisode> episodes, String itemId})
        > {
  FilteredEpisodesFamily._()
    : super(
        retry: null,
        name: r'filteredEpisodesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FilteredEpisodesProvider call({
    required List<PodcastEpisode> episodes,
    required String itemId,
  }) => FilteredEpisodesProvider._(
    argument: (episodes: episodes, itemId: itemId),
    from: this,
  );

  @override
  String toString() => r'filteredEpisodesProvider';
}
