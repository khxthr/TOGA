import 'package:hive/hive.dart';
import '../../../../core/errors/failure.dart';

part 'note_model.g.dart';

@HiveType(typeId: 2)
enum NoteSyncStatus {
  @HiveField(0)
  pending,
  @HiveField(1)
  syncing,
  @HiveField(2)
  synced,
  @HiveField(3)
  failed
}

@HiveType(typeId: 1)
class NoteModel extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String title;
  
  @HiveField(2)
  final String content;
  
  @HiveField(3)
  final DateTime createdAt;
  
  @HiveField(4)
  NoteSyncStatus syncStatus;

  NoteModel({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    this.syncStatus = NoteSyncStatus.pending,
  });

  NoteModel copyWith({
    String? title,
    String? content,
    NoteSyncStatus? syncStatus,
  }) {
    return NoteModel(
      id: id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }
}
