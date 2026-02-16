import '../repositories/board_repository.dart';

class ReorderCards {
  ReorderCards({required this.repository});

  final BoardRepository repository;

  Future<void> call({
    required String boardId,
    required String listId,
    required int oldIndex,
    required int newIndex,
  }) {
    return repository.reorderCards(
      boardId: boardId,
      listId: listId,
      oldIndex: oldIndex,
      newIndex: newIndex,
    );
  }
}
