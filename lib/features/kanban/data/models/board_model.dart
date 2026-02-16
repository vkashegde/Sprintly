import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/board.dart';
import 'kanban_list_model.dart';

part 'board_model.freezed.dart';
part 'board_model.g.dart';

@freezed
abstract class BoardModel with _$BoardModel {
  const BoardModel._();

  const factory BoardModel({
    required String id,
    required String title,
    @Default(<KanbanListModel>[]) List<KanbanListModel> lists,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _BoardModel;

  factory BoardModel.fromJson(Map<String, dynamic> json) =>
      _$BoardModelFromJson(json);

  factory BoardModel.fromEntity(Board entity) => BoardModel(
        id: entity.id,
        title: entity.title,
        lists: entity.lists.map(KanbanListModel.fromEntity).toList(),
        createdAt: entity.createdAt,
        updatedAt: entity.updatedAt,
      );

  Board toEntity() => Board(
        id: id,
        title: title,
        lists: lists.map((list) => list.toEntity()).toList(),
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}
