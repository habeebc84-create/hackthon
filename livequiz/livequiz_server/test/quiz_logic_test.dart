import 'package:livequiz_server/src/quiz/quiz_logic.dart';
import 'package:test/test.dart';

void main() {
  test('fast correct answer earns near-max points', () {
    expect(scoreFor(correct: true, elapsed: Duration.zero), 200);
    expect(scoreFor(correct: true, elapsed: const Duration(seconds: 10)), 150);
  });
  test('wrong answer earns zero', () {
    expect(scoreFor(correct: false, elapsed: Duration.zero), 0);
  });
  test('slow correct answer still earns base points', () {
    expect(scoreFor(correct: true, elapsed: const Duration(seconds: 60)), 100);
  });
  test('question bank is valid', () {
    expect(questions.length, greaterThanOrEqualTo(5));
    for (final q in questions) {
      expect(q.options.length, 4);
      expect(q.correctIndex, inInclusiveRange(0, 3));
    }
  });
  test('names and codes are cleaned', () {
    expect(cleanName('  Ada   Lovelace '), 'Ada Lovelace');
    expect(cleanCode(' ab12 '), 'AB12');
    expect(() => cleanName('  '), throwsArgumentError);
  });
}
