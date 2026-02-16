import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/card_item.dart';
import '../../domain/usecases/get_card_by_id.dart';
import '../../domain/usecases/update_card.dart';
import 'card_details_state.dart';

class CardDetailsCubit extends Cubit<CardDetailsState> {
  CardDetailsCubit({
    required GetCardById getCardById,
    required UpdateCard updateCard,
  })  : _getCardById = getCardById,
        _updateCard = updateCard,
        super(const CardDetailsState.initial());

  final GetCardById _getCardById;
  final UpdateCard _updateCard;

  Future<void> loadCard(String cardId) async {
    emit(const CardDetailsState.loading());
    try {
      final card = await _getCardById(cardId);
      if (card == null) {
        emit(const CardDetailsState.error(message: 'Card not found'));
        return;
      }
      emit(CardDetailsState.loaded(card: card));
    } catch (error) {
      emit(CardDetailsState.error(message: error.toString()));
    }
  }

  Future<void> updateCard(CardItem card) async {
    try {
      final updated = await _updateCard(card);
      emit(CardDetailsState.loaded(card: updated));
    } catch (error) {
      emit(CardDetailsState.error(message: error.toString()));
    }
  }
}
