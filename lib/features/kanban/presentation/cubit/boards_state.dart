import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/board.dart';

part 'boards_state.freezed.dart';

@freezed
class BoardsState with _$BoardsState {
  const factory BoardsState.initial() = _Initial;
  const factory BoardsState.loading() = _Loading;
  const factory BoardsState.loaded({required List<Board> boards}) = _Loaded;
  const factory BoardsState.error({required String message}) = _Error;
}
