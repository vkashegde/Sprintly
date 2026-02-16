// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kanban_list_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KanbanListModel {

 String get id; String get boardId; String get title; List<CardItemModel> get cards; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of KanbanListModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KanbanListModelCopyWith<KanbanListModel> get copyWith => _$KanbanListModelCopyWithImpl<KanbanListModel>(this as KanbanListModel, _$identity);

  /// Serializes this KanbanListModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KanbanListModel&&(identical(other.id, id) || other.id == id)&&(identical(other.boardId, boardId) || other.boardId == boardId)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.cards, cards)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,boardId,title,const DeepCollectionEquality().hash(cards),createdAt,updatedAt);

@override
String toString() {
  return 'KanbanListModel(id: $id, boardId: $boardId, title: $title, cards: $cards, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $KanbanListModelCopyWith<$Res>  {
  factory $KanbanListModelCopyWith(KanbanListModel value, $Res Function(KanbanListModel) _then) = _$KanbanListModelCopyWithImpl;
@useResult
$Res call({
 String id, String boardId, String title, List<CardItemModel> cards, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$KanbanListModelCopyWithImpl<$Res>
    implements $KanbanListModelCopyWith<$Res> {
  _$KanbanListModelCopyWithImpl(this._self, this._then);

  final KanbanListModel _self;
  final $Res Function(KanbanListModel) _then;

/// Create a copy of KanbanListModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? boardId = null,Object? title = null,Object? cards = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,boardId: null == boardId ? _self.boardId : boardId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cards: null == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as List<CardItemModel>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [KanbanListModel].
extension KanbanListModelPatterns on KanbanListModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KanbanListModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KanbanListModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KanbanListModel value)  $default,){
final _that = this;
switch (_that) {
case _KanbanListModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KanbanListModel value)?  $default,){
final _that = this;
switch (_that) {
case _KanbanListModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String boardId,  String title,  List<CardItemModel> cards,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KanbanListModel() when $default != null:
return $default(_that.id,_that.boardId,_that.title,_that.cards,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String boardId,  String title,  List<CardItemModel> cards,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _KanbanListModel():
return $default(_that.id,_that.boardId,_that.title,_that.cards,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String boardId,  String title,  List<CardItemModel> cards,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _KanbanListModel() when $default != null:
return $default(_that.id,_that.boardId,_that.title,_that.cards,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KanbanListModel extends KanbanListModel {
  const _KanbanListModel({required this.id, required this.boardId, required this.title, final  List<CardItemModel> cards = const <CardItemModel>[], required this.createdAt, required this.updatedAt}): _cards = cards,super._();
  factory _KanbanListModel.fromJson(Map<String, dynamic> json) => _$KanbanListModelFromJson(json);

@override final  String id;
@override final  String boardId;
@override final  String title;
 final  List<CardItemModel> _cards;
@override@JsonKey() List<CardItemModel> get cards {
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cards);
}

@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of KanbanListModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KanbanListModelCopyWith<_KanbanListModel> get copyWith => __$KanbanListModelCopyWithImpl<_KanbanListModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KanbanListModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KanbanListModel&&(identical(other.id, id) || other.id == id)&&(identical(other.boardId, boardId) || other.boardId == boardId)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._cards, _cards)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,boardId,title,const DeepCollectionEquality().hash(_cards),createdAt,updatedAt);

@override
String toString() {
  return 'KanbanListModel(id: $id, boardId: $boardId, title: $title, cards: $cards, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$KanbanListModelCopyWith<$Res> implements $KanbanListModelCopyWith<$Res> {
  factory _$KanbanListModelCopyWith(_KanbanListModel value, $Res Function(_KanbanListModel) _then) = __$KanbanListModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String boardId, String title, List<CardItemModel> cards, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$KanbanListModelCopyWithImpl<$Res>
    implements _$KanbanListModelCopyWith<$Res> {
  __$KanbanListModelCopyWithImpl(this._self, this._then);

  final _KanbanListModel _self;
  final $Res Function(_KanbanListModel) _then;

/// Create a copy of KanbanListModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? boardId = null,Object? title = null,Object? cards = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_KanbanListModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,boardId: null == boardId ? _self.boardId : boardId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cards: null == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<CardItemModel>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
