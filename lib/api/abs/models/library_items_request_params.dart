import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:storii/api/abs/models/enums.dart';
import 'package:storii/api/abs/models/filter.dart';
import 'package:storii/api/abs/models/json_converters.dart';

part 'library_items_request_params.freezed.dart';
part 'library_items_request_params.g.dart';

@freezed
abstract class LibraryItemsRequestParams with _$LibraryItemsRequestParams {
  const new _();

  const factory({
    @Default(0) int limit,
    @Default(0) int page,
    String? sort,
    @BoolBinaryConverter() bool? desc,
    @FilterConverter() Filter? filter,

    @BoolBinaryConverter()
    @JsonKey(name: 'collapseseries')
    bool? collapseSeries,

    @BoolBinaryConverter() bool? minified,

    @includeListToJson @Default([]) List<LibraryItemsIncludeOption> include,
  }) = _LibraryItemsRequestParams;

  factory fromJson(Map<String, dynamic> json) =>
      _$LibraryItemsRequestParamsFromJson(json);
}

enum LibraryItemsIncludeOption with IncludeOption {
  numEpisodesIncomplete('numEpisodesIncomplete');

  @override
  final String name;

  new(this.name);
}
