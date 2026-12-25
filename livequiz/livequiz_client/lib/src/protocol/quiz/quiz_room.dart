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

abstract class QuizRoom
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QuizRoom._({
    this.id,
    required this.code,
    required this.hostName,
    required this.status,
    required this.currentQuestion,
    this.questionStartedAt,
    required this.createdAt,
  });

  factory QuizRoom({
    int? id,
    required String code,
    required String hostName,
    required String status,
    required int currentQuestion,
    DateTime? questionStartedAt,
    required DateTime createdAt,
  }) = _QuizRoomImpl;

  factory QuizRoom.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuizRoom(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      hostName: jsonSerialization['hostName'] as String,
      status: jsonSerialization['status'] as String,
      currentQuestion: jsonSerialization['currentQuestion'] as int,
      questionStartedAt: jsonSerialization['questionStartedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['questionStartedAt'],
            ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  String hostName;

  String status;

  int currentQuestion;

  DateTime? questionStartedAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [QuizRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QuizRoom copyWith({
    int? id,
    String? code,
    String? hostName,
    String? status,
    int? currentQuestion,
    DateTime? questionStartedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuizRoom',
      if (id != null) 'id': id,
      'code': code,
      'hostName': hostName,
      'status': status,
      'currentQuestion': currentQuestion,
      if (questionStartedAt != null)
        'questionStartedAt': questionStartedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuizRoom',
      if (id != null) 'id': id,
      'code': code,
      'hostName': hostName,
      'status': status,
      'currentQuestion': currentQuestion,
      if (questionStartedAt != null)
        'questionStartedAt': questionStartedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuizRoomImpl extends QuizRoom {
  _QuizRoomImpl({
    int? id,
    required String code,
    required String hostName,
    required String status,
    required int currentQuestion,
    DateTime? questionStartedAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         code: code,
         hostName: hostName,
         status: status,
         currentQuestion: currentQuestion,
         questionStartedAt: questionStartedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [QuizRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QuizRoom copyWith({
    Object? id = _Undefined,
    String? code,
    String? hostName,
    String? status,
    int? currentQuestion,
    DateTime? questionStartedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return QuizRoom(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      hostName: hostName ?? this.hostName,
      status: status ?? this.status,
      currentQuestion: currentQuestion ?? this.currentQuestion,
      questionStartedAt: questionStartedAt is _isc.UndefinedSentinel
          ? this.questionStartedAt
          : questionStartedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
