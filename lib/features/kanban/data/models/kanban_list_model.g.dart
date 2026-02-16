// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kanban_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KanbanListModel _$KanbanListModelFromJson(Map<String, dynamic> json) =>
    _KanbanListModel(
      id: json['id'] as String,
      boardId: json['boardId'] as String,
      title: json['title'] as String,
      cards:
          (json['cards'] as List<dynamic>?)
              ?.map((e) => CardItemModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <CardItemModel>[],
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$KanbanListModelToJson(_KanbanListModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'boardId': instance.boardId,
      'title': instance.title,
      'cards': instance.cards,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
