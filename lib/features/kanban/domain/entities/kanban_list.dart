import 'package:freezed_annotation/freezed_annotation.dart';

import 'card_item.dart';

part 'kanban_list.freezed.dart';
part 'kanban_list.g.dart';

@freezed
abstract class KanbanList with _$KanbanList {
  const KanbanList._();

  const factory KanbanList({
    required String id,
    required String boardId,
    required String title,
    @Default(<CardItem>[]) List<CardItem> cards,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _KanbanList;

  factory KanbanList.fromJson(Map<String, dynamic> json) =>
      _$KanbanListFromJson(json);
}
