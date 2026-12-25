// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:livequiz_client/livequiz_client.dart';

import 'client.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const LiveQuizApp());
}

const _ink = Color(0xFF10142B);
const _violet = Color(0xFF6C4CF1);
const _lime = Color(0xFFB8E62E);
const _optionColors = [
  Color(0xFFE5484D),
  Color(0xFF3E63DD),
  Color(0xFFF5A524),
  Color(0xFF30A46C),
];

class LiveQuizApp extends StatelessWidget {
  const LiveQuizApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LiveQuiz Arena',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _violet,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: _ink,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _name = TextEditingController();
  final _code = TextEditingController();
  bool _busy = false;
  String? _error;

  Future<void> _go(bool create) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final state = create
          ? await client.quiz.createRoom(_name.text)
          : await client.quiz.joinRoom(_code.text, _name.text);
      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => RoomScreen(
            initial: state,
            nickname: _name.text.trim(),
            isHost: create,
          ),
        ),
      );
    } catch (e) {
      setState(() => _error = '$e'.replaceAll('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.bolt, size: 56, color: _lime),
                const Text(
                  'LiveQuiz Arena',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900),
                ),
                const Text(
                  'Many phones. One room. One live leaderboard.\n'
                  'Host a quiz, share the code, everyone plays together — '
                  'powered by Serverpod streams.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, height: 1.4),
                ),
                const SizedBox(height: 28),
                TextField(
                  controller: _name,
                  decoration: const InputDecoration(
                    labelText: 'Your nickname',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _busy ? null : () => _go(true),
                  icon: const Icon(Icons.play_circle_fill),
                  label: const Text('Create a room (host)'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.all(18),
                    backgroundColor: _violet,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 18),
                  child: Row(
                    children: [
                      Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text('or join'),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),
                ),
                TextField(
                  controller: _code,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    labelText: 'Room code (e.g. K7PX2A)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: _busy ? null : () => _go(false),
                  icon: const Icon(Icons.group_add),
                  label: const Text('Join room'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.all(18),
                    foregroundColor: _lime,
                  ),
                ),
                if (_busy)
                  const Padding(
                    padding: EdgeInsets.only(top: 20),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Text(
                      _error!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.redAccent),
                    ),
                  ),
                const SizedBox(height: 24),
                const Text(
                  'Team SIMATS · LightHouse Hackathon · Track 01 Here, Together',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white38, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RoomScreen extends StatefulWidget {
  const RoomScreen({
    super.key,
    required this.initial,
    required this.nickname,
    required this.isHost,
  });
  final RoomState initial;
  final String nickname;
  final bool isHost;
  @override
  State<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends State<RoomScreen> {
  late RoomState _state = widget.initial;
  int? _myChoice;
  int _answeredFor = -1;
  String? _flash;

  @override
  void initState() {
    super.initState();
    _listen();
    _poll();
    _tick();
  }

  void _listen() {
    client.quiz.watchRoom(_state.code).listen(
      (s) {
        if (mounted) setState(() => _state = s);
      },
      onError: (_) {},
    );
  }

  void _poll() async {
    while (mounted) {
      await Future<void>.delayed(const Duration(seconds: 2));
      if (!mounted) return;
      try {
        final s = await client.quiz.getState(_state.code);
        if (mounted) setState(() => _state = s);
      } catch (_) {}
    }
  }

  void _tick() async {
    while (mounted) {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      if (mounted && _state.status == 'question') setState(() {});
    }
  }

  int get _secondsLeft {
    final started = _state.questionStartedAt;
    if (started == null) return 20;
    final left = 20 - DateTime.now().toUtc().difference(started).inSeconds;
    return left.clamp(0, 20);
  }

  Future<void> _answer(int i) async {
    if (_answeredFor == _state.currentQuestion) return;
    setState(() {
      _myChoice = i;
      _answeredFor = _state.currentQuestion;
    });
    try {
      final pts = await client.quiz.submitAnswer(
        _state.code,
        widget.nickname,
        i,
      );
      if (mounted) {
        setState(
          () => _flash = pts > 0
              ? '+$pts points!'
              : 'Locked in. Waiting for others…',
        );
      }
    } catch (e) {
      if (mounted) setState(() => _flash = '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = _state;
    return Scaffold(
      appBar: AppBar(
        title: Text('Room ${s.code}'),
        backgroundColor: Colors.transparent,
        actions: [
          Chip(
            label: Text(s.status.toUpperCase()),
            backgroundColor: _violet.withValues(alpha: 0.35),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (s.status == 'waiting') ..._waiting(s),
                if (s.status == 'question' || s.status == 'reveal')
                  ..._question(s),
                if (s.status == 'ended') ..._ended(s),
                const SizedBox(height: 28),
                _leaderboard(s),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _waiting(RoomState s) => [
    const Text(
      'Share this code with everyone in the room:',
      textAlign: TextAlign.center,
      style: TextStyle(color: Colors.white70),
    ),
    SelectableText(
      s.code,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 64,
        fontWeight: FontWeight.w900,
        letterSpacing: 8,
        color: _lime,
      ),
    ),
    Text(
      '${s.players.length} player(s) in the room · host: ${s.hostName}',
      textAlign: TextAlign.center,
    ),
    const SizedBox(height: 20),
    Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: s.players
          .map(
            (p) => Chip(
              avatar: Icon(p.isHost ? Icons.star : Icons.person, size: 16),
              label: Text(p.nickname),
            ),
          )
          .toList(),
    ),
    const SizedBox(height: 28),
    if (widget.isHost)
      FilledButton.icon(
        onPressed: () => client.quiz.startGame(s.code),
        icon: const Icon(Icons.rocket_launch),
        label: const Text('Start quiz'),
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.all(18),
          backgroundColor: _violet,
        ),
      )
    else
      const Text(
        'Waiting for the host to start…',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white70),
      ),
  ];

  List<Widget> _question(RoomState s) {
    final reveal = s.status == 'reveal';
    final answered = s.players.where((p) => p.answered).length;
    return [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Question ${s.currentQuestion + 1} of ${s.totalQuestions}',
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            reveal ? 'Answer revealed' : '$_secondsLeft s',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: _secondsLeft <= 5 && !reveal ? Colors.redAccent : _lime,
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      LinearProgressIndicator(
        value: reveal ? 0 : _secondsLeft / 20,
        minHeight: 8,
        borderRadius: BorderRadius.circular(8),
        color: _lime,
        backgroundColor: Colors.white12,
      ),
      const SizedBox(height: 20),
      Text(
        s.questionText,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 8),
      Text(
        '$answered of ${s.players.length} answered',
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.white60),
      ),
      const SizedBox(height: 20),
      GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 2.4,
        children: List.generate(s.options.length, (i) {
          final isCorrect = reveal && i == s.correctIndex;
          final isMine = _answeredFor == s.currentQuestion && _myChoice == i;
          return FilledButton(
            onPressed: reveal ? null : () => _answer(i),
            style: FilledButton.styleFrom(
              backgroundColor: isCorrect
                  ? _lime
                  : _optionColors[i % 4].withValues(alpha: reveal ? 0.35 : 1),
              foregroundColor: isCorrect ? Colors.black : Colors.white,
              side: isMine
                  ? const BorderSide(color: Colors.white, width: 3)
                  : null,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              '${'ABCD'[i]}. ${s.options[i]}${isCorrect ? ' ✓' : ''}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          );
        }),
      ),
      if (_flash != null) ...[
        const SizedBox(height: 16),
        Text(
          _flash!,
          textAlign: TextAlign.center,
          style: const TextStyle(color: _lime, fontWeight: FontWeight.bold),
        ),
      ],
      if (widget.isHost) ...[
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: () async {
            setState(() => _flash = null);
            await client.quiz.advance(s.code);
          },
          icon: Icon(reveal ? Icons.skip_next : Icons.visibility),
          label: Text(
            reveal
                ? (s.currentQuestion + 1 >= s.totalQuestions
                      ? 'Show final results'
                      : 'Next question')
                : 'Reveal answer now',
          ),
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.all(16),
            backgroundColor: _violet,
          ),
        ),
      ],
    ];
  }

  List<Widget> _ended(RoomState s) {
    final winner = s.players.isEmpty ? null : s.players.first;
    return [
      const Icon(Icons.emoji_events, size: 72, color: _lime),
      const Text(
        'Game over!',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900),
      ),
      if (winner != null)
        Text(
          '🏆 ${winner.nickname} wins with ${winner.score} points',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20, color: _lime),
        ),
      const SizedBox(height: 16),
      OutlinedButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Play again (new room)'),
      ),
    ];
  }

  Widget _leaderboard(RoomState s) {
    return Card(
      color: Colors.white.withValues(alpha: 0.06),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '🏆 Live leaderboard',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...s.players.asMap().entries.map(
              (e) => ListTile(
                dense: true,
                leading: CircleAvatar(
                  backgroundColor: e.key == 0
                      ? _lime
                      : _violet.withValues(alpha: 0.5),
                  child: Text(
                    '${e.key + 1}',
                    style: TextStyle(
                      color: e.key == 0 ? Colors.black : Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(
                  '${e.value.nickname}${e.value.isHost ? ' (host)' : ''}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (e.value.answered)
                      const Icon(Icons.check_circle, color: _lime, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      '${e.value.score}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
