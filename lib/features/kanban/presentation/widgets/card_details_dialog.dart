import 'package:flutter/material.dart';

import '../../domain/entities/card_item.dart';

class CardDetailsDialog extends StatelessWidget {
  const CardDetailsDialog({
    super.key,
    required this.card,
    required this.listTitle,
  });

  final CardItem card;
  final String listTitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SizedBox(
        width: 920,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.description_outlined),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              card.title,
                              style: theme.textTheme.titleLarge,
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'in list $listTitle',
                        style: theme.textTheme.bodySmall,
                      ),
                      const SizedBox(height: 20),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _Section(
                              title: 'Members',
                              child: Row(
                                children: const [
                                  CircleAvatar(
                                    radius: 16,
                                    backgroundColor: Color(0xFFEFF3F9),
                                    child: Icon(Icons.person, size: 16),
                                  ),
                                  SizedBox(width: 6),
                                  CircleAvatar(
                                    radius: 16,
                                    backgroundColor: Color(0xFFEFF3F9),
                                    child: Icon(Icons.person, size: 16),
                                  ),
                                  SizedBox(width: 6),
                                  CircleAvatar(
                                    radius: 16,
                                    backgroundColor: Color(0xFFEFF3F9),
                                    child: Text('+2'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: _Section(
                              title: 'Labels',
                              child: Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: [
                                  ...card.labels.map(
                                    (label) => _Pill(
                                      label: label,
                                      color: const Color(0xFFEFF3F9),
                                      textColor: const Color(0xFF1F2937),
                                    ),
                                  ),
                                  const _Pill(
                                    label: '+',
                                    color: Color(0xFFF1F5FF),
                                    textColor: Color(0xFF2B7CD3),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _Section(
                        title: 'Description',
                        trailing: TextButton(
                          onPressed: () {},
                          child: const Text('Edit'),
                        ),
                        child: Text(
                          card.description.isEmpty
                              ? 'Add a description to provide more context.'
                              : card.description,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                      const SizedBox(height: 20),
                      _Section(
                        title: 'Development Tasks',
                        trailing: TextButton(
                          onPressed: () {},
                          child: const Text('Delete'),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Text('66%'),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(999),
                                    child: LinearProgressIndicator(
                                      value: 0.66,
                                      minHeight: 6,
                                      color: const Color(0xFF2B7CD3),
                                      backgroundColor:
                                          const Color(0xFFEFF3F9),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _ChecklistItem(
                              title: 'Setup API routes and middleware',
                              isChecked: true,
                            ),
                            _ChecklistItem(
                              title: 'Configure JWT token generation',
                              isChecked: true,
                            ),
                            _ChecklistItem(
                              title: 'Database migration for user schemas',
                              isChecked: false,
                            ),
                            const SizedBox(height: 8),
                            OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.add),
                              label: const Text('Add an item'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      _Section(
                        title: 'Activity',
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const CircleAvatar(
                                  radius: 16,
                                  backgroundColor: Color(0xFFEFF3F9),
                                  child: Text('JD'),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextField(
                                    decoration: const InputDecoration(
                                      hintText: 'Write a comment...',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 24),
              SizedBox(
                width: 220,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    _SideGroup(
                      title: 'Add to card',
                      actions: [
                        _SideButton(label: 'Join', icon: Icons.person_add_alt),
                        _SideButton(label: 'Labels', icon: Icons.label_outline),
                        _SideButton(
                          label: 'Checklist',
                          icon: Icons.check_box_outlined,
                        ),
                        _SideButton(label: 'Dates', icon: Icons.event_outlined),
                        _SideButton(
                          label: 'Attachment',
                          icon: Icons.attach_file,
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    _SideGroup(
                      title: 'Actions',
                      actions: [
                        _SideButton(label: 'Move', icon: Icons.drive_file_move),
                        _SideButton(label: 'Copy', icon: Icons.copy),
                        _SideButton(
                          label: 'Template',
                          icon: Icons.dashboard_customize_outlined,
                        ),
                        _SideButton(
                          label: 'Archive',
                          icon: Icons.archive_outlined,
                          isDanger: true,
                        ),
                        _SideButton(label: 'Share', icon: Icons.share_outlined),
                      ],
                    ),
                    SizedBox(height: 16),
                    _SideGroup(
                      title: 'Notifications',
                      actions: [
                        _SideButton(
                          label: 'Watching',
                          icon: Icons.remove_red_eye_outlined,
                        ),
                      ],
                      footer: Text('Stop', style: TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child, this.trailing});

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: theme.textTheme.titleSmall,
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.color,
    required this.textColor,
  });

  final String label;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context)
            .textTheme
            .bodySmall
            ?.copyWith(color: textColor, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _ChecklistItem extends StatelessWidget {
  const _ChecklistItem({required this.title, required this.isChecked});

  final String title;
  final bool isChecked;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(value: isChecked, onChanged: (_) {}),
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  decoration:
                      isChecked ? TextDecoration.lineThrough : TextDecoration.none,
                ),
          ),
        ),
      ],
    );
  }
}

class _SideGroup extends StatelessWidget {
  const _SideGroup({
    required this.title,
    required this.actions,
    this.footer,
  });

  final String title;
  final List<Widget> actions;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        ...actions,
        if (footer != null) ...[
          const SizedBox(height: 8),
          footer!,
        ],
      ],
    );
  }
}

class _SideButton extends StatelessWidget {
  const _SideButton({
    required this.label,
    required this.icon,
    this.isDanger = false,
  });

  final String label;
  final IconData icon;
  final bool isDanger;

  @override
  Widget build(BuildContext context) {
    final color = isDanger ? const Color(0xFFEF4444) : const Color(0xFF4B5563);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: OutlinedButton.icon(
        onPressed: () {},
        icon: Icon(icon, size: 16, color: color),
        label: Text(
          label,
          style: TextStyle(color: color),
        ),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          alignment: Alignment.centerLeft,
        ),
      ),
    );
  }
}
