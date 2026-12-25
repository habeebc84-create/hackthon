/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'quiz/answer_record.dart' as _ixy0s3sp;
import 'quiz/player.dart' as _irl4aj60;
import 'quiz/player_info.dart' as _i06jyenr;
import 'quiz/quiz_room.dart' as _izuyhkaz;
import 'quiz/room_state.dart' as _iegl9ans;
export 'greetings/greeting.dart';
export 'quiz/answer_record.dart';
export 'quiz/player.dart';
export 'quiz/player_info.dart';
export 'quiz/quiz_room.dart';
export 'quiz/room_state.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ixy0s3sp.AnswerRecord>,
          _is.getType<_irl4aj60.Player>,
          _is.getType<_i06jyenr.PlayerInfo>,
          _is.getType<_izuyhkaz.QuizRoom>,
          _is.getType<_iegl9ans.RoomState>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ixy0s3sp.AnswerRecord?>,
          _is.getType<_irl4aj60.Player?>,
          _is.getType<_i06jyenr.PlayerInfo?>,
          _is.getType<_izuyhkaz.QuizRoom?>,
          _is.getType<_iegl9ans.RoomState?>,
          _is.getType<List<String>>,
          _is.getType<List<_i06jyenr.PlayerInfo>>,
        ],
        modules: const [_isp.Protocol.new],
        classNames: const [
          'Greeting',
          'AnswerRecord',
          'Player',
          'PlayerInfo',
          'QuizRoom',
          'RoomState',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'answer_record',
      dartName: 'AnswerRecord',
      schema: 'public',
      module: 'livequiz',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nickname',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'questionIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'choiceIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'correct',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'points',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'quiz_player',
      dartName: 'Player',
      schema: 'public',
      module: 'livequiz',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nickname',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'score',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isHost',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'quiz_room',
      dartName: 'QuizRoom',
      schema: 'public',
      module: 'livequiz',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'hostName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'currentQuestion',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'questionStartedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ixy0s3sp.AnswerRecord) {
      return _ixy0s3sp.AnswerRecord.fromJson(data) as T;
    }
    if (t == _irl4aj60.Player) {
      return _irl4aj60.Player.fromJson(data) as T;
    }
    if (t == _i06jyenr.PlayerInfo) {
      return _i06jyenr.PlayerInfo.fromJson(data) as T;
    }
    if (t == _izuyhkaz.QuizRoom) {
      return _izuyhkaz.QuizRoom.fromJson(data) as T;
    }
    if (t == _iegl9ans.RoomState) {
      return _iegl9ans.RoomState.fromJson(data) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixy0s3sp.AnswerRecord?>()) {
      return (data != null ? _ixy0s3sp.AnswerRecord.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_irl4aj60.Player?>()) {
      return (data != null ? _irl4aj60.Player.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i06jyenr.PlayerInfo?>()) {
      return (data != null ? _i06jyenr.PlayerInfo.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izuyhkaz.QuizRoom?>()) {
      return (data != null ? _izuyhkaz.QuizRoom.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iegl9ans.RoomState?>()) {
      return (data != null ? _iegl9ans.RoomState.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i06jyenr.PlayerInfo>) {
      return (data as List)
              .map((e) => deserialize<_i06jyenr.PlayerInfo>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _ixy0s3sp.AnswerRecord => 'AnswerRecord',
      _irl4aj60.Player => 'Player',
      _i06jyenr.PlayerInfo => 'PlayerInfo',
      _izuyhkaz.QuizRoom => 'QuizRoom',
      _iegl9ans.RoomState => 'RoomState',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('livequiz.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ixy0s3sp.AnswerRecord():
        return 'AnswerRecord';
      case _irl4aj60.Player():
        return 'Player';
      case _i06jyenr.PlayerInfo():
        return 'PlayerInfo';
      case _izuyhkaz.QuizRoom():
        return 'QuizRoom';
      case _iegl9ans.RoomState():
        return 'RoomState';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'AnswerRecord') {
      return deserialize<_ixy0s3sp.AnswerRecord>(data['data']);
    }
    if (dataClassName == 'Player') {
      return deserialize<_irl4aj60.Player>(data['data']);
    }
    if (dataClassName == 'PlayerInfo') {
      return deserialize<_i06jyenr.PlayerInfo>(data['data']);
    }
    if (dataClassName == 'QuizRoom') {
      return deserialize<_izuyhkaz.QuizRoom>(data['data']);
    }
    if (dataClassName == 'RoomState') {
      return deserialize<_iegl9ans.RoomState>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ixy0s3sp.AnswerRecord:
        return _ixy0s3sp.AnswerRecord.t;
      case _irl4aj60.Player:
        return _irl4aj60.Player.t;
      case _izuyhkaz.QuizRoom:
        return _izuyhkaz.QuizRoom.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'livequiz';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
