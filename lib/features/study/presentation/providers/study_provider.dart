import 'package:flutter_riverpod/flutter_riverpod.dart';

class StudySubject {
  final String id;
  final String title;
  final int totalLessons;
  final int completedLessons;
  final int? quizScore;

  StudySubject({
    required this.id,
    required this.title,
    required this.totalLessons,
    required this.completedLessons,
    this.quizScore,
  });

  double get progress => completedLessons / totalLessons;

  String get status {
    if (progress == 0) return 'Not Started';
    if (progress == 1.0) return 'Completed';
    return 'In Progress';
  }
}

// Mock Service simulating an API response
class StudyService {
  Future<List<Map<String, dynamic>>> fetchSubjects() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate Network Delay
    return [
      {'id': '1', 'title': 'Meteorology', 'total': 25, 'completed': 15, 'score': 82},
      {'id': '2', 'title': 'Navigation', 'total': 25, 'completed': 18, 'score': 75},
      {'id': '3', 'title': 'Air Regulations', 'total': 30, 'completed': 30, 'score': 95},
      {'id': '4', 'title': 'Technical General', 'total': 30, 'completed': 12, 'score': null},
    ];
  }
}

class StudyRepository {
  final StudyService _service;
  StudyRepository(this._service);

  Future<List<StudySubject>> getSubjects() async {
    final data = await _service.fetchSubjects();
    return data.map((json) => StudySubject(
      id: json['id'],
      title: json['title'],
      totalLessons: json['total'],
      completedLessons: json['completed'],
      quizScore: json['score'],
    )).toList();
  }
}

// Providers
final studyServiceProvider = Provider((ref) => StudyService());
final studyRepositoryProvider = Provider((ref) => StudyRepository(ref.watch(studyServiceProvider)));

final studySubjectsProvider = FutureProvider<List<StudySubject>>((ref) async {
  return ref.watch(studyRepositoryProvider).getSubjects();
});
