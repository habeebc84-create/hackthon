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

abstract class AnswerRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AnswerRecord._({
    this.id,
    required this.roomCode,
    required this.nickname,
    required this.questionIndex,
    required this.choiceIndex,
    required this.correct,
    required this.points,
  });

  factory AnswerRecord({
    int? id,
    required String roomCode,
    required String nickname,
    required int questionIndex,
    required int choiceIndex,
    required bool correct,
    required int points,
  }) = _AnswerRecordImpl;

  factory AnswerRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return AnswerRecord(
      id: jsonSerialization['id'] as int?,
      roomCode: jsonSerialization['roomCode'] as String,
      nickname: jsonSerialization['nickname'] as String,
      questionIndex: jsonSerialization['questionIndex'] as int,
      choiceIndex: jsonSerialization['choiceIndex'] as int,
      correct: _isc.BoolJsonExtension.fromJson(jsonSerialization['correct']),
      points: jsonSerialization['points'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String roomCode;

  String nickname;

  int questionIndex;

  int choiceIndex;

  bool correct;

  int points;

  /// Returns a shallow copy of this [AnswerRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AnswerRecord copyWith({
    int? id,
    String? roomCode,
    String? nickname,
    int? questionIndex,
    int? choiceIndex,
    bool? correct,
    int? points,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AnswerRecord',
      if (id != null) 'id': id,
      'roomCode': roomCode,
      'nickname': nickname,
      'questionIndex': questionIndex,
      'choiceIndex': choiceIndex,
      'correct': correct,
      'points': points,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AnswerRecord',
      if (id != null) 'id': id,
      'roomCode': roomCode,
      'nickname': nickname,
      'questionIndex': questionIndex,
      'choiceIndex': choiceIndex,
      'correct': correct,
      'points': points,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AnswerRecordImpl extends AnswerRecord {
  _AnswerRecordImpl({
    int? id,
    required String roomCode,
    required String nickname,
    required int questionIndex,
    required int choiceIndex,
    required bool correct,
    required int points,
  }) : super._(
         id: id,
         roomCode: roomCode,
         nickname: nickname,
         questionIndex: questionIndex,
         choiceIndex: choiceIndex,
         correct: correct,
         points: points,
       );

  /// Returns a shallow copy of this [AnswerRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AnswerRecord copyWith({
    Object? id = _Undefined,
    String? roomCode,
    String? nickname,
    int? questionIndex,
    int? choiceIndex,
    bool? correct,
    int? points,
  }) {
    return AnswerRecord(
      id: id is int? ? id : this.id,
      roomCode: roomCode ?? this.roomCode,
      nickname: nickname ?? this.nickname,
      questionIndex: questionIndex ?? this.questionIndex,
      choiceIndex: choiceIndex ?? this.choiceIndex,
      correct: correct ?? this.correct,
      points: points ?? this.points,
    );
  }
}
