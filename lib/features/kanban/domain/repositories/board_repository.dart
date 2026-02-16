import '../entities/board.dart';
import '../entities/card_item.dart';
import '../entities/kanban_list.dart';

abstract class BoardRepository {
  Future<List<Board>> getBoards();
  Future<Board?> getBoardById(String id);
  Future<CardItem?> getCardById(String id);

  Future<Board> createBoard(String title);
  Future<Board> updateBoard(Board board);
  Future<void> deleteBoard(String id);

  Future<KanbanList> addListToBoard({
    required String boardId,
    required String title,
  });
  Future<KanbanList> updateList(KanbanList list);
  Future<void> deleteList({
    required String boardId,
    required String listId,
  });

  Future<CardItem> addCardToList({
    required String boardId,
    required String listId,
    required String title,
    String description,
    List<String> labels,
  });
  Future<CardItem> updateCard(CardItem card);
  Future<void> deleteCard({
    required String boardId,
    required String listId,
    required String cardId,
  });

  Future<void> moveCard({
    required String boardId,
    required String fromListId,
    required String toListId,
    required String cardId,
    required int toIndex,
  });

  Future<void> reorderLists({
    required String boardId,
    required int oldIndex,
    required int newIndex,
  });

  Future<void> reorderCards({
    required String boardId,
    required String listId,
    required int oldIndex,
    required int newIndex,
  });
}
