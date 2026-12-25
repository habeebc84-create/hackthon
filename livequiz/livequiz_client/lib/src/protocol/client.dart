/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:livequiz_client/src/protocol/greetings/greeting.dart'
    as _igc70d2d;
import 'package:livequiz_client/src/protocol/quiz/room_state.dart' as _iri1eemf;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_igc70d2d.Greeting> hello(String name) =>
      caller.callServerEndpoint<_igc70d2d.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// LiveQuiz Arena endpoint. Rooms, players and answers live in PostgreSQL;
/// every mutation broadcasts the fresh [RoomState] on a per-room channel so
/// all phones in the room update live over Serverpod streaming.
/// {@category Endpoint}
class EndpointQuiz extends _isc.EndpointRef {
  EndpointQuiz(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'quiz';

  /// Host creates a room and gets a 6-character join code.
  _ida.Future<_iri1eemf.RoomState> createRoom(String hostName) =>
      caller.callServerEndpoint<_iri1eemf.RoomState>(
        'quiz',
        'createRoom',
        {'hostName': hostName},
      );

  /// Player joins with the room code + a nickname. Rejoining with the same
  /// nickname returns the existing player (safe for reconnects).
  _ida.Future<_iri1eemf.RoomState> joinRoom(
    String code,
    String nickname,
  ) => caller.callServerEndpoint<_iri1eemf.RoomState>(
    'quiz',
    'joinRoom',
    {
      'code': code,
      'nickname': nickname,
    },
  );

  _ida.Future<_iri1eemf.RoomState> getState(String code) =>
      caller.callServerEndpoint<_iri1eemf.RoomState>(
        'quiz',
        'getState',
        {'code': code},
      );

  /// Live stream of room state for every phone in the room.
  _ida.Stream<_iri1eemf.RoomState> watchRoom(String code) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iri1eemf.RoomState>,
        _iri1eemf.RoomState
      >(
        'quiz',
        'watchRoom',
        {'code': code},
        {},
      );

  _ida.Future<_iri1eemf.RoomState> startGame(String code) =>
      caller.callServerEndpoint<_iri1eemf.RoomState>(
        'quiz',
        'startGame',
        {'code': code},
      );

  /// Host reveals the answer / moves on. From question -> reveal,
  /// from reveal -> next question, after the last -> ended.
  _ida.Future<_iri1eemf.RoomState> advance(String code) =>
      caller.callServerEndpoint<_iri1eemf.RoomState>(
        'quiz',
        'advance',
        {'code': code},
      );

  /// Submit an answer; returns points earned. One answer per player per
  /// question. When everyone has answered, the room auto-reveals.
  _ida.Future<int> submitAnswer(
    String code,
    String nickname,
    int choiceIndex,
  ) => caller.callServerEndpoint<int>(
    'quiz',
    'submitAnswer',
    {
      'code': code,
      'nickname': nickname,
      'choiceIndex': choiceIndex,
    },
  );

  /// Host ends the game and cleans the room up.
  _ida.Future<_iri1eemf.RoomState> endGame(String code) =>
      caller.callServerEndpoint<_iri1eemf.RoomState>(
        'quiz',
        'endGame',
        {'code': code},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointQuiz quiz = EndpointQuiz(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'greeting': greeting,
    'quiz': quiz,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
