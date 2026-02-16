import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/board.dart';

part 'board_state.freezed.dart';

enum BoardViewMode { board, table, timeline }

@freezed
class BoardState with _$BoardState {
  const factory BoardState.initial() = _Initial;
  const factory BoardState.loading() = _Loading;
  const factory BoardState.loaded({
    required Board board,
    @Default(BoardViewMode.board) BoardViewMode viewMode,
  }) = _Loaded;
  const factory BoardState.error({required String message}) = _Error;
}
