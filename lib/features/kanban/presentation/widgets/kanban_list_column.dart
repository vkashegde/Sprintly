import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dialogs.dart';
import '../../domain/entities/kanban_list.dart';
import '../cubit/board_cubit.dart';
import 'card_details_dialog.dart';
import 'kanban_card_tile.dart';

class CardDragData {
  const CardDragData({
    required this.cardId,
    required this.listId,
    required this.fromIndex,
  });

  final String cardId;
  final String listId;
  final int fromIndex;
}

class KanbanListColumn extends StatelessWidget {
  const KanbanListColumn({
    super.key,
    required this.list,
    required this.dragHandle,
  });

  final KanbanList list;
  final Widget dragHandle;

  Future<void> _addCard(BuildContext context) async {
    final title = await showTextInputDialog(
      context: context,
      title: 'Add card',
      confirmText: 'Add',
      hintText: 'Card title',
    );
    if (title == null) return;
    await context.read<BoardCubit>().addCard(
          listId: list.id,
          title: title,
        );
  }

  Future<void> _editList(BuildContext context) async {
    final title = await showTextInputDialog(
      context: context,
      title: 'Rename list',
      confirmText: 'Save',
      initialValue: list.title,
    );
    if (title == null || title.trim().isEmpty) return;
    await context.read<BoardCubit>().updateList(
          list.copyWith(title: title.trim()),
        );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF4F7FB),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: scheme.outlineVariant.withOpacity(0.4)),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  list.title,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFE9EEF5),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '${list.cards.length}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              const SizedBox(width: 6),
              Opacity(opacity: 0.4, child: dragHandle),
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'rename') {
                    _editList(context);
                  } else if (value == 'delete') {
                    context.read<BoardCubit>().deleteList(list.id);
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(value: 'rename', child: Text('Rename')),
                  PopupMenuItem(value: 'delete', child: Text('Delete')),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: list.cards.isEmpty
                ? DragTarget<CardDragData>(
                    onWillAccept: (data) => data != null,
                    onAcceptWithDetails: (details) {
                      final data = details.data;
                      if (data.listId == list.id) {
                        return;
                      }
                      context.read<BoardCubit>().moveCard(
                            fromListId: data.listId,
                            toListId: list.id,
                            cardId: data.cardId,
                            toIndex: 0,
                          );
                    },
                    builder: (context, candidate, rejected) => Center(
                      child: Text(
                        'Drop cards here',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: scheme.outline),
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: list.cards.length + 1,
                    itemBuilder: (context, index) {
                      if (index == list.cards.length) {
                        return DragTarget<CardDragData>(
                          onWillAccept: (data) => data != null,
                          onAcceptWithDetails: (details) {
                            final data = details.data;
                            if (data.listId == list.id) {
                              context.read<BoardCubit>().reorderCards(
                                    listId: list.id,
                                    oldIndex: data.fromIndex,
                                    newIndex: list.cards.length,
                                  );
                            } else {
                              context.read<BoardCubit>().moveCard(
                                    fromListId: data.listId,
                                    toListId: list.id,
                                    cardId: data.cardId,
                                    toIndex: list.cards.length,
                                  );
                            }
                          },
                          builder: (context, candidate, rejected) => SizedBox(
                            height: 20,
                            child: Center(
                              child: candidate.isNotEmpty
                                  ? Container(
                                      height: 4,
                                      width: 80,
                                      decoration: BoxDecoration(
                                        color: scheme.primary,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                          ),
                        );
                      }
                      final card = list.cards[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: DragTarget<CardDragData>(
                          onWillAccept: (data) =>
                              data != null && data.cardId != card.id,
                          onAcceptWithDetails: (details) {
                            final data = details.data;
                            if (data.listId == list.id) {
                              context.read<BoardCubit>().reorderCards(
                                    listId: list.id,
                                    oldIndex: data.fromIndex,
                                    newIndex: index,
                                  );
                            } else {
                              context.read<BoardCubit>().moveCard(
                                    fromListId: data.listId,
                                    toListId: list.id,
                                    cardId: data.cardId,
                                    toIndex: index,
                                  );
                            }
                          },
                          builder: (context, candidate, rejected) {
                            return Draggable<CardDragData>(
                              data: CardDragData(
                                cardId: card.id,
                                listId: list.id,
                                fromIndex: index,
                              ),
                              affinity: Axis.horizontal,
                              feedback: SizedBox(
                                width: 260,
                                child: Material(
                                  color: Colors.transparent,
                                  child: KanbanCardTile(
                                    card: card,
                                    isDragTarget: true,
                                  ),
                                ),
                              ),
                              childWhenDragging: Opacity(
                                opacity: 0.35,
                                child: KanbanCardTile(card: card),
                              ),
                              child: KanbanCardTile(
                                card: card,
                                isDragTarget: candidate.isNotEmpty,
                                onTap: () => showDialog<void>(
                                  context: context,
                                  barrierColor:
                                      Colors.black.withOpacity(0.35),
                                  builder: (_) => CardDetailsDialog(
                                    card: card,
                                    listTitle: list.title,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
          const SizedBox(height: 10),
          _DashedButton(
            onPressed: () => _addCard(context),
            label: 'Add Task',
          ),
        ],
      ),
    );
  }
}

class _DashedButton extends StatelessWidget {
  const _DashedButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: CustomPaint(
        painter: _DashedBorderPainter(color: scheme.outlineVariant),
        child: Container(
          height: 40,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.add, size: 16),
              const SizedBox(width: 6),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(12),
    );
    const dashLength = 6.0;
    const dashSpace = 4.0;
    final path = Path()..addRRect(rrect);
    final metrics = path.computeMetrics();
    for (final metric in metrics) {
      double distance = 0;
      while (distance < metric.length) {
        final next = distance + dashLength;
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance = next + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
