// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'board.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Board _$BoardFromJson(Map<String, dynamic> json) => _Board(
  id: json['id'] as String,
  title: json['title'] as String,
  lists:
      (json['lists'] as List<dynamic>?)
          ?.map((e) => KanbanList.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <KanbanList>[],
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$BoardToJson(_Board instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'lists': instance.lists,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
