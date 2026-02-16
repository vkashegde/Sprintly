import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/kanban_list.dart';
import 'card_item_model.dart';

part 'kanban_list_model.freezed.dart';
part 'kanban_list_model.g.dart';

@freezed
abstract class KanbanListModel with _$KanbanListModel {
  const KanbanListModel._();

  const factory KanbanListModel({
    required String id,
    required String boardId,
    required String title,
    @Default(<CardItemModel>[]) List<CardItemModel> cards,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _KanbanListModel;

  factory KanbanListModel.fromJson(Map<String, dynamic> json) =>
      _$KanbanListModelFromJson(json);

  factory KanbanListModel.fromEntity(KanbanList entity) => KanbanListModel(
        id: entity.id,
        boardId: entity.boardId,
        title: entity.title,
        cards: entity.cards.map(CardItemModel.fromEntity).toList(),
        createdAt: entity.createdAt,
        updatedAt: entity.updatedAt,
      );

  KanbanList toEntity() => KanbanList(
        id: id,
        boardId: boardId,
        title: title,
        cards: cards.map((card) => card.toEntity()).toList(),
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}
