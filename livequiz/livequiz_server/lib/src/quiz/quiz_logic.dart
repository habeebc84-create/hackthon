/// Pure quiz rules, unit-tested without a database.
const questionSeconds = 20;

class QuizQuestion {
  const QuizQuestion(this.text, this.options, this.correctIndex);
  final String text;
  final List<String> options;
  final int correctIndex;
}

const questions = <QuizQuestion>[
  QuizQuestion('Which language is Flutter built with?', [
    'Java',
    'Dart',
    'Kotlin',
    'Swift',
  ], 1),
  QuizQuestion('What does CPU stand for?', [
    'Central Processing Unit',
    'Computer Personal Unit',
    'Central Program Utility',
    'Core Processing Utility',
  ], 0),
  QuizQuestion('Which planet is known as the Red Planet?', [
    'Venus',
    'Jupiter',
    'Mars',
    'Saturn',
  ], 2),
  QuizQuestion('What is 15% of 200?', ['20', '25', '30', '35'], 2),
  QuizQuestion('Which data structure uses FIFO order?', [
    'Stack',
    'Queue',
    'Tree',
    'Graph',
  ], 1),
  QuizQuestion('Who wrote the Indian national anthem?', [
    'Tagore',
    'Gandhi',
    'Nehru',
    'Bose',
  ], 0),
  QuizQuestion('Which protocol secures web traffic?', [
    'FTP',
    'SMTP',
    'HTTPS',
    'DHCP',
  ], 2),
  QuizQuestion('How many sides does a hexagon have?', ['5', '6', '7', '8'], 1),
];

/// Correct = 100 base + up to 100 speed bonus. Wrong/late = 0.
int scoreFor({required bool correct, required Duration elapsed}) {
  if (!correct) return 0;
  final secs = elapsed.inMilliseconds / 1000.0;
  if (secs >= questionSeconds) return 100;
  final bonus = ((questionSeconds - secs) / questionSeconds * 100).round();
  return 100 + bonus.clamp(0, 100);
}

String cleanName(String raw) {
  final name = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (name.isEmpty) throw ArgumentError('Nickname is required');
  return name.length > 24 ? name.substring(0, 24) : name;
}

String cleanCode(String raw) => raw.trim().toUpperCase();
