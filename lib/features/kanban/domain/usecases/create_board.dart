import '../entities/board.dart';
import '../repositories/board_repository.dart';

class CreateBoard {
  CreateBoard({required this.repository});

  final BoardRepository repository;

  Future<Board> call(String title) => repository.createBoard(title);
}
