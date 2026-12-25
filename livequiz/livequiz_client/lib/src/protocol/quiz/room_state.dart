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
import 'package:livequiz_client/src/protocol/protocol.dart' as _ir2bwfvw;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../quiz/player_info.dart' as _igy4vnef;

abstract class RoomState
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomState._({
    required this.code,
    required this.status,
    required this.hostName,
    required this.currentQuestion,
    required this.totalQuestions,
    required this.questionText,
    required this.options,
    required this.correctIndex,
    this.questionStartedAt,
    required this.players,
  });

  factory RoomState({
    required String code,
    required String status,
    required String hostName,
    required int currentQuestion,
    required int totalQuestions,
    required String questionText,
    required List<String> options,
    required int correctIndex,
    DateTime? questionStartedAt,
    required List<_igy4vnef.PlayerInfo> players,
  }) = _RoomStateImpl;

  factory RoomState.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomState(
      code: jsonSerialization['code'] as String,
      status: jsonSerialization['status'] as String,
      hostName: jsonSerialization['hostName'] as String,
      currentQuestion: jsonSerialization['currentQuestion'] as int,
      totalQuestions: jsonSerialization['totalQuestions'] as int,
      questionText: jsonSerialization['questionText'] as String,
      options: _ir2bwfvw.Protocol().deserialize<List<String>>(
        jsonSerialization['options'],
      ),
      correctIndex: jsonSerialization['correctIndex'] as int,
      questionStartedAt: jsonSerialization['questionStartedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['questionStartedAt'],
            ),
      players: _ir2bwfvw.Protocol().deserialize<List<_igy4vnef.PlayerInfo>>(
        jsonSerialization['players'],
      ),
    );
  }

  String code;

  String status;

  String hostName;

  int currentQuestion;

  int totalQuestions;

  String questionText;

  List<String> options;

  int correctIndex;

  DateTime? questionStartedAt;

  List<_igy4vnef.PlayerInfo> players;

  /// Returns a shallow copy of this [RoomState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomState copyWith({
    String? code,
    String? status,
    String? hostName,
    int? currentQuestion,
    int? totalQuestions,
    String? questionText,
    List<String>? options,
    int? correctIndex,
    DateTime? questionStartedAt = const _isc.$UndefinedDateTime(),
    List<_igy4vnef.PlayerInfo>? players,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomState',
      'code': code,
      'status': status,
      'hostName': hostName,
      'currentQuestion': currentQuestion,
      'totalQuestions': totalQuestions,
      'questionText': questionText,
      'options': options.toJson(),
      'correctIndex': correctIndex,
      if (questionStartedAt != null)
        'questionStartedAt': questionStartedAt?.toJson(),
      'players': players.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomState',
      'code': code,
      'status': status,
      'hostName': hostName,
      'currentQuestion': currentQuestion,
      'totalQuestions': totalQuestions,
      'questionText': questionText,
      'options': options.toJson(),
      'correctIndex': correctIndex,
      if (questionStartedAt != null)
        'questionStartedAt': questionStartedAt?.toJson(),
      'players': players.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RoomStateImpl extends RoomState {
  _RoomStateImpl({
    required String code,
    required String status,
    required String hostName,
    required int currentQuestion,
    required int totalQuestions,
    required String questionText,
    required List<String> options,
    required int correctIndex,
    DateTime? questionStartedAt,
    required List<_igy4vnef.PlayerInfo> players,
  }) : super._(
         code: code,
         status: status,
         hostName: hostName,
         currentQuestion: currentQuestion,
         totalQuestions: totalQuestions,
         questionText: questionText,
         options: options,
         correctIndex: correctIndex,
         questionStartedAt: questionStartedAt,
         players: players,
       );

  /// Returns a shallow copy of this [RoomState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomState copyWith({
    String? code,
    String? status,
    String? hostName,
    int? currentQuestion,
    int? totalQuestions,
    String? questionText,
    List<String>? options,
    int? correctIndex,
    DateTime? questionStartedAt = const _isc.$UndefinedDateTime(),
    List<_igy4vnef.PlayerInfo>? players,
  }) {
    return RoomState(
      code: code ?? this.code,
      status: status ?? this.status,
      hostName: hostName ?? this.hostName,
      currentQuestion: currentQuestion ?? this.currentQuestion,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      questionText: questionText ?? this.questionText,
      options: options ?? this.options.map((e0) => e0).toList(),
      correctIndex: correctIndex ?? this.correctIndex,
      questionStartedAt: questionStartedAt is _isc.UndefinedSentinel
          ? this.questionStartedAt
          : questionStartedAt,
      players: players ?? this.players.map((e0) => e0.copyWith()).toList(),
    );
  }
}
