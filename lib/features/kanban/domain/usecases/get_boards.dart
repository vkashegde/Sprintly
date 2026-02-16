import '../entities/board.dart';
import '../repositories/board_repository.dart';

class GetBoards {
  GetBoards({required this.repository});

  final BoardRepository repository;

  Future<List<Board>> call() => repository.getBoards();
}
