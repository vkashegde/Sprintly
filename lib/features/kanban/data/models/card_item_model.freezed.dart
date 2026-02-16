// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CardItemModel {

 String get id; String get listId; String get title; String get description; List<String> get labels; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of CardItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardItemModelCopyWith<CardItemModel> get copyWith => _$CardItemModelCopyWithImpl<CardItemModel>(this as CardItemModel, _$identity);

  /// Serializes this CardItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.listId, listId) || other.listId == listId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.labels, labels)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,listId,title,description,const DeepCollectionEquality().hash(labels),createdAt,updatedAt);

@override
String toString() {
  return 'CardItemModel(id: $id, listId: $listId, title: $title, description: $description, labels: $labels, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $CardItemModelCopyWith<$Res>  {
  factory $CardItemModelCopyWith(CardItemModel value, $Res Function(CardItemModel) _then) = _$CardItemModelCopyWithImpl;
@useResult
$Res call({
 String id, String listId, String title, String description, List<String> labels, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$CardItemModelCopyWithImpl<$Res>
    implements $CardItemModelCopyWith<$Res> {
  _$CardItemModelCopyWithImpl(this._self, this._then);

  final CardItemModel _self;
  final $Res Function(CardItemModel) _then;

/// Create a copy of CardItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listId = null,Object? title = null,Object? description = null,Object? labels = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listId: null == listId ? _self.listId : listId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,labels: null == labels ? _self.labels : labels // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CardItemModel].
extension CardItemModelPatterns on CardItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardItemModel value)  $default,){
final _that = this;
switch (_that) {
case _CardItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _CardItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String listId,  String title,  String description,  List<String> labels,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardItemModel() when $default != null:
return $default(_that.id,_that.listId,_that.title,_that.description,_that.labels,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String listId,  String title,  String description,  List<String> labels,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _CardItemModel():
return $default(_that.id,_that.listId,_that.title,_that.description,_that.labels,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String listId,  String title,  String description,  List<String> labels,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _CardItemModel() when $default != null:
return $default(_that.id,_that.listId,_that.title,_that.description,_that.labels,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CardItemModel extends CardItemModel {
  const _CardItemModel({required this.id, required this.listId, required this.title, this.description = '', final  List<String> labels = const <String>[], required this.createdAt, required this.updatedAt}): _labels = labels,super._();
  factory _CardItemModel.fromJson(Map<String, dynamic> json) => _$CardItemModelFromJson(json);

@override final  String id;
@override final  String listId;
@override final  String title;
@override@JsonKey() final  String description;
 final  List<String> _labels;
@override@JsonKey() List<String> get labels {
  if (_labels is EqualUnmodifiableListView) return _labels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_labels);
}

@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of CardItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardItemModelCopyWith<_CardItemModel> get copyWith => __$CardItemModelCopyWithImpl<_CardItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CardItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardItemModel&&(identical(other.id, id) || other.id == id)&&(identical(other.listId, listId) || other.listId == listId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._labels, _labels)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,listId,title,description,const DeepCollectionEquality().hash(_labels),createdAt,updatedAt);

@override
String toString() {
  return 'CardItemModel(id: $id, listId: $listId, title: $title, description: $description, labels: $labels, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$CardItemModelCopyWith<$Res> implements $CardItemModelCopyWith<$Res> {
  factory _$CardItemModelCopyWith(_CardItemModel value, $Res Function(_CardItemModel) _then) = __$CardItemModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String listId, String title, String description, List<String> labels, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$CardItemModelCopyWithImpl<$Res>
    implements _$CardItemModelCopyWith<$Res> {
  __$CardItemModelCopyWithImpl(this._self, this._then);

  final _CardItemModel _self;
  final $Res Function(_CardItemModel) _then;

/// Create a copy of CardItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listId = null,Object? title = null,Object? description = null,Object? labels = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_CardItemModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listId: null == listId ? _self.listId : listId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,labels: null == labels ? _self._labels : labels // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
