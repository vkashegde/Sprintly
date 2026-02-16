import '../entities/board.dart';
import '../repositories/board_repository.dart';

class UpdateBoard {
  UpdateBoard({required this.repository});

  final BoardRepository repository;

  Future<Board> call(Board board) => repository.updateBoard(board);
}
