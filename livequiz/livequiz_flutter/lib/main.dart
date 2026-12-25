// ignore: deprecated_member_use
import 'dart:math' as math;
import 'dart:ui' as ui;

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

// One motion system for every effect: same easing family, short durations,
// nothing that hides readable content for long. (Clarity first.)
const _ease = Curves.easeOutCubic;
const _fast = Duration(milliseconds: 260);
const _med = Duration(milliseconds: 450);

bool _reduced(BuildContext context) =>
    MediaQuery.maybeOf(context)?.disableAnimations ?? false;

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

/// Premium stage background (original, Scrolltide-inspired): layered aurora
/// gradient mesh + twin spotlight beams + pollen dot field that glows and
/// parts gently around the pointer. Same on every screen so the app feels
/// like one arena; capped density and low alphas so text stays crisp;
/// still frame under reduced motion.
class PollenBackground extends StatefulWidget {
  const PollenBackground({super.key, required this.child});
  final Widget child;
  @override
  State<PollenBackground> createState() => _PollenBackgroundState();
}

class _PollenBackgroundState extends State<PollenBackground>
    with SingleTickerProviderStateMixin {
  Offset? _pointer;
  late final AnimationController _drift = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_reduced(context)) {
      _drift.stop();
    } else if (!_drift.isAnimating) {
      _drift.repeat();
    }
  }

  @override
  void dispose() {
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: (e) => setState(() => _pointer = e.localPosition),
      onExit: (_) => setState(() => _pointer = null),
      child: Stack(
        children: [
          // Base stage: deep ink with a violet crown glow.
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF1B2050), _ink, Color(0xFF0B0E20)],
                  stops: [0, 0.55, 1],
                ),
              ),
            ),
          ),
          // Aurora mesh + spotlight beams + pollen, one repaint boundary.
          Positioned.fill(
            child: RepaintBoundary(
              child: AnimatedBuilder(
                animation: _drift,
                builder: (_, _) => CustomPaint(
                  painter: _StagePainter(_pointer, _drift.value),
                ),
              ),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}

class _StagePainter extends CustomPainter {
  _StagePainter(this.pointer, this.t);
  final Offset? pointer;
  final double t; // 0..1 slow drift cycle

  void _blob(Canvas canvas, Offset c, double r, Color color, double alpha) {
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = color.withValues(alpha: alpha)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 60),
    );
  }

  void _beam(Canvas canvas, Offset apex, double sway, Color color) {
    final dir = Offset(sway, 1);
    final len = 1400.0;
    final end = apex + dir * len;
    final perp = Offset(-dir.dy, dir.dx);
    final path = Path()
      ..moveTo(apex.dx, apex.dy)
      ..lineTo(end.dx + perp.dx * 190, end.dy + perp.dy * 190)
      ..lineTo(end.dx - perp.dx * 190, end.dy - perp.dy * 190)
      ..close();
    canvas.drawPath(
      path,
      Paint()
        ..shader = ui.Gradient.linear(apex, end, [
          color.withValues(alpha: 0.14),
          color.withValues(alpha: 0),
        ])
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final ph = t * math.pi * 2;
    // Aurora mesh: three soft colour pools drifting slowly.
    _blob(
      canvas,
      Offset(w * (0.20 + 0.04 * math.sin(ph)), h * 0.14),
      w * 0.42,
      _violet,
      0.19,
    );
    _blob(
      canvas,
      Offset(w * (0.84 + 0.03 * math.cos(ph)), h * 0.30),
      w * 0.34,
      _lime,
      0.13,
    );
    _blob(
      canvas,
      Offset(w * (0.55 + 0.05 * math.sin(ph + 2)), h * 0.92),
      w * 0.46,
      const Color(0xFF3E63DD),
      0.15,
    );
    _blob(
      canvas,
      Offset(w * 0.5, -h * 0.08),
      w * 0.55,
      const Color(0xFF8A6CFF),
      0.11,
    );
    // Twin followspot beams from the top corners, gentle sway.
    final sway = math.sin(ph) * 0.05;
    _beam(canvas, Offset(w * 0.10, -30), 0.22 + sway, _lime);
    _beam(canvas, Offset(w * 0.90, -30), -0.22 + sway, const Color(0xFF9678FF));
    // Pollen dot field over the aurora.
    const gap = 36.0;
    final cols = (w / gap).ceil();
    final rows = (h / gap).ceil();
    final paint = Paint();
    for (var r = 0; r <= rows; r++) {
      for (var c = 0; c <= cols; c++) {
        var x = c * gap + math.sin(ph + r * 0.7) * 3;
        var y = r * gap + math.cos(ph + c * 0.6) * 3;
        var alpha = 0.10;
        var radius = 1.6;
        final p = pointer;
        if (p != null) {
          final d = (Offset(x, y) - p).distance;
          if (d < 130) {
            final f = 1 - d / 130;
            alpha += f * 0.45;
            radius += f * 2.2;
            if (d > 1) {
              x += (x - p.dx) / d * f * 10;
              y += (y - p.dy) / d * f * 10;
            }
          }
        }
        paint.color = _lime.withValues(alpha: alpha.clamp(0, 0.6));
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
    // Soft vignette so edges fall away and centre content pops.
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = ui.Gradient.radial(
          Offset(w / 2, h * 0.42),
          math.max(w, h) * 0.75,
          [Colors.transparent, const Color(0xFF05071A).withValues(alpha: 0.42)],
          [0.55, 1],
        ),
    );
  }

  @override
  bool shouldRepaint(_StagePainter old) => old.pointer != pointer || old.t != t;
}

/// Staggered fade-rise entrance; instant under reduced motion.
class Entrance extends StatelessWidget {
  const Entrance({super.key, required this.index, required this.child});
  final int index;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    if (_reduced(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: _med + Duration(milliseconds: index * 70),
      curve: _ease,
      builder: (_, v, child) => Opacity(
        opacity: v.clamp(0, 1),
        child: Transform.translate(
          offset: Offset(0, 16 * (1 - v)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}

/// Prism / glow-ring CTA (original): spectral rim light travels slowly
/// around the pill; press gives a small spring scale. Text stays solid.
class PrismButton extends StatefulWidget {
  const PrismButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  @override
  State<PrismButton> createState() => _PrismButtonState();
}

class _PrismButtonState extends State<PrismButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );
  bool _pressed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_reduced(context)) {
      _spin.stop();
    } else if (!_spin.isAnimating) {
      _spin.repeat();
    }
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    return AnimatedScale(
      scale: _pressed ? 0.97 : 1,
      duration: _fast,
      curve: _ease,
      child: AnimatedBuilder(
        animation: _spin,
        builder: (_, child) => Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            gradient: SweepGradient(
              transform: GradientRotation(_spin.value * math.pi * 2),
              colors: const [
                _lime,
                _violet,
                Color(0xFF3E63DD),
                Color(0xFFF5A524),
                _lime,
              ],
            ),
            boxShadow: enabled
                ? [
                    BoxShadow(
                      color: _violet.withValues(alpha: 0.45),
                      blurRadius: 22,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : null,
          ),
          child: child,
        ),
        child: Material(
          color: _violet,
          borderRadius: BorderRadius.circular(999),
          child: InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: widget.onPressed,
            onTapDown: (_) => setState(() => _pressed = true),
            onTapUp: (_) => setState(() => _pressed = false),
            onTapCancel: () => setState(() => _pressed = false),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(widget.icon, color: Colors.white),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      widget.label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Vellum frosted-glass card (original): blur + sheen gradient + hairline
/// border. Content sits on a solid-enough tint to stay readable.
class GlassCard extends StatelessWidget {
  const GlassCard({super.key, required this.child, this.padding});
  final Widget child;
  final EdgeInsetsGeometry? padding;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: padding ?? const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withValues(alpha: 0.10),
                Colors.white.withValues(alpha: 0.04),
              ],
            ),
            border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Enamel-drop / liquid bead timer (original): gradient fill ends in a
/// glossy bead that squeezes as time runs low.
class BeadTimer extends StatelessWidget {
  const BeadTimer({super.key, required this.value, required this.danger});
  final double value; // 0..1 remaining
  final bool danger;
  @override
  Widget build(BuildContext context) {
    final color = danger ? const Color(0xFFE5484D) : _lime;
    return LayoutBuilder(
      builder: (_, c) {
        final w = (c.maxWidth * value.clamp(0, 1)).clamp(18.0, c.maxWidth);
        return SizedBox(
          height: 20,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 10,
                margin: const EdgeInsets.only(top: 5),
                decoration: BoxDecoration(
                  color: Colors.white12,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: _ease,
                width: w,
                height: 10,
                margin: const EdgeInsets.only(top: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  gradient: LinearGradient(colors: [_violet, color]),
                ),
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: _ease,
                left: w - 10,
                top: 0,
                child: Transform.scale(
                  scaleX: danger ? 0.82 : 1,
                  scaleY: danger ? 1.15 : 1,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color,
                      boxShadow: [
                        BoxShadow(
                          color: color.withValues(alpha: 0.6),
                          blurRadius: 12,
                        ),
                      ],
                    ),
                    child: Align(
                      alignment: const Alignment(-0.35, -0.45),
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Palimpsest wash reveal (original): a violet-lime wash sweeps across as
/// the new question/result appears behind it. Fast (<=650ms), never blocks.
class WashReveal extends StatelessWidget {
  const WashReveal({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    if (_reduced(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 650),
      curve: _ease,
      builder: (_, v, child) => Stack(
        children: [
          Opacity(opacity: (v * 1.6).clamp(0, 1), child: child),
          if (v < 1)
            Positioned.fill(
              child: IgnorePointer(
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: (1 - v).clamp(0, 1),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        colors: [
                          _violet.withValues(alpha: 0.35 * (1 - v)),
                          _lime.withValues(alpha: 0.25 * (1 - v)),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      child: child,
    );
  }
}

/// Animated score count-up.
class CountUp extends StatelessWidget {
  const CountUp({super.key, required this.value});
  final int value;
  @override
  Widget build(BuildContext context) {
    if (_reduced(context)) {
      return Text(
        '$value',
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      );
    }
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: value),
      duration: _med,
      curve: _ease,
      builder: (_, v, _) => Text(
        '$v',
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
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
      body: PollenBackground(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Entrance(
                    index: 0,
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _lime.withValues(alpha: 0.14),
                            boxShadow: [
                              BoxShadow(
                                color: _lime.withValues(alpha: 0.35),
                                blurRadius: 28,
                              ),
                            ],
                          ),
                          child: const Icon(Icons.bolt, size: 48, color: _lime),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'LiveQuiz Arena',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Many phones. One room. One live leaderboard.\n'
                          'Host a quiz, share the code, everyone plays together — '
                          'powered by Serverpod streams.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white70, height: 1.45),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),
                  Entrance(
                    index: 1,
                    child: GlassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextField(
                            controller: _name,
                            decoration: const InputDecoration(
                              labelText: 'Your nickname',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 16),
                          PrismButton(
                            label: 'Create a room (host)',
                            icon: Icons.play_circle_fill,
                            onPressed: _busy ? null : () => _go(true),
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
                              side: const BorderSide(color: _lime, width: 1.4),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(999),
                              ),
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
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Entrance(
                    index: 2,
                    child: Text(
                      'Team SIMATS · LightHouse Hackathon · Track 01 Here, Together',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                  ),
                ],
              ),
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
    try {
      client.quiz.watchRoom(_state.code).listen(
        (s) {
          if (mounted) setState(() => _state = s);
        },
        onError: (_) {},
      );
    } catch (_) {}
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
      body: PollenBackground(
        child: Center(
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
      ),
    );
  }

  List<Widget> _waiting(RoomState s) => [
    const Text(
      'Share this code with everyone in the room:',
      textAlign: TextAlign.center,
      style: TextStyle(color: Colors.white70),
    ),
    const SizedBox(height: 10),
    GlassCard(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: SelectableText(
              s.code,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.w900,
                letterSpacing: 8,
                color: _lime,
              ),
            ),
          ),
          Text(
            '${s.players.length} player(s) in the room · host: ${s.hostName}',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
    const SizedBox(height: 20),
    Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: s.players
          .asMap()
          .entries
          .map(
            (e) => Entrance(
              index: e.key,
              child: Chip(
                avatar: Icon(
                  e.value.isHost ? Icons.star : Icons.person,
                  size: 16,
                ),
                label: Text(e.value.nickname),
                side: BorderSide(
                  color: e.value.isHost
                      ? _lime.withValues(alpha: 0.7)
                      : Colors.white24,
                ),
              ),
            ),
          )
          .toList(),
    ),
    const SizedBox(height: 28),
    if (widget.isHost)
      PrismButton(
        label: 'Start quiz',
        icon: Icons.rocket_launch,
        onPressed: () => client.quiz.startGame(s.code),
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
      // Liquid bead progress across questions + bead timer for this question.
      Row(
        children: List.generate(s.totalQuestions, (i) {
          final done =
              i < s.currentQuestion || (i == s.currentQuestion && reveal);
          final current = i == s.currentQuestion;
          return Expanded(
            child: AnimatedContainer(
              duration: _med,
              curve: _ease,
              height: current ? 10 : 6,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                color: done
                    ? _lime
                    : current
                    ? _violet
                    : Colors.white12,
              ),
            ),
          );
        }),
      ),
      const SizedBox(height: 12),
      BeadTimer(
        value: reveal ? 0 : _secondsLeft / 20,
        danger: _secondsLeft <= 5 && !reveal,
      ),
      const SizedBox(height: 16),
      WashReveal(
        key: ValueKey('q-${s.currentQuestion}-${s.status}'),
        child: GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                s.questionText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$answered of ${s.players.length} answered',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white60),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 20),
      LayoutBuilder(
        builder: (_, c) {
          final cols = c.maxWidth < 420 ? 1 : 2;
          return GridView.count(
            crossAxisCount: cols,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: cols == 1 ? 4.2 : 2.4,
            children: List.generate(s.options.length, (i) {
              final isCorrect = reveal && i == s.correctIndex;
              final isMine =
                  _answeredFor == s.currentQuestion && _myChoice == i;
              final isWrongMine = reveal && isMine && !isCorrect;
              return Entrance(
                index: i,
                child: _AnswerTile(
                  label: '${'ABCD'[i]}. ${s.options[i]}',
                  color: isCorrect
                      ? _lime
                      : _optionColors[i % 4].withValues(
                          alpha: reveal && !isMine ? 0.35 : 1,
                        ),
                  foreground: isCorrect ? Colors.black : Colors.white,
                  ring: isMine
                      ? (isWrongMine ? Colors.redAccent : Colors.white)
                      : null,
                  glow: isCorrect,
                  onTap: reveal ? null : () => _answer(i),
                ),
              );
            }),
          );
        },
      ),
      if (_flash != null) ...[
        const SizedBox(height: 16),
        WashReveal(
          key: ValueKey('flash-$_flash'),
          child: Text(
            _flash!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _lime,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
      ],
      if (widget.isHost) ...[
        const SizedBox(height: 20),
        PrismButton(
          label: reveal
              ? (s.currentQuestion + 1 >= s.totalQuestions
                    ? 'Show final results'
                    : 'Next question')
              : 'Reveal answer now',
          icon: reveal ? Icons.skip_next : Icons.visibility,
          onPressed: () async {
            setState(() => _flash = null);
            await client.quiz.advance(s.code);
          },
        ),
      ],
    ];
  }

  List<Widget> _ended(RoomState s) {
    final winner = s.players.isEmpty ? null : s.players.first;
    return [
      WashReveal(
        key: const ValueKey('ended'),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _lime.withValues(alpha: 0.14),
                boxShadow: [
                  BoxShadow(
                    color: _lime.withValues(alpha: 0.4),
                    blurRadius: 36,
                  ),
                ],
              ),
              child: const Icon(Icons.emoji_events, size: 64, color: _lime),
            ),
            const SizedBox(height: 12),
            const Text(
              'Game over!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900),
            ),
            if (winner != null)
              Text(
                '${winner.nickname} wins with ${winner.score} points',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20, color: _lime),
              ),
          ],
        ),
      ),
      if (s.players.isNotEmpty) ...[
        const SizedBox(height: 24),
        _Podium(players: s.players.take(3).toList()),
      ],
      const SizedBox(height: 16),
      OutlinedButton(
        onPressed: () => Navigator.of(context).pop(),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.all(16),
          foregroundColor: _lime,
          side: const BorderSide(color: _lime, width: 1.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        child: const Text('Play again (new room)'),
      ),
    ];
  }

  Widget _leaderboard(RoomState s) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Row(
            children: [
              Icon(Icons.emoji_events, color: _lime, size: 20),
              SizedBox(width: 8),
              Text(
                'Live leaderboard',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...s.players.asMap().entries.map((e) {
            final leader = e.key == 0 && s.players.length > 1;
            final row = ListTile(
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
                style: TextStyle(
                  fontWeight: leader ? FontWeight.w800 : FontWeight.normal,
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (e.value.answered)
                    const Icon(Icons.check_circle, color: _lime, size: 18),
                  const SizedBox(width: 8),
                  CountUp(
                    key: ValueKey('score-${e.value.nickname}-${e.value.score}'),
                    value: e.value.score,
                  ),
                ],
              ),
            );
            if (!leader) return row;
            // Followspot (original): theatre beam + glow on the leader.
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    _lime.withValues(alpha: 0.20),
                    _lime.withValues(alpha: 0.05),
                  ],
                ),
                border: Border.all(color: _lime.withValues(alpha: 0.55)),
                boxShadow: [
                  BoxShadow(
                    color: _lime.withValues(alpha: 0.25),
                    blurRadius: 18,
                  ),
                ],
              ),
              child: Stack(
                children: [
                  const Positioned(
                    top: 0,
                    left: 26,
                    child: CustomPaint(
                      size: Size(36, 14),
                      painter: _BeamPainter(),
                    ),
                  ),
                  row,
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _BeamPainter extends CustomPainter {
  const _BeamPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width / 2 - 3, 0)
      ..lineTo(size.width / 2 + 3, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      path,
      Paint()..color = _lime.withValues(alpha: 0.35),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Answer tile with press wave (scale) + correct glow / wrong ring.
class _AnswerTile extends StatefulWidget {
  const _AnswerTile({
    required this.label,
    required this.color,
    required this.foreground,
    required this.ring,
    required this.glow,
    required this.onTap,
  });
  final String label;
  final Color color;
  final Color foreground;
  final Color? ring;
  final bool glow;
  final VoidCallback? onTap;
  @override
  State<_AnswerTile> createState() => _AnswerTileState();
}

class _AnswerTileState extends State<_AnswerTile> {
  bool _pressed = false;
  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _pressed ? 0.96 : 1,
      duration: _fast,
      curve: _ease,
      child: AnimatedContainer(
        duration: _med,
        curve: _ease,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: widget.glow
              ? [
                  BoxShadow(
                    color: _lime.withValues(alpha: 0.55),
                    blurRadius: 24,
                  ),
                ]
              : null,
        ),
        child: Material(
          color: widget.color,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: widget.onTap,
            onTapDown: (_) => setState(() => _pressed = true),
            onTapUp: (_) => setState(() => _pressed = false),
            onTapCancel: () => setState(() => _pressed = false),
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: widget.ring != null
                    ? Border.all(color: widget.ring!, width: 3)
                    : null,
              ),
              child: Text(
                widget.label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: widget.foreground,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Animated podium for the top 3 (heights rise in, staggered).
class _Podium extends StatelessWidget {
  const _Podium({required this.players});
  final List<PlayerInfo> players;
  @override
  Widget build(BuildContext context) {
    // Display order: 2nd, 1st, 3rd.
    final order = <int>[
      if (players.length > 1) 1,
      0,
      if (players.length > 2) 2,
    ];
    const heights = [110.0, 76.0, 56.0];
    const medals = [Color(0xFFFFC531), Color(0xFFC0C8D4), Color(0xFFD08A4E)];
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.center,
      children: order.map((rank) {
        final p = players[rank];
        return Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.emoji_events, color: medals[rank], size: 28),
              Text(
                p.nickname,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              Text(
                '${p.score} pts',
                style: const TextStyle(color: Colors.white60, fontSize: 12),
              ),
              const SizedBox(height: 8),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: heights[rank]),
                duration: _reduced(context)
                    ? Duration.zero
                    : _med + Duration(milliseconds: rank * 120),
                curve: _ease,
                builder: (_, h, _) => Container(
                  height: h,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: rank == 0
                          ? [_lime, _lime.withValues(alpha: 0.35)]
                          : [_violet, _violet.withValues(alpha: 0.35)],
                    ),
                  ),
                  alignment: Alignment.topCenter,
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    '${rank + 1}',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 20,
                      color: rank == 0 ? Colors.black : Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
