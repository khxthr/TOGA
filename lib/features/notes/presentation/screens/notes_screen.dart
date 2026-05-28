import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/note_model.dart';
import '../providers/notes_provider.dart';

class NotesScreen extends ConsumerWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notes = ref.watch(notesListProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Study Notes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: () {
              // Logic to sync all pending/failed notes
              for (final note in notes) {
                if (note.syncStatus != NoteSyncStatus.synced) {
                  ref.read(notesListProvider.notifier).sync(note.id);
                }
              }
            },
          ),
        ],
      ),
      body: notes.isEmpty
          ? _buildEmptyState(context)
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return _buildNoteCard(context, ref, note);
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddNoteDialog(context, ref),
        label: const Text('New Note'),
        icon: const Icon(Icons.add),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.note_alt_outlined, size: 80, color: AppColors.textMuted),
          const SizedBox(height: 16),
          const Text('No study notes yet', style: TextStyle(color: AppColors.textSecondary)),
        ],
      ),
    );
  }

  Widget _buildNoteCard(BuildContext context, WidgetRef ref, NoteModel note) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                DateFormat('dd MMM yyyy • HH:mm').format(note.createdAt),
                style: const TextStyle(color: AppColors.textMuted, fontSize: 10),
              ),
              _buildSyncBadge(note.syncStatus),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            note.title,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          Text(
            note.content,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
          if (note.syncStatus == NoteSyncStatus.failed)
            TextButton.icon(
              onPressed: () => ref.read(notesListProvider.notifier).sync(note.id),
              icon: const Icon(Icons.refresh, size: 16),
              label: const Text('Retry Sync'),
              style: TextButton.styleFrom(padding: EdgeInsets.zero, foregroundColor: AppColors.error),
            ),
        ],
      ),
    );
  }

  Widget _buildSyncBadge(NoteSyncStatus status) {
    Color color;
    String label;
    IconData icon;

    switch (status) {
      case NoteSyncStatus.synced:
        color = AppColors.success;
        label = 'Synced';
        icon = Icons.check_circle_outline;
        break;
      case NoteSyncStatus.syncing:
        color = AppColors.primary;
        label = 'Syncing...';
        icon = Icons.sync;
        break;
      case NoteSyncStatus.failed:
        color = AppColors.error;
        label = 'Failed';
        icon = Icons.error_outline;
        break;
      default:
        color = AppColors.warning;
        label = 'Pending';
        icon = Icons.cloud_off;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 10),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  void _showAddNoteDialog(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('New Note', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            TextField(
              controller: titleController,
              decoration: const InputDecoration(hintText: 'Title (e.g. Weather Minimums)'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: contentController,
              maxLines: 5,
              decoration: const InputDecoration(hintText: 'Take your notes...'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isNotEmpty) {
                  ref.read(notesListProvider.notifier).addNote(
                    titleController.text,
                    contentController.text,
                  );
                  Navigator.pop(context);
                }
              },
              child: const Text('Save Note'),
            ),
          ],
        ),
      ),
    );
  }
}
