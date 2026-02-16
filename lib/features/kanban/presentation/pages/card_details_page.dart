import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/card_details_cubit.dart';
import '../cubit/card_details_state.dart';
import '../widgets/empty_state.dart';

class CardDetailsPage extends StatefulWidget {
  const CardDetailsPage({super.key, required this.cardId});

  final String cardId;

  @override
  State<CardDetailsPage> createState() => _CardDetailsPageState();
}

class _CardDetailsPageState extends State<CardDetailsPage> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _labelsController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _labelsController.dispose();
    super.dispose();
  }

  void _syncControllers(CardDetailsState state) {
    state.maybeWhen(
      loaded: (card) {
        if (_titleController.text != card.title) {
          _titleController.text = card.title;
        }
        if (_descriptionController.text != card.description) {
          _descriptionController.text = card.description;
        }
        final labelsText = card.labels.join(', ');
        if (_labelsController.text != labelsText) {
          _labelsController.text = labelsText;
        }
      },
      orElse: () {},
    );
  }

  Future<void> _save(BuildContext context) async {
    final card = context.read<CardDetailsCubit>().state.maybeWhen(
          loaded: (card) => card,
          orElse: () => null,
        );
    if (card == null) return;
    final labels = _labelsController.text
        .split(',')
        .map((label) => label.trim())
        .where((label) => label.isNotEmpty)
        .toList();
    await context.read<CardDetailsCubit>().updateCard(
          card.copyWith(
            title: _titleController.text.trim(),
            description: _descriptionController.text.trim(),
            labels: labels,
            updatedAt: DateTime.now(),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CardDetailsCubit, CardDetailsState>(
      listener: (context, state) => _syncControllers(state),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Card details'),
          actions: [
            IconButton(
              onPressed: () => _save(context),
              icon: const Icon(Icons.save),
              tooltip: 'Save',
            ),
          ],
        ),
        body: BlocBuilder<CardDetailsCubit, CardDetailsState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (message) => EmptyState(
                title: 'Card unavailable',
                message: message,
                action: FilledButton(
                  onPressed: () => context
                      .read<CardDetailsCubit>()
                      .loadCard(widget.cardId),
                  child: const Text('Retry'),
                ),
              ),
              loaded: (card) => Padding(
                padding: const EdgeInsets.all(16),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          controller: _titleController,
                          decoration: const InputDecoration(
                            labelText: 'Title',
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _descriptionController,
                          decoration: const InputDecoration(
                            labelText: 'Description',
                          ),
                          maxLines: 4,
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _labelsController,
                          decoration: const InputDecoration(
                            labelText: 'Labels (comma separated)',
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Created ${card.createdAt}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        Text(
                          'Updated ${card.updatedAt}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
