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

abstract class PlayerInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlayerInfo._({
    required this.nickname,
    required this.score,
    required this.isHost,
    required this.answered,
  });

  factory PlayerInfo({
    required String nickname,
    required int score,
    required bool isHost,
    required bool answered,
  }) = _PlayerInfoImpl;

  factory PlayerInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlayerInfo(
      nickname: jsonSerialization['nickname'] as String,
      score: jsonSerialization['score'] as int,
      isHost: _isc.BoolJsonExtension.fromJson(jsonSerialization['isHost']),
      answered: _isc.BoolJsonExtension.fromJson(jsonSerialization['answered']),
    );
  }

  String nickname;

  int score;

  bool isHost;

  bool answered;

  /// Returns a shallow copy of this [PlayerInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlayerInfo copyWith({
    String? nickname,
    int? score,
    bool? isHost,
    bool? answered,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlayerInfo',
      'nickname': nickname,
      'score': score,
      'isHost': isHost,
      'answered': answered,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlayerInfo',
      'nickname': nickname,
      'score': score,
      'isHost': isHost,
      'answered': answered,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PlayerInfoImpl extends PlayerInfo {
  _PlayerInfoImpl({
    required String nickname,
    required int score,
    required bool isHost,
    required bool answered,
  }) : super._(
         nickname: nickname,
         score: score,
         isHost: isHost,
         answered: answered,
       );

  /// Returns a shallow copy of this [PlayerInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlayerInfo copyWith({
    String? nickname,
    int? score,
    bool? isHost,
    bool? answered,
  }) {
    return PlayerInfo(
      nickname: nickname ?? this.nickname,
      score: score ?? this.score,
      isHost: isHost ?? this.isHost,
      answered: answered ?? this.answered,
    );
  }
}
