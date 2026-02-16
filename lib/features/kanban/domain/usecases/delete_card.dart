import '../repositories/board_repository.dart';

class DeleteCard {
  DeleteCard({required this.repository});

  final BoardRepository repository;

  Future<void> call({
    required String boardId,
    required String listId,
    required String cardId,
  }) {
    return repository.deleteCard(
      boardId: boardId,
      listId: listId,
      cardId: cardId,
    );
  }
}
