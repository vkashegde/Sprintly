import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/board_model.dart';

abstract class BoardLocalDataSource {
  Future<List<BoardModel>> getBoards();
  Future<void> saveBoards(List<BoardModel> boards);
}

class BoardLocalDataSourceImpl implements BoardLocalDataSource {
  BoardLocalDataSourceImpl({required this.sharedPreferences});

  final SharedPreferences sharedPreferences;
  List<BoardModel>? _cache;

  static const _storageKey = 'kanban_boards_v1';

  @override
  Future<List<BoardModel>> getBoards() async {
    if (_cache != null) {
      return List<BoardModel>.from(_cache!);
    }
    final raw = sharedPreferences.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      _cache = <BoardModel>[];
      return <BoardModel>[];
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    final boards = decoded
        .map((item) => BoardModel.fromJson(item as Map<String, dynamic>))
        .toList();
    _cache = boards;
    return List<BoardModel>.from(boards);
  }

  @override
  Future<void> saveBoards(List<BoardModel> boards) async {
    _cache = List<BoardModel>.from(boards);
    final json = jsonEncode(boards.map((board) => board.toJson()).toList());
    await sharedPreferences.setString(_storageKey, json);
  }
}
