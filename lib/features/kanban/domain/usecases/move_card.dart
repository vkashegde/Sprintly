import '../repositories/board_repository.dart';

class MoveCard {
  MoveCard({required this.repository});

  final BoardRepository repository;

  Future<void> call({
    required String boardId,
    required String fromListId,
    required String toListId,
    required String cardId,
    required int toIndex,
  }) {
    return repository.moveCard(
      boardId: boardId,
      fromListId: fromListId,
      toListId: toListId,
      cardId: cardId,
      toIndex: toIndex,
    );
  }
}
