import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'quiz_logic.dart';

/// LiveQuiz Arena endpoint. Rooms, players and answers live in PostgreSQL;
/// every mutation broadcasts the fresh [RoomState] on a per-room channel so
/// all phones in the room update live over Serverpod streaming.
class QuizEndpoint extends Endpoint {
  static final _random = Random.secure();
  static const _alphabet = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';

  String _newCode() => List.generate(
    6,
    (_) => _alphabet[_random.nextInt(_alphabet.length)],
  ).join();

  Future<QuizRoom> _room(Session session, String code) async {
    final room = await QuizRoom.db.findFirstRow(
      session,
      where: (t) => t.code.equals(cleanCode(code)),
    );
    if (room == null) throw Exception('Room not found. Check the code.');
    return room;
  }

  Future<RoomState> _state(Session session, QuizRoom room) async {
    final players = await Player.db.find(
      session,
      where: (t) => t.roomCode.equals(room.code),
    );
    final answers = room.status == 'question' || room.status == 'reveal'
        ? await AnswerRecord.db.find(
            session,
            where: (t) =>
                t.roomCode.equals(room.code) &
                t.questionIndex.equals(room.currentQuestion),
          )
        : <AnswerRecord>[];
    final answered = answers.map((a) => a.nickname).toSet();
    final infos =
        players
            .map(
              (p) => PlayerInfo(
                nickname: p.nickname,
                score: p.score,
                isHost: p.isHost,
                answered: answered.contains(p.nickname),
              ),
            )
            .toList()
          ..sort((a, b) => b.score.compareTo(a.score));
    final q =
        (room.currentQuestion >= 0 && room.currentQuestion < questions.length)
        ? questions[room.currentQuestion]
        : null;
    return RoomState(
      code: room.code,
      status: room.status,
      hostName: room.hostName,
      currentQuestion: room.currentQuestion,
      totalQuestions: questions.length,
      questionText: q?.text ?? '',
      options: q?.options ?? const [],
      // Only reveal the correct answer once the room is in reveal/ended.
      correctIndex:
          (room.status == 'reveal' || room.status == 'ended') && q != null
          ? q.correctIndex
          : -1,
      questionStartedAt: room.questionStartedAt,
      players: infos,
    );
  }

  Future<RoomState> _broadcast(Session session, QuizRoom room) async {
    final state = await _state(session, room);
    await session.messages.postMessage('room_${room.code}', state);
    return state;
  }

  /// Host creates a room and gets a 6-character join code.
  Future<RoomState> createRoom(Session session, String hostName) async {
    final name = cleanName(hostName);
    var code = _newCode();
    while (await QuizRoom.db.findFirstRow(
          session,
          where: (t) => t.code.equals(code),
        ) !=
        null) {
      code = _newCode();
    }
    final room = await QuizRoom.db.insertRow(
      session,
      QuizRoom(
        code: code,
        hostName: name,
        status: 'waiting',
        currentQuestion: -1,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    await Player.db.insertRow(
      session,
      Player(roomCode: code, nickname: name, score: 0, isHost: true),
    );
    return _broadcast(session, room);
  }

  /// Player joins with the room code + a nickname. Rejoining with the same
  /// nickname returns the existing player (safe for reconnects).
  Future<RoomState> joinRoom(
    Session session,
    String code,
    String nickname,
  ) async {
    final room = await _room(session, code);
    final name = cleanName(nickname);
    final existing = await Player.db.findFirstRow(
      session,
      where: (t) => t.roomCode.equals(room.code) & t.nickname.equals(name),
    );
    if (existing == null) {
      if (room.status == 'ended') throw Exception('This game has ended.');
      await Player.db.insertRow(
        session,
        Player(roomCode: room.code, nickname: name, score: 0, isHost: false),
      );
    }
    return _broadcast(session, room);
  }

  Future<RoomState> getState(Session session, String code) async =>
      _state(session, await _room(session, code));

  /// Live stream of room state for every phone in the room.
  Stream<RoomState> watchRoom(Session session, String code) async* {
    final room = await _room(session, code);
    yield await _state(session, room);
    yield* session.messages.createStream<RoomState>('room_${room.code}');
  }

  Future<RoomState> startGame(Session session, String code) async {
    final room = await _room(session, code);
    room.status = 'question';
    room.currentQuestion = 0;
    room.questionStartedAt = DateTime.now().toUtc();
    await QuizRoom.db.updateRow(session, room);
    return _broadcast(session, room);
  }

  /// Host reveals the answer / moves on. From question -> reveal,
  /// from reveal -> next question, after the last -> ended.
  Future<RoomState> advance(Session session, String code) async {
    final room = await _room(session, code);
    if (room.status == 'question') {
      room.status = 'reveal';
    } else if (room.currentQuestion + 1 >= questions.length) {
      room.status = 'ended';
    } else {
      room.status = 'question';
      room.currentQuestion += 1;
      room.questionStartedAt = DateTime.now().toUtc();
    }
    await QuizRoom.db.updateRow(session, room);
    return _broadcast(session, room);
  }

  /// Submit an answer; returns points earned. One answer per player per
  /// question. When everyone has answered, the room auto-reveals.
  Future<int> submitAnswer(
    Session session,
    String code,
    String nickname,
    int choiceIndex,
  ) async {
    final room = await _room(session, code);
    if (room.status != 'question') return 0;
    final name = cleanName(nickname);
    final player = await Player.db.findFirstRow(
      session,
      where: (t) => t.roomCode.equals(room.code) & t.nickname.equals(name),
    );
    if (player == null) throw Exception('Join the room first.');
    final prior = await AnswerRecord.db.findFirstRow(
      session,
      where: (t) =>
          t.roomCode.equals(room.code) &
          t.nickname.equals(name) &
          t.questionIndex.equals(room.currentQuestion),
    );
    if (prior != null) return prior.points;

    final q = questions[room.currentQuestion];
    final correct = choiceIndex == q.correctIndex;
    final started = room.questionStartedAt ?? DateTime.now().toUtc();
    final points = scoreFor(
      correct: correct,
      elapsed: DateTime.now().toUtc().difference(started),
    );
    await AnswerRecord.db.insertRow(
      session,
      AnswerRecord(
        roomCode: room.code,
        nickname: name,
        questionIndex: room.currentQuestion,
        choiceIndex: choiceIndex,
        correct: correct,
        points: points,
      ),
    );
    player.score += points;
    await Player.db.updateRow(session, player);

    final players = await Player.db.find(
      session,
      where: (t) => t.roomCode.equals(room.code),
    );
    final answers = await AnswerRecord.db.find(
      session,
      where: (t) =>
          t.roomCode.equals(room.code) &
          t.questionIndex.equals(room.currentQuestion),
    );
    if (answers.length >= players.length) {
      room.status = 'reveal';
      await QuizRoom.db.updateRow(session, room);
    }
    await _broadcast(session, room);
    return points;
  }

  /// Host ends the game and cleans the room up.
  Future<RoomState> endGame(Session session, String code) async {
    final room = await _room(session, code);
    room.status = 'ended';
    await QuizRoom.db.updateRow(session, room);
    return _broadcast(session, room);
  }
}
