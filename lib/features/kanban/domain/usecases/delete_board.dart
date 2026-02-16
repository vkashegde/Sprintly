import '../repositories/board_repository.dart';

class DeleteBoard {
  DeleteBoard({required this.repository});

  final BoardRepository repository;

  Future<void> call(String id) => repository.deleteBoard(id);
}
