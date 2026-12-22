import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../models/note.dart';

@RoutePage()
class NoteDetailPage extends StatefulWidget {
  const NoteDetailPage({super.key, required this.note});

  final Note note;

  @override
  State<NoteDetailPage> createState() => _NoteDetailPageState();
}

class _NoteDetailPageState extends State<NoteDetailPage> {
  final ValueNotifier<bool> _isPinned = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _isPinned.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final note = widget.note;
    return Scaffold(
      appBar: AppBar(title: const Text('Заметка')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            note.title,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            _formatDate(note.date),
            style: TextStyle(color: Theme.of(context).colorScheme.outline),
          ),
          const SizedBox(height: 24),
          Text(note.text, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 28),
          ValueListenableBuilder<bool>(
            valueListenable: _isPinned,
            builder: (context, isPinned, _) => OutlinedButton.icon(
              onPressed: () => _isPinned.value = !isPinned,
              icon: Icon(isPinned ? Icons.push_pin : Icons.push_pin_outlined),
              label: Text(isPinned ? 'Закреплено' : 'Закрепить'),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
}
