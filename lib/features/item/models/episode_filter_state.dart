import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:storii/app/models/enums.dart';

part 'episode_filter_state.freezed.dart';
part 'episode_filter_state.g.dart';

@freezed
sealed class EpisodeFilterState with _$EpisodeFilterState {
  const factory({
    @Default(EpisodeFilter.all) EpisodeFilter filter,
    @Default(EpisodeSort.published) EpisodeSort sort,
    @Default(false) bool ascending,
  }) = _EpisodeFilterState;

  factory fromJson(Map<String, dynamic> json) =>
      _$EpisodeFilterStateFromJson(json);
}
