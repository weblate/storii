// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'episode_sort_filter_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(episodeSortFilterStore)
final episodeSortFilterStoreProvider = EpisodeSortFilterStoreProvider._();

final class EpisodeSortFilterStoreProvider
    extends
        $FunctionalProvider<
          EpisodeSortFilterStore,
          EpisodeSortFilterStore,
          EpisodeSortFilterStore
        >
    with $Provider<EpisodeSortFilterStore> {
  EpisodeSortFilterStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'episodeSortFilterStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$episodeSortFilterStoreHash();

  @$internal
  @override
  $ProviderElement<EpisodeSortFilterStore> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  EpisodeSortFilterStore create(Ref ref) {
    return episodeSortFilterStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EpisodeSortFilterStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EpisodeSortFilterStore>(value),
    );
  }
}

String _$episodeSortFilterStoreHash() =>
    r'cf61fa6c8c5be4b7027007c1c0df89afb53ff38b';
