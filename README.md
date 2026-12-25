# LiveQuiz Arena ⚡

**Many phones. One room. One live leaderboard.**

Built for the **LightHouse Hackathon** (Eleccio × Serverpod) — **Track 01: Here, Together**
by **Team SIMATS** (Cheppali Habeeb, Totti Arhan, Shaik Rafiqhuddin).

A host creates a room and gets a 6-character join code. Everyone in the room —
classroom, hall, campus event — joins from their own phone/browser with just a
nickname. The host starts the quiz; every phone shows the same question with a
20-second timer, answers are scored on the server (100 base + up to 100 speed
bonus), the correct answer reveals automatically when everyone has answered,
and the leaderboard updates live on every device **without refresh**.

## How Serverpod is used (meaningfully)

- **PostgreSQL models** (`.spy.yaml` → tables): `QuizRoom`, `Player`,
  `AnswerRecord` — rooms, players, scores and every answer are persisted.
- **Typed endpoints**: `createRoom`, `joinRoom`, `startGame`, `advance`,
  `submitAnswer`, `getState`, `endGame` in
  `livequiz/livequiz_server/lib/src/quiz/quiz_endpoint.dart`.
- **Real-time streaming**: `watchRoom` is a Serverpod streaming method;
  every mutation broadcasts the fresh `RoomState` on a per-room channel via
  `session.messages.postMessage`, so all phones sync instantly over WebSockets.
  A 2-second polling fallback keeps clients fresh if a stream drops.
- **Flutter web client** served by the Serverpod web server, generated
  type-safe client (`livequiz_client`) shared end to end.
- **Room lifecycle**: `waiting → question → reveal → … → ended`, with
  auto-reveal when all players answered and host controls to reveal/advance.

## Run locally

```bash
# Flutter 3.44+ (Dart included), then:
dart install serverpod_cli
cd livequiz
serverpod start        # server + embedded PostgreSQL + Flutter app
```

Or manually:

```bash
cd livequiz/livequiz_server
dart run bin/main.dart --apply-migrations   # API :8080, web :8082
cd ../livequiz_flutter
flutter build web --base-href / --no-web-resources-cdn \
  --output ../livequiz_server/web/app
```

## Deploy (Serverpod Cloud)

```bash
cd livequiz
serverpod cloud launch   # signs in, creates project, deploys
# live at https://<project-id>.serverpod.space
```

## Verify

```bash
cd livequiz/livequiz_server
dart test test/quiz_logic_test.dart     # scoring / room-logic unit tests
dart run tool/two_client_check.dart     # host+player end-to-end vs local server
```

The two-client check creates a room, joins a second client, subscribes to the
live stream, answers right/wrong, verifies auto-reveal + leaderboard order,
plays to `ended`, and asserts stream events arrived.

## 3-minute demo script

1. **0:00** Host opens the app, enters nickname, taps **Create a room** —
   big join code appears.
2. **0:30** Second phone/browser joins with the code + nickname; both
   screens show both players instantly.
3. **0:50** Host taps **Start quiz**. Same question + timer on both phones.
4. **1:10** Both answer; points flash, answer auto-reveals, leaderboard
   reorders live.
5. **1:40** Host advances through questions; speed bonus rewards fast answers.
6. **2:40** Final question → **Game over**, winner + full leaderboard.

## Project layout

```
livequiz/
  livequiz_server/    Serverpod server (models, endpoints, migrations)
  livequiz_client/    Generated type-safe client
  livequiz_flutter/   Flutter app (web + mobile)
screenshots/          App screenshots
```

## Tools & AI disclosure

Built with Flutter, Dart and Serverpod 4.2 (open source). AI assistance
(Muse, Meta AI) was used for code generation and documentation; the team
reviewed, tested and verified the result (unit tests + two-client end-to-end
check + live screenshots). No secrets are committed — `config/passwords.yaml`
is gitignored and Serverpod Cloud manages production secrets.

## UI v2 — game-show motion design

Original Flutter implementations inspired by animated-component references
at [Scrolltide](https://www.scrolltide.co/components) (inspiration only; no
Scrolltide code, prompts or assets used):

- **Followspot** — theatre beam + glow on the leaderboard leader.
- **Prism Key / Glow Ring** — spectral rim light travelling around the
  primary CTA (Create room / Start quiz / Next question), press spring.
- **Vellum** — frosted-glass cards (join panel, room code, question,
  leaderboard) with sheen and hairline borders.
- **Enamel Drop / liquid bead** — glossy bead timer that squeezes as time
  runs low, plus bead-style question progress segments.
- **Palimpsest wash** — violet-lime colour wash sweeps in each new
  question/reveal and points flash (fast, never blocks reading).
- **Pollen field** — pointer-reactive dot grid that glows and parts around
  the cursor; capped density, subtle alpha, text stays crisp.
- Answer tiles press-scale with correct-answer glow and wrong-pick ring;
  scores count up; final podium bars rise in staggered order; staggered
  fade-rise entrances throughout. One motion system (easeOutCubic,
  260–650 ms), reduced-motion respected, mobile single-column answers.

## UI v3 — premium background + instant loading splash

- **Premium stage background** on every screen (home, lobby, question,
  leaderboard): layered aurora gradient mesh (violet/lime/blue colour pools
  drifting slowly), twin followspot beams from the top corners, pollen dot
  field, and a soft vignette — original Flutter `CustomPaint`, inspired by
  [Scrolltide](https://www.scrolltide.co/components) references (inspiration
  only; no Scrolltide code, prompts or assets used). Low alphas and capped
  density keep text crisp; still frame under reduced motion.
- **"Not opening" fix:** the web build is ~10 MB (CanvasKit + app JS) and
  the host serves it uncompressed, so first load on mobile previously sat
  on a blank white page with no feedback. `web/index.html` now paints an
  instant premium splash (inline CSS only — aurora, beams, pollen,
  branding, loading bar, "Loading arena…") before any JavaScript loads,
  preloads `main.dart.js` + CanvasKit in parallel with the bootstrap, shows
  an honest slow-network hint with retry after 12 s, and fades out on
  Flutter's first frame. Page title/meta/theme colour also fixed.
- Renderer note: CanvasKit kept (HTML renderer is removed in current
  Flutter; the app's blur/glass effects need CanvasKit). Repeat visits are
  fast via browser cache; first-visit cost is covered by the splash.
