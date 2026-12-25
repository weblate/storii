// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'episode_filter_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EpisodeFilterState _$EpisodeFilterStateFromJson(Map<String, dynamic> json) =>
    _EpisodeFilterState(
      filter:
          $enumDecodeNullable(_$EpisodeFilterEnumMap, json['filter']) ??
          EpisodeFilter.all,
      sort:
          $enumDecodeNullable(_$EpisodeSortEnumMap, json['sort']) ??
          EpisodeSort.published,
      ascending: json['ascending'] as bool? ?? false,
    );

Map<String, dynamic> _$EpisodeFilterStateToJson(_EpisodeFilterState instance) =>
    <String, dynamic>{
      'filter': _$EpisodeFilterEnumMap[instance.filter]!,
      'sort': _$EpisodeSortEnumMap[instance.sort]!,
      'ascending': instance.ascending,
    };

const _$EpisodeFilterEnumMap = {
  EpisodeFilter.all: 'all',
  EpisodeFilter.incomplete: 'incomplete',
  EpisodeFilter.inProgress: 'inProgress',
  EpisodeFilter.completed: 'completed',
  EpisodeFilter.downloaded: 'downloaded',
};

const _$EpisodeSortEnumMap = {
  EpisodeSort.published: 'published',
  EpisodeSort.title: 'title',
  EpisodeSort.seasonEpisode: 'seasonEpisode',
  EpisodeSort.duration: 'duration',
};
