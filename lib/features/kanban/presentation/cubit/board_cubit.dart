import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/board.dart';
import '../../domain/entities/card_item.dart';
import '../../domain/entities/kanban_list.dart';
import '../../domain/usecases/add_card_to_list.dart';
import '../../domain/usecases/add_list_to_board.dart';
import '../../domain/usecases/delete_card.dart';
import '../../domain/usecases/delete_list.dart';
import '../../domain/usecases/get_board_by_id.dart';
import '../../domain/usecases/move_card.dart';
import '../../domain/usecases/reorder_cards.dart';
import '../../domain/usecases/reorder_lists.dart';
import '../../domain/usecases/update_board.dart';
import '../../domain/usecases/update_card.dart';
import '../../domain/usecases/update_list.dart';
import 'board_state.dart';

class BoardCubit extends Cubit<BoardState> {
  BoardCubit({
    required GetBoardById getBoardById,
    required AddListToBoard addListToBoard,
    required UpdateList updateList,
    required DeleteList deleteList,
    required AddCardToList addCardToList,
    required UpdateCard updateCard,
    required DeleteCard deleteCard,
    required MoveCard moveCard,
    required ReorderLists reorderLists,
    required ReorderCards reorderCards,
    required UpdateBoard updateBoard,
  })  : _getBoardById = getBoardById,
        _addListToBoard = addListToBoard,
        _updateList = updateList,
        _deleteList = deleteList,
        _addCardToList = addCardToList,
        _updateCard = updateCard,
        _deleteCard = deleteCard,
        _moveCard = moveCard,
        _reorderLists = reorderLists,
        _reorderCards = reorderCards,
        _updateBoard = updateBoard,
        super(const BoardState.initial());

  final GetBoardById _getBoardById;
  final AddListToBoard _addListToBoard;
  final UpdateList _updateList;
  final DeleteList _deleteList;
  final AddCardToList _addCardToList;
  final UpdateCard _updateCard;
  final DeleteCard _deleteCard;
  final MoveCard _moveCard;
  final ReorderLists _reorderLists;
  final ReorderCards _reorderCards;
  final UpdateBoard _updateBoard;

  Board? _currentBoard() => state.maybeWhen(
        loaded: (board, viewMode) => board,
        orElse: () => null,
      );

  BoardViewMode _currentViewMode() => state.maybeWhen(
        loaded: (board, viewMode) => viewMode,
        orElse: () => BoardViewMode.board,
      );

  Future<void> loadBoard(String boardId) async {
    emit(const BoardState.loading());
    try {
      final board = await _getBoardById(boardId);
      if (board == null) {
        emit(const BoardState.error(message: 'Board not found'));
        return;
      }
      emit(BoardState.loaded(board: board, viewMode: _currentViewMode()));
    } catch (error) {
      emit(BoardState.error(message: error.toString()));
    }
  }

  Future<void> updateBoardTitle(String title) async {
    final board = _currentBoard();
    if (board == null) return;
    final updated = board.copyWith(
      title: title,
      updatedAt: DateTime.now(),
    );
    try {
      await _updateBoard(updated);
      emit(BoardState.loaded(board: updated, viewMode: _currentViewMode()));
    } catch (error) {
      emit(BoardState.error(message: error.toString()));
    }
  }

  void setViewMode(BoardViewMode mode) {
    final board = _currentBoard();
    if (board == null) return;
    emit(BoardState.loaded(board: board, viewMode: mode));
  }

  Future<void> addList(String title) async {
    final board = _currentBoard();
    if (board == null) return;
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;
    try {
      await _addListToBoard(boardId: board.id, title: trimmed);
      await loadBoard(board.id);
    } catch (error) {
      emit(BoardState.error(message: error.toString()));
    }
  }

  Future<void> updateList(KanbanList list) async {
    final board = _currentBoard();
    if (board == null) return;
    try {
      await _updateList(list);
      await loadBoard(board.id);
    } catch (error) {
      emit(BoardState.error(message: error.toString()));
    }
  }

  Future<void> deleteList(String listId) async {
    final board = _currentBoard();
    if (board == null) return;
    try {
      await _deleteList(boardId: board.id, listId: listId);
      await loadBoard(board.id);
    } catch (error) {
      emit(BoardState.error(message: error.toString()));
    }
  }

  Future<void> addCard({
    required String listId,
    required String title,
  }) async {
    final board = _currentBoard();
    if (board == null) return;
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;
    try {
      await _addCardToList(
        boardId: board.id,
        listId: listId,
        title: trimmed,
      );
      await loadBoard(board.id);
    } catch (error) {
      emit(BoardState.error(message: error.toString()));
    }
  }

  Future<void> updateCard(CardItem card) async {
    final board = _currentBoard();
    if (board == null) return;
    try {
      await _updateCard(card);
      await loadBoard(board.id);
    } catch (error) {
      emit(BoardState.error(message: error.toString()));
    }
  }

  Future<void> deleteCard({
    required String listId,
    required String cardId,
  }) async {
    final board = _currentBoard();
    if (board == null) return;
    try {
      await _deleteCard(
        boardId: board.id,
        listId: listId,
        cardId: cardId,
      );
      await loadBoard(board.id);
    } catch (error) {
      emit(BoardState.error(message: error.toString()));
    }
  }

  Future<void> moveCard({
    required String fromListId,
    required String toListId,
    required String cardId,
    required int toIndex,
  }) async {
    final board = _currentBoard();
    if (board == null) return;
    try {
      await _moveCard(
        boardId: board.id,
        fromListId: fromListId,
        toListId: toListId,
        cardId: cardId,
        toIndex: toIndex,
      );
      await loadBoard(board.id);
    } catch (error) {
      emit(BoardState.error(message: error.toString()));
    }
  }

  Future<void> reorderLists(int oldIndex, int newIndex) async {
    final board = _currentBoard();
    if (board == null) return;
    try {
      await _reorderLists(
        boardId: board.id,
        oldIndex: oldIndex,
        newIndex: newIndex,
      );
      await loadBoard(board.id);
    } catch (error) {
      emit(BoardState.error(message: error.toString()));
    }
  }

  Future<void> reorderCards({
    required String listId,
    required int oldIndex,
    required int newIndex,
  }) async {
    final board = _currentBoard();
    if (board == null) return;
    try {
      await _reorderCards(
        boardId: board.id,
        listId: listId,
        oldIndex: oldIndex,
        newIndex: newIndex,
      );
      await loadBoard(board.id);
    } catch (error) {
      emit(BoardState.error(message: error.toString()));
    }
  }
}
