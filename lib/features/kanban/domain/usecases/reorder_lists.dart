import '../repositories/board_repository.dart';

class ReorderLists {
  ReorderLists({required this.repository});

  final BoardRepository repository;

  Future<void> call({
    required String boardId,
    required int oldIndex,
    required int newIndex,
  }) {
    return repository.reorderLists(
      boardId: boardId,
      oldIndex: oldIndex,
      newIndex: newIndex,
    );
  }
}
