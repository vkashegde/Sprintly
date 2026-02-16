import 'package:flutter/material.dart';

class KanbanTopBar extends StatelessWidget {
  const KanbanTopBar({
    super.key,
    required this.title,
    this.subtitle,
    this.searchHint = 'Search boards or tasks...',
    this.actions = const [],
  });

  final String title;
  final String? subtitle;
  final String searchHint;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: scheme.outlineVariant.withOpacity(0.6)),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.view_kanban, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: scheme.outline),
                ),
            ],
          ),
          const Spacer(),
          SizedBox(
            width: 320,
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: searchHint,
                isDense: true,
              ),
            ),
          ),
          const SizedBox(width: 16),
          ...actions,
        ],
      ),
    );
  }
}
