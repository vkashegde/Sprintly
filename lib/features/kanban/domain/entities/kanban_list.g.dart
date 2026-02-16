// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kanban_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KanbanList _$KanbanListFromJson(Map<String, dynamic> json) => _KanbanList(
  id: json['id'] as String,
  boardId: json['boardId'] as String,
  title: json['title'] as String,
  cards:
      (json['cards'] as List<dynamic>?)
          ?.map((e) => CardItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <CardItem>[],
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$KanbanListToJson(_KanbanList instance) =>
    <String, dynamic>{
      'id': instance.id,
      'boardId': instance.boardId,
      'title': instance.title,
      'cards': instance.cards,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
