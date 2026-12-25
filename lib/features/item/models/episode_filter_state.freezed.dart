// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'episode_filter_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EpisodeFilterState {

 EpisodeFilter get filter; EpisodeSort get sort; bool get ascending;
/// Create a copy of EpisodeFilterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EpisodeFilterStateCopyWith<EpisodeFilterState> get copyWith => _$EpisodeFilterStateCopyWithImpl<EpisodeFilterState>(this as EpisodeFilterState, _$identity);

  /// Serializes this EpisodeFilterState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EpisodeFilterState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EpisodeFilterState&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.ascending, _this.ascending) || other.ascending == _this.ascending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EpisodeFilterState;
  return Object.hash(runtimeType,_this.filter,_this.sort,_this.ascending);
}

@override
String toString() {
  final _this = this as EpisodeFilterState;
  return 'EpisodeFilterState(filter: ${_this.filter}, sort: ${_this.sort}, ascending: ${_this.ascending})';
}


}

/// @nodoc
abstract mixin class $EpisodeFilterStateCopyWith<$Res>  {
  factory $EpisodeFilterStateCopyWith(EpisodeFilterState value, $Res Function(EpisodeFilterState) _then) = _$EpisodeFilterStateCopyWithImpl;
@useResult
$Res call({
 EpisodeFilter filter, EpisodeSort sort, bool ascending
});




}
/// @nodoc
class _$EpisodeFilterStateCopyWithImpl<$Res>
    implements $EpisodeFilterStateCopyWith<$Res> {
  _$EpisodeFilterStateCopyWithImpl(this._self, this._then);

  final EpisodeFilterState _self;
  final $Res Function(EpisodeFilterState) _then;

/// Create a copy of EpisodeFilterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filter = null,Object? sort = null,Object? ascending = null,}) {
  return _then(EpisodeFilterState(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as EpisodeFilter,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as EpisodeSort,ascending: null == ascending ? _self.ascending : ascending // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EpisodeFilterState].
extension EpisodeFilterStatePatterns on EpisodeFilterState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EpisodeFilterState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EpisodeFilterState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EpisodeFilterState value)  $default,){
final _that = this;
switch (_that) {
case _EpisodeFilterState():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EpisodeFilterState value)?  $default,){
final _that = this;
switch (_that) {
case _EpisodeFilterState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EpisodeFilter filter,  EpisodeSort sort,  bool ascending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EpisodeFilterState() when $default != null:
return $default(_that.filter,_that.sort,_that.ascending);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EpisodeFilter filter,  EpisodeSort sort,  bool ascending)  $default,) {final _that = this;
switch (_that) {
case _EpisodeFilterState():
return $default(_that.filter,_that.sort,_that.ascending);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EpisodeFilter filter,  EpisodeSort sort,  bool ascending)?  $default,) {final _that = this;
switch (_that) {
case _EpisodeFilterState() when $default != null:
return $default(_that.filter,_that.sort,_that.ascending);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EpisodeFilterState implements EpisodeFilterState {
  const _EpisodeFilterState({this.filter = EpisodeFilter.all, this.sort = EpisodeSort.published, this.ascending = false});
  factory _EpisodeFilterState.fromJson(Map<String, dynamic> json) => _$EpisodeFilterStateFromJson(json);

@override@JsonKey() final  EpisodeFilter filter;
@override@JsonKey() final  EpisodeSort sort;
@override@JsonKey() final  bool ascending;

/// Create a copy of EpisodeFilterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EpisodeFilterStateCopyWith<_EpisodeFilterState> get copyWith => __$EpisodeFilterStateCopyWithImpl<_EpisodeFilterState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EpisodeFilterStateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EpisodeFilterState&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.ascending, ascending) || other.ascending == ascending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,filter,sort,ascending);
}

@override
String toString() {
    return 'EpisodeFilterState(filter: $filter, sort: $sort, ascending: $ascending)';
}


}

/// @nodoc
abstract mixin class _$EpisodeFilterStateCopyWith<$Res> implements $EpisodeFilterStateCopyWith<$Res> {
  factory _$EpisodeFilterStateCopyWith(_EpisodeFilterState value, $Res Function(_EpisodeFilterState) _then) = __$EpisodeFilterStateCopyWithImpl;
@override @useResult
$Res call({
 EpisodeFilter filter, EpisodeSort sort, bool ascending
});




}
/// @nodoc
class __$EpisodeFilterStateCopyWithImpl<$Res>
    implements _$EpisodeFilterStateCopyWith<$Res> {
  __$EpisodeFilterStateCopyWithImpl(this._self, this._then);

  final _EpisodeFilterState _self;
  final $Res Function(_EpisodeFilterState) _then;

/// Create a copy of EpisodeFilterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = null,Object? sort = null,Object? ascending = null,}) {
  return _then(_EpisodeFilterState(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as EpisodeFilter,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as EpisodeSort,ascending: null == ascending ? _self.ascending : ascending // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
