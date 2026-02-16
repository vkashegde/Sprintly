import '../entities/kanban_list.dart';
import '../repositories/board_repository.dart';

class AddListToBoard {
  AddListToBoard({required this.repository});

  final BoardRepository repository;

  Future<KanbanList> call({
    required String boardId,
    required String title,
  }) {
    return repository.addListToBoard(boardId: boardId, title: title);
  }
}
