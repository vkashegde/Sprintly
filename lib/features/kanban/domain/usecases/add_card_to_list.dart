import '../entities/card_item.dart';
import '../repositories/board_repository.dart';

class AddCardToList {
  AddCardToList({required this.repository});

  final BoardRepository repository;

  Future<CardItem> call({
    required String boardId,
    required String listId,
    required String title,
    String description = '',
    List<String> labels = const <String>[],
  }) {
    return repository.addCardToList(
      boardId: boardId,
      listId: listId,
      title: title,
      description: description,
      labels: labels,
    );
  }
}
