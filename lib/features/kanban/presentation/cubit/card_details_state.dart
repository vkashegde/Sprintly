import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/card_item.dart';

part 'card_details_state.freezed.dart';

@freezed
class CardDetailsState with _$CardDetailsState {
  const factory CardDetailsState.initial() = _Initial;
  const factory CardDetailsState.loading() = _Loading;
  const factory CardDetailsState.loaded({required CardItem card}) = _Loaded;
  const factory CardDetailsState.error({required String message}) = _Error;
}
