import 'package:claimmitra/features/cases/list/case_sort.dart';
import 'package:claimmitra/features/cases/models/case.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sorts numbered cases by numeric sequence before unnumbered cases', () {
    final cases = [
      _case('missing-new', null, DateTime(2026, 9, 1)),
      _case('number-10', '010/2026', DateTime(2026, 1, 1)),
      _case('number-2', '002/2026', DateTime(2026, 2, 1)),
      _case('missing-old', null, DateTime(2026, 3, 1)),
      _case('number-1', '001/2026', DateTime(2026, 4, 1)),
      _case('older-year', '999/2025', DateTime(2025, 12, 1)),
    ]..sort(compareCasesForList);

    expect(cases.map((c) => c.id).toList(), [
      'number-1',
      'number-2',
      'number-10',
      'missing-new',
      'missing-old',
      'older-year',
    ]);
  });

  test('sorts cases by received date from oldest to newest', () {
    final cases = [
      _case('newest', null, DateTime(2026, 9, 1)),
      _case('oldest', null, DateTime(2025, 12, 1)),
      _case('middle', null, DateTime(2026, 3, 1)),
    ]..sort(compareCasesByReceivedDate);

    expect(cases.map((c) => c.id).toList(), ['oldest', 'middle', 'newest']);
  });

  test('keeps numbered cases above unnumbered cases within the same year', () {
    final cases = [
      _case('unnumbered-2026', null, DateTime(2026, 1, 1)),
      _case('numbered-2026', '001/2026', DateTime(2026, 6, 1)),
      _case('numbered-2025', '001/2025', DateTime(2025, 6, 1)),
    ]..sort(compareCasesForChronologicalList);

    expect(cases.map((c) => c.id).toList(), [
      'numbered-2025',
      'numbered-2026',
      'unnumbered-2026',
    ]);
  });

  test(
    'sorts numbered cases by case sequence and unnumbered by received date',
    () {
      final cases = [
        _case('unnumbered-new', null, DateTime(2025, 12, 1)),
        _case('number-10', '10/2025', DateTime(2025, 1, 1)),
        _case('number-2', '2/2025', DateTime(2025, 11, 1)),
        _case('unnumbered-old', null, DateTime(2025, 2, 1)),
        _case('number-1', '1/2025', DateTime(2025, 10, 1)),
      ]..sort(compareCasesForChronologicalList);

      expect(cases.map((c) => c.id).toList(), [
        'number-1',
        'number-2',
        'number-10',
        'unnumbered-old',
        'unnumbered-new',
      ]);
    },
  );

  test(
    'reverses numbered sequence and received-date order when newest first',
    () {
      final cases =
          [
            _case('unnumbered-old', null, DateTime(2025, 2, 1)),
            _case('number-1', '1/2025', DateTime(2025, 10, 1)),
            _case('unnumbered-new', null, DateTime(2025, 12, 1)),
            _case('number-2', '2/2025', DateTime(2025, 11, 1)),
          ]..sort(
            (a, b) => compareCasesForChronologicalList(a, b, descending: true),
          );

      expect(cases.map((c) => c.id).toList(), [
        'number-2',
        'number-1',
        'unnumbered-new',
        'unnumbered-old',
      ]);
    },
  );
}

CaseRecord _case(String id, String? caseNumber, DateTime receivedDate) {
  return CaseRecord(
    id: id,
    caseNumber: caseNumber,
    receivedDate: receivedDate,
    clientName: id,
    createdAt: receivedDate,
    updatedAt: receivedDate,
  );
}
