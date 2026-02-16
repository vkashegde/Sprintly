import '../entities/kanban_list.dart';
import '../repositories/board_repository.dart';

class UpdateList {
  UpdateList({required this.repository});

  final BoardRepository repository;

  Future<KanbanList> call(KanbanList list) => repository.updateList(list);
}
