import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/dialogs.dart';
import '../../domain/entities/board.dart';
import '../cubit/board_cubit.dart';
import '../cubit/board_state.dart';
import '../widgets/empty_state.dart';
import '../widgets/kanban_list_column.dart';

class BoardPage extends StatelessWidget {
  const BoardPage({super.key, required this.boardId});

  final String boardId;

  Future<void> _addList(BuildContext context) async {
    final title = await showTextInputDialog(
      context: context,
      title: 'Add list',
      confirmText: 'Add',
      hintText: 'List name',
    );
    if (title == null) return;
    await context.read<BoardCubit>().addList(title);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: Column(
        children: [
          BlocBuilder<BoardCubit, BoardState>(
            builder: (context, state) => _BoardTopBar(
              title: state.maybeWhen(
                loaded: (board, viewMode) => board.title,
                orElse: () => 'Board',
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<BoardCubit, BoardState>(
              builder: (context, state) {
                return state.when(
                  initial: () => const SizedBox.shrink(),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (message) => EmptyState(
                    title: 'Board unavailable',
                    message: message,
                    action: FilledButton(
                      onPressed: () =>
                          context.read<BoardCubit>().loadBoard(boardId),
                      child: const Text('Retry'),
                    ),
                  ),
                  loaded: (board, viewMode) {
                    return Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              InkWell(
                                onTap: () => context.go('/'),
                                borderRadius: BorderRadius.circular(8),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                  child: Text(
                                    'Projects',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: scheme.primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                Icons.chevron_right,
                                size: 16,
                                color: scheme.outline,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                board.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              const SizedBox(width: 16),
                              SizedBox(
                                width: 80,
                                child: Stack(
                                  children: const [
                                    CircleAvatar(
                                      radius: 12,
                                      backgroundColor: Color(0xFFEFF3F9),
                                      child: Icon(Icons.person, size: 14),
                                    ),
                                    Positioned(
                                      left: 18,
                                      child: CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Color(0xFFEFF3F9),
                                        child: Icon(Icons.person, size: 14),
                                      ),
                                    ),
                                    Positioned(
                                      left: 36,
                                      child: CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Color(0xFFEFF3F9),
                                        child: Text('+12'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              _ViewTab(
                                label: 'Board',
                                icon: Icons.view_kanban_outlined,
                                isSelected: viewMode == BoardViewMode.board,
                                onPressed: () => context
                                    .read<BoardCubit>()
                                    .setViewMode(BoardViewMode.board),
                              ),
                              const SizedBox(width: 8),
                              _ViewTab(
                                label: 'Table',
                                icon: Icons.table_rows_outlined,
                                isSelected: viewMode == BoardViewMode.table,
                                onPressed: () => context
                                    .read<BoardCubit>()
                                    .setViewMode(BoardViewMode.table),
                              ),
                              const SizedBox(width: 8),
                              _ViewTab(
                                label: 'Timeline',
                                icon: Icons.timeline_outlined,
                                isSelected: viewMode == BoardViewMode.timeline,
                                onPressed: () => context
                                    .read<BoardCubit>()
                                    .setViewMode(BoardViewMode.timeline),
                              ),
                              const Spacer(),
                              FilledButton.icon(
                                onPressed: () => _addList(context),
                                icon: const Icon(Icons.add),
                                label: const Text('New Task'),
                              ),
                              const SizedBox(width: 8),
                              OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.all(12),
                                ),
                                child: const Icon(Icons.filter_list),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Expanded(
                            child: viewMode == BoardViewMode.table
                                ? _TableView(board: board)
                                : viewMode == BoardViewMode.timeline
                                    ? _TimelineView(board: board)
                                    : board.lists.isEmpty
                                        ? EmptyState(
                                            title: 'No lists yet',
                                            message:
                                                'Add your first list to start organizing cards.',
                                            action: FilledButton(
                                              onPressed: () =>
                                                  _addList(context),
                                              child: const Text('Add list'),
                                            ),
                                          )
                                        : ReorderableListView.builder(
                                            scrollDirection: Axis.horizontal,
                                            onReorder: (oldIndex, newIndex) {
                                              context
                                                  .read<BoardCubit>()
                                                  .reorderLists(
                                                    oldIndex,
                                                    newIndex,
                                                  );
                                            },
                                            itemCount: board.lists.length,
                                            buildDefaultDragHandles: false,
                                            itemBuilder: (context, index) {
                                              final list = board.lists[index];
                                              return Padding(
                                                key: ValueKey(list.id),
                                                padding:
                                                    const EdgeInsets.only(
                                                  right: 16,
                                                ),
                                                child: SizedBox(
                                                  width: 280,
                                                  child: KanbanListColumn(
                                                    list: list,
                                                    dragHandle:
                                                        ReorderableDragStartListener(
                                                      index: index,
                                                      child: const Padding(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                          horizontal: 4,
                                                        ),
                                                        child: Icon(
                                                          Icons.drag_handle,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ViewTab extends StatelessWidget {
  const _ViewTab({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? const Color(0xFF2B7CD3) : const Color(0xFF4B5563);
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? const Color(0xFF2B7CD3) : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: color,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BoardTopBar extends StatelessWidget {
  const _BoardTopBar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 24),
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
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(width: 24),
          _TopNavTab(
            label: 'Dashboard',
            onTap: () => context.go('/'),
          ),
          const _TopNavTab(label: 'Boards', isSelected: true),
          const _TopNavTab(label: 'Teams'),
          const _TopNavTab(label: 'Reports'),
          const Spacer(),
          SizedBox(
            width: 260,
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search tasks...',
                isDense: true,
              ),
            ),
          ),
          const SizedBox(width: 12),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
          ),
          const CircleAvatar(
            radius: 16,
            backgroundColor: Color(0xFFFFE4D5),
            child: Text('V'),
          ),
        ],
      ),
    );
  }
}

class _TopNavTab extends StatelessWidget {
  const _TopNavTab({
    required this.label,
    this.isSelected = false,
    this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected
                        ? const Color(0xFF2B7CD3)
                        : const Color(0xFF4B5563),
                  ),
            ),
            if (isSelected)
              Container(
                margin: const EdgeInsets.only(top: 6),
                height: 2,
                width: 32,
                color: const Color(0xFF2B7CD3),
              ),
          ],
        ),
      ),
    );
  }
}

class _TableView extends StatelessWidget {
  const _TableView({required this.board});

  final Board board;

  String _formatDate(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }

  String _priorityForCard(String title, List<String> labels) {
    final text = '${labels.join(' ')} $title'.toLowerCase();
    if (text.contains('high')) return 'High';
    if (text.contains('medium')) return 'Medium';
    if (text.contains('low')) return 'Low';
    return 'Medium';
  }

  Color _priorityColor(String priority) {
    switch (priority) {
      case 'High':
        return const Color(0xFFFEE2E2);
      case 'Low':
        return const Color(0xFFDCFCE7);
      default:
        return const Color(0xFFFFEDD5);
    }
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'in progress':
        return const Color(0xFFE0E7FF);
      case 'todo':
        return const Color(0xFFFFF4CC);
      case 'done':
        return const Color(0xFFDCFCE7);
      case 'review':
        return const Color(0xFFE9D5FF);
      default:
        return const Color(0xFFEFF3F9);
    }
  }

  String _assigneeInitials(String title) {
    final parts = title.trim().split(' ');
    if (parts.isEmpty) return 'U';
    final first = parts.first.isNotEmpty ? parts.first[0] : 'U';
    final last = parts.length > 1 ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rows = board.lists
        .expand((list) => list.cards.map((card) => (list, card)))
        .toList();

    if (rows.isEmpty) {
      return EmptyState(
        title: 'No cards yet',
        message: 'Add cards to see them in a table view.',
        action: FilledButton(
          onPressed: () => context.read<BoardCubit>().setViewMode(
                BoardViewMode.board,
              ),
          child: const Text('Back to board'),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.filter_list),
              label: const Text('Filters'),
            ),
            const SizedBox(width: 8),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.swap_vert),
              label: const Text('Sort'),
            ),
            const Spacer(),
            FilledButton.icon(
              onPressed: () => context.read<BoardCubit>().setViewMode(
                    BoardViewMode.board,
                  ),
              icon: const Icon(Icons.add),
              label: const Text('New Task'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          color: Colors.white,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                height: 48,
                decoration: const BoxDecoration(
                  color: Color(0xFFF5FAFF),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: Row(
                  children: [
                    Checkbox(value: false, onChanged: (_) {}),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'TASK NAME',
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    SizedBox(
                      width: 140,
                      child: Text(
                        'STATUS',
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    SizedBox(
                      width: 120,
                      child: Text(
                        'PRIORITY',
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    SizedBox(
                      width: 110,
                      child: Text(
                        'ASSIGNEE',
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    SizedBox(
                      width: 110,
                      child: Text(
                        'DUE DATE',
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              ...rows.map((row) {
                final list = row.$1;
                final card = row.$2;
                final priority = _priorityForCard(card.title, card.labels);
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  height: 64,
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFFE8EEF7)),
                    ),
                  ),
                  child: Row(
                    children: [
                      Checkbox(value: false, onChanged: (_) {}),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              card.title,
                              style: theme.textTheme.titleSmall,
                            ),
                            if (card.description.isNotEmpty)
                              Text(
                                card.description,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodySmall,
                              ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 140,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _statusColor(list.title),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              list.title,
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 120,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _priorityColor(priority),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              priority,
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 110,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: CircleAvatar(
                            radius: 16,
                            backgroundColor: const Color(0xFFEFF3F9),
                            child: Text(
                              _assigneeInitials(card.title),
                              style: theme.textTheme.bodySmall,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 110,
                        child: Text(
                          _formatDate(card.updatedAt),
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Text(
              'Showing ${rows.length} of ${rows.length} tasks',
              style: theme.textTheme.bodySmall,
            ),
            const Spacer(),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Previous'),
            ),
            const SizedBox(width: 8),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Next'),
            ),
          ],
        ),
      ],
    );
  }
}

class _TimelineView extends StatelessWidget {
  const _TimelineView({required this.board});

  final Board board;

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'in progress':
        return const Color(0xFF2B7CD3);
      case 'todo':
        return const Color(0xFFF59E0B);
      case 'done':
        return const Color(0xFF22C55E);
      default:
        return const Color(0xFF60A5FA);
    }
  }

  String _formatRange(DateTime start, DateTime end) {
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
    final startLabel = '${months[start.month - 1]} ${start.day}';
    final endLabel = '${months[end.month - 1]} ${end.day}';
    return '$startLabel - $endLabel';
  }

  DateTime _weekStart(DateTime date) {
    final weekday = date.weekday == DateTime.sunday ? 7 : date.weekday;
    return DateTime(date.year, date.month, date.day)
        .subtract(Duration(days: weekday - 1));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cards = board.lists
        .expand((list) => list.cards.map((card) => (list, card)))
        .toList();

    if (cards.isEmpty) {
      return EmptyState(
        title: 'No tasks yet',
        message: 'Add cards to see them on the timeline.',
        action: FilledButton(
          onPressed: () => context.read<BoardCubit>().setViewMode(
                BoardViewMode.board,
              ),
          child: const Text('Back to board'),
        ),
      );
    }

    final base = _weekStart(DateTime.now());
    const totalWeeks = 8;
    const leftColumnWidth = 260.0;
    const rowHeight = 68.0;
    const weekWidth = 120.0;

    return Card(
      color: Colors.white,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            height: 56,
            child: Row(
              children: [
                const SizedBox(
                  width: leftColumnWidth,
                  child: Text('Task Details'),
                ),
                const Spacer(),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'Day', label: Text('Day')),
                    ButtonSegment(value: 'Week', label: Text('Week')),
                    ButtonSegment(value: 'Month', label: Text('Month')),
                  ],
                  selected: const {'Week'},
                  onSelectionChanged: (_) {},
                ),
                const SizedBox(width: 12),
                FilledButton.icon(
                  onPressed: () => context.read<BoardCubit>().setViewMode(
                        BoardViewMode.board,
                      ),
                  icon: const Icon(Icons.add),
                  label: const Text('New Task'),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          SizedBox(
            height: 40,
            child: Row(
              children: [
                const SizedBox(width: leftColumnWidth),
                Expanded(
                  child: Row(
                    children: List.generate(totalWeeks, (index) {
                      final weekStart = base.add(Duration(days: index * 7));
                      return SizedBox(
                        width: weekWidth,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${_monthLabel(weekStart)}',
                              style: theme.textTheme.bodySmall,
                            ),
                            Text(
                              'W${index + 1}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: SingleChildScrollView(
              child: SizedBox(
                height: cards.length * rowHeight,
                child: Row(
                  children: [
                    SizedBox(
                      width: leftColumnWidth,
                      child: ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: cards.length,
                        itemBuilder: (context, index) {
                          final list = cards[index].$1;
                          final card = cards[index].$2;
                          return Container(
                            height: rowHeight,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: theme.dividerColor.withOpacity(0.6),
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        card.title,
                                        style: theme.textTheme.titleSmall,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: _statusColor(list.title)
                                              .withOpacity(0.15),
                                          borderRadius:
                                              BorderRadius.circular(999),
                                        ),
                                        child: Text(
                                          list.title,
                                          style: theme.textTheme.bodySmall,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const CircleAvatar(
                                  radius: 12,
                                  backgroundColor: Color(0xFFEFF3F9),
                                  child: Icon(Icons.person, size: 14),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: Stack(
                        children: [
                          Row(
                            children: List.generate(totalWeeks, (index) {
                              return Container(
                                width: weekWidth,
                                decoration: BoxDecoration(
                                  border: Border(
                                    right: BorderSide(
                                      color: theme.dividerColor
                                          .withOpacity(0.4),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                          Positioned.fill(
                            child: Column(
                              children: List.generate(cards.length, (index) {
                                return SizedBox(
                                  height: rowHeight,
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Builder(
                                      builder: (context) {
                                        final list = cards[index].$1;
                                        final card = cards[index].$2;
                                        final start =
                                            _weekStart(card.updatedAt);
                                        final offsetWeeks = start
                                            .difference(base)
                                            .inDays
                                            .clamp(0, totalWeeks * 7)
                                            .toDouble() /
                                            7.0;
                                        final widthWeeks = 2 + (index % 3);
                                        return Container(
                                          margin: EdgeInsets.only(
                                            left: offsetWeeks * weekWidth +
                                                8,
                                            right: 12,
                                          ),
                                          height: 32,
                                          width: widthWeeks * weekWidth - 16,
                                          decoration: BoxDecoration(
                                            color: _statusColor(list.title),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                          ),
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            _formatRange(
                                              start,
                                              start.add(
                                                Duration(
                                                  days: widthWeeks * 7,
                                                ),
                                              ),
                                            ),
                                            style: theme.textTheme.bodySmall
                                                ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ),
                          Positioned(
                            left: weekWidth * 3 + 8,
                            top: 0,
                            bottom: 0,
                            child: Container(
                              width: 1.5,
                              color: const Color(0xFF2B7CD3),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                _LegendDot(color: _statusColor('in progress'), label: 'In Progress'),
                const SizedBox(width: 12),
                _LegendDot(color: _statusColor('todo'), label: 'To Do'),
                const SizedBox(width: 12),
                _LegendDot(color: _statusColor('done'), label: 'Done'),
                const Spacer(),
                Text(
                  'View: Standard Timeline View 2.0',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _monthLabel(DateTime date) {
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
    return months[date.month - 1];
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
