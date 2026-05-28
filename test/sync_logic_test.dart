import 'package:flutter_test/flutter_test.dart';
import 'package:toga/features/notes/data/models/note_model.dart';

void main() {
  group('Sync Engine Logic Tests', () {
    test('Initial sync status should be pending', () {
      final note = NoteModel(
        id: '1',
        title: 'Weather Min',
        content: 'Test content',
        createdAt: DateTime.now(),
      );
      expect(note.syncStatus, NoteSyncStatus.pending);
    });

    test('copyWith should correctly update sync status', () {
      final note = NoteModel(
        id: '1',
        title: 'Weather Min',
        content: 'Test content',
        createdAt: DateTime.now(),
      );
      
      final updatedNote = note.copyWith(syncStatus: NoteSyncStatus.synced);
      
      expect(updatedNote.syncStatus, NoteSyncStatus.synced);
      expect(updatedNote.title, 'Weather Min'); // Ensure other fields persist
    });

    test('Sync status enum order check', () {
      // Ensuring the logic matches the design in the enum
      expect(NoteSyncStatus.pending.index, 0);
      expect(NoteSyncStatus.syncing.index, 1);
      expect(NoteSyncStatus.synced.index, 2);
      expect(NoteSyncStatus.failed.index, 3);
    });
  });
}
