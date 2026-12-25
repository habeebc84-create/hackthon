import 'package:livequiz_client/livequiz_client.dart';

Future<void> main() async {
  final host = Client('http://localhost:8080/');
  final player = Client('http://localhost:8080/');

  final room = await host.quiz.createRoom('Habeeb');
  print('ROOM ${room.code} status=${room.status} players=${room.players.length}');
  assert(room.code.length == 6 && room.status == 'waiting');

  final joined = await player.quiz.joinRoom(room.code, 'Arhan');
  print('JOINED players=${joined.players.map((p) => p.nickname).join(",")}');
  assert(joined.players.length == 2);

  // Live stream check: player watches, host starts.
  final seen = <String>[];
  final sub = player.quiz.watchRoom(room.code).listen((s) {
    seen.add(s.status);
    print('STREAM -> ${s.status} q=${s.currentQuestion}');
  });
  await Future<void>.delayed(const Duration(seconds: 1));

  var state = await host.quiz.startGame(room.code);
  print('STARTED q=${state.currentQuestion} "${state.questionText}"');
  assert(state.status == 'question');

  final hostPts = await host.quiz.submitAnswer(room.code, 'Habeeb', 1);
  print('HOST answered correct, points=$hostPts');
  assert(hostPts > 100);

  final playerPts = await player.quiz.submitAnswer(room.code, 'Arhan', 0);
  print('PLAYER answered wrong, points=$playerPts');
  assert(playerPts == 0);

  state = await player.quiz.getState(room.code);
  print('AFTER ANSWERS status=${state.status} correct=${state.correctIndex} '
      'board=${state.players.map((p) => "${p.nickname}:${p.score}").join(" ")}');
  assert(state.status == 'reveal', 'auto-reveal when all answered');
  assert(state.players.first.nickname == 'Habeeb');

  // Play through the rest quickly (host reveals, both skip answering).
  while (state.status != 'ended') {
    state = await host.quiz.advance(room.code);
  }
  print('ENDED winner=${state.players.first.nickname} '
      'score=${state.players.first.score}');
  await Future<void>.delayed(const Duration(seconds: 1));
  print('STREAM EVENTS: ${seen.join(" -> ")}');
  assert(seen.contains('question') && seen.contains('reveal'));
  await sub.cancel();
  print('TWO-CLIENT CHECK PASSED');
}
