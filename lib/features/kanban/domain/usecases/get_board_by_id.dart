import '../entities/board.dart';
import '../repositories/board_repository.dart';

class GetBoardById {
  GetBoardById({required this.repository});

  final BoardRepository repository;

  Future<Board?> call(String id) => repository.getBoardById(id);
}
