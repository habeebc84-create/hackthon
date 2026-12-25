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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Player
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Player._({
    this.id,
    required this.roomCode,
    required this.nickname,
    required this.score,
    required this.isHost,
  });

  factory Player({
    int? id,
    required String roomCode,
    required String nickname,
    required int score,
    required bool isHost,
  }) = _PlayerImpl;

  factory Player.fromJson(Map<String, dynamic> jsonSerialization) {
    return Player(
      id: jsonSerialization['id'] as int?,
      roomCode: jsonSerialization['roomCode'] as String,
      nickname: jsonSerialization['nickname'] as String,
      score: jsonSerialization['score'] as int,
      isHost: _isc.BoolJsonExtension.fromJson(jsonSerialization['isHost']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String roomCode;

  String nickname;

  int score;

  bool isHost;

  /// Returns a shallow copy of this [Player]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Player copyWith({
    int? id,
    String? roomCode,
    String? nickname,
    int? score,
    bool? isHost,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Player',
      if (id != null) 'id': id,
      'roomCode': roomCode,
      'nickname': nickname,
      'score': score,
      'isHost': isHost,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Player',
      if (id != null) 'id': id,
      'roomCode': roomCode,
      'nickname': nickname,
      'score': score,
      'isHost': isHost,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlayerImpl extends Player {
  _PlayerImpl({
    int? id,
    required String roomCode,
    required String nickname,
    required int score,
    required bool isHost,
  }) : super._(
         id: id,
         roomCode: roomCode,
         nickname: nickname,
         score: score,
         isHost: isHost,
       );

  /// Returns a shallow copy of this [Player]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Player copyWith({
    Object? id = _Undefined,
    String? roomCode,
    String? nickname,
    int? score,
    bool? isHost,
  }) {
    return Player(
      id: id is int? ? id : this.id,
      roomCode: roomCode ?? this.roomCode,
      nickname: nickname ?? this.nickname,
      score: score ?? this.score,
      isHost: isHost ?? this.isHost,
    );
  }
}
