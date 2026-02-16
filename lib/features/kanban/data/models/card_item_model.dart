import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/card_item.dart';

part 'card_item_model.freezed.dart';
part 'card_item_model.g.dart';

@freezed
abstract class CardItemModel with _$CardItemModel {
  const CardItemModel._();

  const factory CardItemModel({
    required String id,
    required String listId,
    required String title,
    @Default('') String description,
    @Default(<String>[]) List<String> labels,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CardItemModel;

  factory CardItemModel.fromJson(Map<String, dynamic> json) =>
      _$CardItemModelFromJson(json);

  factory CardItemModel.fromEntity(CardItem entity) => CardItemModel(
        id: entity.id,
        listId: entity.listId,
        title: entity.title,
        description: entity.description,
        labels: entity.labels,
        createdAt: entity.createdAt,
        updatedAt: entity.updatedAt,
      );

  CardItem toEntity() => CardItem(
        id: id,
        listId: listId,
        title: title,
        description: description,
        labels: labels,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}
