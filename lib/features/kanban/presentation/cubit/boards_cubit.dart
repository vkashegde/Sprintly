import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/board.dart';
import '../../domain/usecases/create_board.dart';
import '../../domain/usecases/delete_board.dart';
import '../../domain/usecases/get_boards.dart';
import '../../domain/usecases/update_board.dart';
import 'boards_state.dart';

class BoardsCubit extends Cubit<BoardsState> {
  BoardsCubit({
    required GetBoards getBoards,
    required CreateBoard createBoard,
    required UpdateBoard updateBoard,
    required DeleteBoard deleteBoard,
  }) : _getBoards = getBoards,
       _createBoard = createBoard,
       _updateBoard = updateBoard,
       _deleteBoard = deleteBoard,
       super(const BoardsState.initial());

  final GetBoards _getBoards;
  final CreateBoard _createBoard;
  final UpdateBoard _updateBoard;
  final DeleteBoard _deleteBoard;

  Future<void> loadBoards() async {
    emit(const BoardsState.loading());
    try {
      final boards = await _getBoards();
      emit(BoardsState.loaded(boards: boards));
    } catch (error) {
      emit(BoardsState.error(message: error.toString()));
    }
  }

  Future<void> createBoard(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      return;
    }
    try {
      await _createBoard(trimmed);
      await loadBoards();
    } catch (error) {
      emit(BoardsState.error(message: error.toString()));
    }
  }

  Future<void> updateBoard(Board board) async {
    try {
      await _updateBoard(board);
      await loadBoards();
    } catch (error) {
      emit(BoardsState.error(message: error.toString()));
    }
  }

  Future<void> deleteBoard(String id) async {
    try {
      await _deleteBoard(id);
      await loadBoards();
    } catch (error) {
      emit(BoardsState.error(message: error.toString()));
    }
  }
}
