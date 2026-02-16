import 'package:freezed_annotation/freezed_annotation.dart';

part 'card_item.freezed.dart';
part 'card_item.g.dart';

@freezed
abstract class CardItem with _$CardItem {
  const CardItem._();

  const factory CardItem({
    required String id,
    required String listId,
    required String title,
    @Default('') String description,
    @Default(<String>[]) List<String> labels,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CardItem;

  factory CardItem.fromJson(Map<String, dynamic> json) =>
      _$CardItemFromJson(json);
}
