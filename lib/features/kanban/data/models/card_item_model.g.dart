// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardItemModel _$CardItemModelFromJson(Map<String, dynamic> json) =>
    _CardItemModel(
      id: json['id'] as String,
      listId: json['listId'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      labels:
          (json['labels'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$CardItemModelToJson(_CardItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'listId': instance.listId,
      'title': instance.title,
      'description': instance.description,
      'labels': instance.labels,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
