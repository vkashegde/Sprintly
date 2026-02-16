import 'package:freezed_annotation/freezed_annotation.dart';

import 'kanban_list.dart';

part 'board.freezed.dart';
part 'board.g.dart';

@freezed
abstract class Board with _$Board {
  const Board._();

  const factory Board({
    required String id,
    required String title,
    @Default(<KanbanList>[]) List<KanbanList> lists,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Board;

  factory Board.fromJson(Map<String, dynamic> json) => _$BoardFromJson(json);
}
