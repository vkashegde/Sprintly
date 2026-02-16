import 'package:uuid/uuid.dart';

import '../../domain/entities/board.dart';
import '../../domain/entities/card_item.dart';
import '../../domain/entities/kanban_list.dart';
import '../../domain/repositories/board_repository.dart';
import '../datasources/board_local_data_source.dart';
import '../models/board_model.dart';
import '../models/card_item_model.dart';
import '../models/kanban_list_model.dart';

class LocalBoardRepositoryImpl implements BoardRepository {
  LocalBoardRepositoryImpl({required this.localDataSource});

  final BoardLocalDataSource localDataSource;
  final Uuid _uuid = const Uuid();

  @override
  Future<List<Board>> getBoards() async {
    final boards = await localDataSource.getBoards();
    return boards.map((board) => board.toEntity()).toList();
  }

  @override
  Future<Board?> getBoardById(String id) async {
    final boards = await localDataSource.getBoards();
    final board = boards.where((board) => board.id == id).toList();
    if (board.isEmpty) {
      return null;
    }
    return board.first.toEntity();
  }

  @override
  Future<CardItem?> getCardById(String id) async {
    final boards = await localDataSource.getBoards();
    for (final board in boards) {
      for (final list in board.lists) {
        for (final card in list.cards) {
          if (card.id == id) {
            return card.toEntity();
          }
        }
      }
    }
    return null;
  }

  @override
  Future<Board> createBoard(String title) async {
    final boards = await localDataSource.getBoards();
    final now = DateTime.now();
    final defaultListTitles = <String>[
      'Backlog',
      'Todo',
      'In Progress',
      'Done',
      'Closed',
    ];
    final defaultLists = defaultListTitles
        .map(
          (listTitle) => KanbanListModel(
            id: _uuid.v4(),
            boardId: '',
            title: listTitle,
            cards: const <CardItemModel>[],
            createdAt: now,
            updatedAt: now,
          ),
        )
        .toList();
    final board = BoardModel(
      id: _uuid.v4(),
      title: title,
      lists: defaultLists,
      createdAt: now,
      updatedAt: now,
    );
    final boardWithLists = board.copyWith(
      lists: defaultLists
          .map((list) => list.copyWith(boardId: board.id))
          .toList(),
    );
    final updatedBoards = [...boards, boardWithLists];
    await localDataSource.saveBoards(updatedBoards);
    return boardWithLists.toEntity();
  }

  @override
  Future<Board> updateBoard(Board board) async {
    final boards = await localDataSource.getBoards();
    final updatedBoard = BoardModel.fromEntity(
      board.copyWith(updatedAt: DateTime.now()),
    );
    final updatedBoards = boards
        .map((item) => item.id == board.id ? updatedBoard : item)
        .toList();
    await localDataSource.saveBoards(updatedBoards);
    return updatedBoard.toEntity();
  }

  @override
  Future<void> deleteBoard(String id) async {
    final boards = await localDataSource.getBoards();
    final updatedBoards = boards.where((board) => board.id != id).toList();
    await localDataSource.saveBoards(updatedBoards);
  }

  @override
  Future<KanbanList> addListToBoard({
    required String boardId,
    required String title,
  }) async {
    final boards = await localDataSource.getBoards();
    final index = boards.indexWhere((board) => board.id == boardId);
    if (index == -1) {
      throw StateError('Board not found');
    }
    final board = boards[index];
    final now = DateTime.now();
    final list = KanbanListModel(
      id: _uuid.v4(),
      boardId: boardId,
      title: title,
      cards: const <CardItemModel>[],
      createdAt: now,
      updatedAt: now,
    );
    final updatedBoard = board.copyWith(
      lists: [...board.lists, list],
      updatedAt: now,
    );
    final updatedBoards = [...boards]..[index] = updatedBoard;
    await localDataSource.saveBoards(updatedBoards);
    return list.toEntity();
  }

  @override
  Future<KanbanList> updateList(KanbanList list) async {
    final boards = await localDataSource.getBoards();
    final boardIndex = boards.indexWhere((board) => board.id == list.boardId);
    if (boardIndex == -1) {
      throw StateError('Board not found');
    }
    final board = boards[boardIndex];
    final updatedList = KanbanListModel.fromEntity(
      list.copyWith(updatedAt: DateTime.now()),
    );
    final updatedLists = board.lists
        .map((item) => item.id == list.id ? updatedList : item)
        .toList();
    final updatedBoard =
        board.copyWith(lists: updatedLists, updatedAt: DateTime.now());
    final updatedBoards = [...boards]..[boardIndex] = updatedBoard;
    await localDataSource.saveBoards(updatedBoards);
    return updatedList.toEntity();
  }

  @override
  Future<void> deleteList({
    required String boardId,
    required String listId,
  }) async {
    final boards = await localDataSource.getBoards();
    final boardIndex = boards.indexWhere((board) => board.id == boardId);
    if (boardIndex == -1) {
      throw StateError('Board not found');
    }
    final board = boards[boardIndex];
    final updatedLists = board.lists.where((list) => list.id != listId).toList();
    final updatedBoard =
        board.copyWith(lists: updatedLists, updatedAt: DateTime.now());
    final updatedBoards = [...boards]..[boardIndex] = updatedBoard;
    await localDataSource.saveBoards(updatedBoards);
  }

  @override
  Future<CardItem> addCardToList({
    required String boardId,
    required String listId,
    required String title,
    String description = '',
    List<String> labels = const <String>[],
  }) async {
    final boards = await localDataSource.getBoards();
    final boardIndex = boards.indexWhere((board) => board.id == boardId);
    if (boardIndex == -1) {
      throw StateError('Board not found');
    }
    final board = boards[boardIndex];
    final listIndex = board.lists.indexWhere((list) => list.id == listId);
    if (listIndex == -1) {
      throw StateError('List not found');
    }
    final now = DateTime.now();
    final card = CardItemModel(
      id: _uuid.v4(),
      listId: listId,
      title: title,
      description: description,
      labels: labels,
      createdAt: now,
      updatedAt: now,
    );
    final list = board.lists[listIndex];
    final updatedList = list.copyWith(
      cards: [...list.cards, card],
      updatedAt: now,
    );
    final updatedLists = [...board.lists]..[listIndex] = updatedList;
    final updatedBoard =
        board.copyWith(lists: updatedLists, updatedAt: now);
    final updatedBoards = [...boards]..[boardIndex] = updatedBoard;
    await localDataSource.saveBoards(updatedBoards);
    return card.toEntity();
  }

  @override
  Future<CardItem> updateCard(CardItem card) async {
    final boards = await localDataSource.getBoards();
    for (var boardIndex = 0; boardIndex < boards.length; boardIndex++) {
      final board = boards[boardIndex];
      final listIndex = board.lists.indexWhere((list) => list.id == card.listId);
      if (listIndex == -1) {
        continue;
      }
      final list = board.lists[listIndex];
      final cardIndex = list.cards.indexWhere((item) => item.id == card.id);
      if (cardIndex == -1) {
        continue;
      }
      final updatedCard = CardItemModel.fromEntity(
        card.copyWith(updatedAt: DateTime.now()),
      );
      final updatedCards = [...list.cards]..[cardIndex] = updatedCard;
      final updatedList =
          list.copyWith(cards: updatedCards, updatedAt: DateTime.now());
      final updatedLists = [...board.lists]..[listIndex] = updatedList;
      final updatedBoard =
          board.copyWith(lists: updatedLists, updatedAt: DateTime.now());
      final updatedBoards = [...boards]..[boardIndex] = updatedBoard;
      await localDataSource.saveBoards(updatedBoards);
      return updatedCard.toEntity();
    }
    throw StateError('Card not found');
  }

  @override
  Future<void> deleteCard({
    required String boardId,
    required String listId,
    required String cardId,
  }) async {
    final boards = await localDataSource.getBoards();
    final boardIndex = boards.indexWhere((board) => board.id == boardId);
    if (boardIndex == -1) {
      throw StateError('Board not found');
    }
    final board = boards[boardIndex];
    final listIndex = board.lists.indexWhere((list) => list.id == listId);
    if (listIndex == -1) {
      throw StateError('List not found');
    }
    final list = board.lists[listIndex];
    final updatedCards = list.cards.where((card) => card.id != cardId).toList();
    final updatedList =
        list.copyWith(cards: updatedCards, updatedAt: DateTime.now());
    final updatedLists = [...board.lists]..[listIndex] = updatedList;
    final updatedBoard =
        board.copyWith(lists: updatedLists, updatedAt: DateTime.now());
    final updatedBoards = [...boards]..[boardIndex] = updatedBoard;
    await localDataSource.saveBoards(updatedBoards);
  }

  @override
  Future<void> moveCard({
    required String boardId,
    required String fromListId,
    required String toListId,
    required String cardId,
    required int toIndex,
  }) async {
    final boards = await localDataSource.getBoards();
    final boardIndex = boards.indexWhere((board) => board.id == boardId);
    if (boardIndex == -1) {
      throw StateError('Board not found');
    }
    final board = boards[boardIndex];
    final fromListIndex =
        board.lists.indexWhere((list) => list.id == fromListId);
    final toListIndex = board.lists.indexWhere((list) => list.id == toListId);
    if (fromListIndex == -1 || toListIndex == -1) {
      throw StateError('List not found');
    }

    final fromList = board.lists[fromListIndex];
    final cardIndex =
        fromList.cards.indexWhere((card) => card.id == cardId);
    if (cardIndex == -1) {
      throw StateError('Card not found');
    }

    final card = fromList.cards[cardIndex];
    final updatedFromCards = [...fromList.cards]..removeAt(cardIndex);
    final updatedFromList = fromList.copyWith(
      cards: updatedFromCards,
      updatedAt: DateTime.now(),
    );

    final toList = board.lists[toListIndex];
    final updatedCard = card.copyWith(
      listId: toListId,
      updatedAt: DateTime.now(),
    );
    final safeIndex = toIndex.clamp(0, toList.cards.length);
    final updatedToCards = [...toList.cards]..insert(safeIndex, updatedCard);
    final updatedToList = toList.copyWith(
      cards: updatedToCards,
      updatedAt: DateTime.now(),
    );

    final updatedLists = [...board.lists]
      ..[fromListIndex] = updatedFromList
      ..[toListIndex] = updatedToList;
    final updatedBoard =
        board.copyWith(lists: updatedLists, updatedAt: DateTime.now());
    final updatedBoards = [...boards]..[boardIndex] = updatedBoard;
    await localDataSource.saveBoards(updatedBoards);
  }

  @override
  Future<void> reorderLists({
    required String boardId,
    required int oldIndex,
    required int newIndex,
  }) async {
    final boards = await localDataSource.getBoards();
    final boardIndex = boards.indexWhere((board) => board.id == boardId);
    if (boardIndex == -1) {
      throw StateError('Board not found');
    }
    final board = boards[boardIndex];
    final lists = [...board.lists];
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    final item = lists.removeAt(oldIndex);
    lists.insert(newIndex, item);
    final updatedBoard =
        board.copyWith(lists: lists, updatedAt: DateTime.now());
    final updatedBoards = [...boards]..[boardIndex] = updatedBoard;
    await localDataSource.saveBoards(updatedBoards);
  }

  @override
  Future<void> reorderCards({
    required String boardId,
    required String listId,
    required int oldIndex,
    required int newIndex,
  }) async {
    final boards = await localDataSource.getBoards();
    final boardIndex = boards.indexWhere((board) => board.id == boardId);
    if (boardIndex == -1) {
      throw StateError('Board not found');
    }
    final board = boards[boardIndex];
    final listIndex = board.lists.indexWhere((list) => list.id == listId);
    if (listIndex == -1) {
      throw StateError('List not found');
    }
    final list = board.lists[listIndex];
    final cards = [...list.cards];
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    final item = cards.removeAt(oldIndex);
    cards.insert(newIndex, item);
    final updatedList =
        list.copyWith(cards: cards, updatedAt: DateTime.now());
    final updatedLists = [...board.lists]..[listIndex] = updatedList;
    final updatedBoard =
        board.copyWith(lists: updatedLists, updatedAt: DateTime.now());
    final updatedBoards = [...boards]..[boardIndex] = updatedBoard;
    await localDataSource.saveBoards(updatedBoards);
  }
}
