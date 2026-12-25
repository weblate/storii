import 'dart:convert';

import 'package:hive_ce/hive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:storii/features/item/models/episode_filter_state.dart';
import 'package:storii/storage/hive/boxes.dart';

part 'episode_sort_filter_store.g.dart';

Box<String> get _box => Hive.box(episodeSortFilterBoxName);

class EpisodeSortFilterStore {
  const new();

  EpisodeFilterState? get(String libraryItemId) {
    final json = _box.get(libraryItemId);
    if (json == null) return null;
    try {
      return EpisodeFilterState.fromJson(jsonDecode(json));
    } catch (_) {
      return null;
    }
  }

  Future<void> save(
    String libraryItemId,
    EpisodeFilterState filterState,
  ) async {
    await _box.put(libraryItemId, jsonEncode(filterState));
  }

  Future<void> delete(String libraryItemId) async {
    await _box.delete(libraryItemId);
  }
}

@riverpod
EpisodeSortFilterStore episodeSortFilterStore(Ref ref) =>
    const EpisodeSortFilterStore();
