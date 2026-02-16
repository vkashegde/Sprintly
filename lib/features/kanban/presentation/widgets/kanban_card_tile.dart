import 'package:flutter/material.dart';

import '../../domain/entities/card_item.dart';

class KanbanCardTile extends StatelessWidget {
  const KanbanCardTile({
    super.key,
    required this.card,
    this.onTap,
    this.isDragTarget = false,
  });

  final CardItem card;
  final VoidCallback? onTap;
  final bool isDragTarget;

  Color _labelColor(String label) {
    final colors = [
      const Color(0xFFEEF2FF),
      const Color(0xFFFEE2E2),
      const Color(0xFFDCFCE7),
      const Color(0xFFFFEDD5),
      const Color(0xFFE0F2FE),
    ];
    return colors[label.hashCode.abs() % colors.length];
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: isDragTarget
            ? Border.all(color: scheme.primary.withOpacity(0.5), width: 1.2)
            : null,
      ),
      child: Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (card.labels.isNotEmpty) ...[
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: card.labels
                        .map(
                          (label) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _labelColor(label),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              label,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 8),
                ],
                Text(
                  card.title,
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                if (card.description.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    card.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
                const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 14,
                      color: scheme.outline,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _formatDate(card.updatedAt),
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: scheme.outline),
                    ),
                    const Spacer(),
                    const CircleAvatar(
                      radius: 10,
                      backgroundColor: Color(0xFFE5E7EB),
                      child: Icon(Icons.person, size: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
