import '../entities/card_item.dart';
import '../repositories/board_repository.dart';

class GetCardById {
  GetCardById({required this.repository});

  final BoardRepository repository;

  Future<CardItem?> call(String id) => repository.getCardById(id);
}
