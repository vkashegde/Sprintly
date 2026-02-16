import '../entities/card_item.dart';
import '../repositories/board_repository.dart';

class UpdateCard {
  UpdateCard({required this.repository});

  final BoardRepository repository;

  Future<CardItem> call(CardItem card) => repository.updateCard(card);
}
