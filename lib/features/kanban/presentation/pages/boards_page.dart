import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/dialogs.dart';
import '../cubit/boards_cubit.dart';
import '../cubit/boards_state.dart';
import '../widgets/app_navigation_rail.dart';
import '../widgets/empty_state.dart';
import '../widgets/kanban_top_bar.dart';

class BoardsPage extends StatelessWidget {
  const BoardsPage({super.key});

  Future<void> _createBoard(BuildContext context) async {
    final name = await showTextInputDialog(
      context: context,
      title: 'Create board',
      confirmText: 'Create',
      hintText: 'Board name',
    );
    if (name == null) return;
    await context.read<BoardsCubit>().createBoard(name);
  }

  Future<void> _renameBoard(
    BuildContext context,
    String boardId,
    String currentTitle,
  ) async {
    final name = await showTextInputDialog(
      context: context,
      title: 'Rename board',
      confirmText: 'Save',
      initialValue: currentTitle,
    );
    if (name == null || name.trim().isEmpty) return;
    final cubit = context.read<BoardsCubit>();
    final board = cubit.state.maybeWhen(
      loaded: (boards) => boards.firstWhere((b) => b.id == boardId),
      orElse: () => null,
    );
    if (board == null) return;
    await cubit.updateBoard(board.copyWith(title: name.trim()));
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const templates = <String>[
      'Sprint Planning',
      'Creative Asset Tracker',
      'Content Calendar',
    ];
    const accentColors = <Color>[
      Color(0xFF2B7CD3),
      Color(0xFF2BC77B),
      Color(0xFFFB923C),
      Color(0xFF8B5CF6),
      Color(0xFFEC4899),
    ];
    return Scaffold(
      body: Row(
        children: [
          AppNavigationRail(
            selectedIndex: 0,
            onDestinationSelected: (index) {
              if (index == 0) {
                context.go('/');
              }
            },
          ),
          VerticalDivider(
            width: 1,
            thickness: 1,
            color: scheme.outlineVariant.withOpacity(0.6),
          ),
          Expanded(
            child: Column(
              children: [
                KanbanTopBar(
                  title: 'Sprintly',
                  subtitle: 'Workspace',
                  actions: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none),
                      tooltip: 'Notifications',
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.settings_outlined),
                      tooltip: 'Settings',
                    ),
                    const CircleAvatar(
                      radius: 16,
                      backgroundColor: Color(0xFFFFE4D5),
                      child: Text('V'),
                    ),
                  ],
                ),
                Expanded(
                  child: BlocBuilder<BoardsCubit, BoardsState>(
                    builder: (context, state) {
                      return state.when(
                        initial: () => const SizedBox.shrink(),
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        error: (message) => EmptyState(
                          title: 'Something went wrong',
                          message: message,
                          action: FilledButton(
                            onPressed: () =>
                                context.read<BoardsCubit>().loadBoards(),
                            child: const Text('Retry'),
                          ),
                        ),
                        loaded: (boards) {
                          if (boards.isEmpty) {
                            return EmptyState(
                              title: 'No boards yet',
                              message: 'Create your first board to get started.',
                              action: FilledButton(
                                onPressed: () => _createBoard(context),
                                child: const Text('Create board'),
                              ),
                            );
                          }
                          return ListView(
                            padding: const EdgeInsets.all(24),
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Your Boards',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Manage and track your active workspace projects.',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      OutlinedButton.icon(
                                        onPressed: () {},
                                        icon:
                                            const Icon(Icons.sort, size: 18),
                                        label:
                                            const Text('Sort by: Recent'),
                                      ),
                                      const SizedBox(width: 12),
                                      OutlinedButton.icon(
                                        onPressed: () {},
                                        icon:
                                            const Icon(Icons.filter_list, size: 18),
                                        label: const Text('Filters'),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 300,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                  childAspectRatio: 1.18,
                                ),
                                itemCount: boards.length + 1,
                                itemBuilder: (context, index) {
                                  if (index == 0) {
                                    return InkWell(
                                      onTap: () => _createBoard(context),
                                      borderRadius: BorderRadius.circular(16),
                                      child: _DashedBorder(
                                        color: scheme.outlineVariant,
                                        radius: 16,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(16),
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Container(
                                                width: 44,
                                                height: 44,
                                                decoration: BoxDecoration(
                                                  color: scheme.primary
                                                      .withOpacity(0.1),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Icon(
                                                  Icons.add,
                                                  color: scheme.primary,
                                                ),
                                              ),
                                              const SizedBox(height: 12),
                                              const Text(
                                                'Create new board',
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                'Start a fresh project',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                  final board = boards[index - 1];
                                  final totalCards = board.lists.fold<int>(
                                    0,
                                    (sum, list) => sum + list.cards.length,
                                  );
                                  final accent =
                                      accentColors[(index - 1) % accentColors.length];
                                  return InkWell(
                                    onTap: () =>
                                        context.go('/board/${board.id}'),
                                    borderRadius: BorderRadius.circular(16),
                                    child: Card(
                                      color: Colors.white,
                                      child: Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              height: 4,
                                              width: 120,
                                              decoration: BoxDecoration(
                                                color: accent,
                                                borderRadius:
                                                    BorderRadius.circular(999),
                                              ),
                                            ),
                                            const SizedBox(height: 12),
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    board.title,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .titleMedium,
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                PopupMenuButton<String>(
                                                  onSelected: (value) {
                                                    if (value == 'rename') {
                                                      _renameBoard(
                                                        context,
                                                        board.id,
                                                        board.title,
                                                      );
                                                    } else if (value ==
                                                        'delete') {
                                                      context
                                                          .read<BoardsCubit>()
                                                          .deleteBoard(
                                                            board.id,
                                                          );
                                                    }
                                                  },
                                                  itemBuilder: (context) =>
                                                      const [
                                                    PopupMenuItem(
                                                      value: 'rename',
                                                      child: Text('Rename'),
                                                    ),
                                                    PopupMenuItem(
                                                      value: 'delete',
                                                      child: Text('Delete'),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            const Spacer(),
                                            Row(
                                              children: [
                                                SizedBox(
                                                  width: 72,
                                                  child: Stack(
                                                    children: const [
                                                      CircleAvatar(
                                                        radius: 12,
                                                        backgroundColor:
                                                            Color(0xFFEFF3F9),
                                                        child: Icon(
                                                          Icons.person,
                                                          size: 14,
                                                        ),
                                                      ),
                                                      Positioned(
                                                        left: 18,
                                                        child: CircleAvatar(
                                                          radius: 12,
                                                          backgroundColor:
                                                              Color(0xFFEFF3F9),
                                                          child: Icon(
                                                            Icons.person,
                                                            size: 14,
                                                          ),
                                                        ),
                                                      ),
                                                      Positioned(
                                                        left: 36,
                                                        child: CircleAvatar(
                                                          radius: 12,
                                                          backgroundColor:
                                                              Color(0xFFEFF3F9),
                                                          child: Text('+'),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                const Spacer(),
                                                Row(
                                                  children: [
                                                    const Icon(
                                                      Icons.assignment_outlined,
                                                      size: 14,
                                                      color: Color(0xFF6B7280),
                                                    ),
                                                    const SizedBox(width: 4),
                                                    Text(
                                                      '$totalCards tasks',
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .bodySmall,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 32),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Quick Templates',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium,
                                  ),
                                  TextButton(
                                    onPressed: () {},
                                    child: const Text('View all templates'),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 260,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                  childAspectRatio: 1.4,
                                ),
                                itemCount: templates.length,
                                itemBuilder: (context, index) {
                                  return Card(
                                    color: Colors.white,
                                    child: Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: 36,
                                            height: 36,
                                            decoration: BoxDecoration(
                                              color: scheme.primary
                                                  .withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Icon(
                                              Icons.auto_awesome,
                                              color: scheme.primary,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            templates[index],
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall,
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            'Preset workflow template',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedBorder extends StatelessWidget {
  const _DashedBorder({
    required this.child,
    required this.color,
    required this.radius,
  });

  final Widget child;
  final Color color;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedBorderPainter(color: color, radius: radius),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: child,
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    const dashLength = 6.0;
    const dashSpace = 4.0;
    final path = Path()..addRRect(rrect);
    final metrics = path.computeMetrics();
    for (final metric in metrics) {
      double distance = 0;
      while (distance < metric.length) {
        final next = distance + dashLength;
        canvas.drawPath(
          metric.extractPath(distance, next),
          paint,
        );
        distance = next + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}
