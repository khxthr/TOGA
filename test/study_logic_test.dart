import 'package:flutter_test/flutter_test.dart';
import 'package:toga/features/study/presentation/providers/study_provider.dart';

void main() {
  group('StudySubject Logic Tests', () {
    test('Should return "Not Started" when progress is 0', () {
      final subject = StudySubject(id: '1', title: 'Test', totalLessons: 10, completedLessons: 0);
      expect(subject.status, 'Not Started');
      expect(subject.progress, 0.0);
    });

    test('Should return "Completed" when progress is 1.0', () {
      final subject = StudySubject(id: '1', title: 'Test', totalLessons: 10, completedLessons: 10);
      expect(subject.status, 'Completed');
      expect(subject.progress, 1.0);
    });

    test('Should return "In Progress" when progress is between 0 and 1', () {
      final subject = StudySubject(id: '1', title: 'Test', totalLessons: 10, completedLessons: 5);
      expect(subject.status, 'In Progress');
      expect(subject.progress, 0.5);
    });

    test('Should handle floating point progress correctly', () {
      final subject = StudySubject(id: '1', title: 'Test', totalLessons: 3, completedLessons: 1);
      expect(subject.progress, closeTo(0.33, 0.01));
    });
  });
}
