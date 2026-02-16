import '../repositories/board_repository.dart';

class DeleteList {
  DeleteList({required this.repository});

  final BoardRepository repository;

  Future<void> call({
    required String boardId,
    required String listId,
  }) {
    return repository.deleteList(boardId: boardId, listId: listId);
  }
}
