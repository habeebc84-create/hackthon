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
import 'package:serverpod/serverpod.dart' as _is;

abstract class QuizRoom
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['questionStartedAt'],
            ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = QuizRoomTable();

  static const db = QuizRoomRepository._();

  @override
  int? id;

  String code;

  String hostName;

  String status;

  int currentQuestion;

  DateTime? questionStartedAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [QuizRoom]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuizRoom copyWith({
    int? id,
    String? code,
    String? hostName,
    String? status,
    int? currentQuestion,
    DateTime? questionStartedAt = const _is.$UndefinedDateTime(),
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

  static QuizRoomInclude include() {
    return QuizRoomInclude._();
  }

  static QuizRoomIncludeList includeList({
    _is.WhereExpressionBuilder<QuizRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuizRoomTable>? orderBy,
    _is.OrderByListBuilder<QuizRoomTable>? orderByList,
    QuizRoomInclude? include,
  }) {
    return QuizRoomIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuizRoom.t),
      orderByList: orderByList?.call(QuizRoom.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
  @override
  QuizRoom copyWith({
    Object? id = _Undefined,
    String? code,
    String? hostName,
    String? status,
    int? currentQuestion,
    DateTime? questionStartedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return QuizRoom(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      hostName: hostName ?? this.hostName,
      status: status ?? this.status,
      currentQuestion: currentQuestion ?? this.currentQuestion,
      questionStartedAt: questionStartedAt is _is.UndefinedSentinel
          ? this.questionStartedAt
          : questionStartedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class QuizRoomUpdateTable extends _is.UpdateTable<QuizRoomTable> {
  QuizRoomUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> hostName(String value) => _is.ColumnValue(
    table.hostName,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> currentQuestion(int value) => _is.ColumnValue(
    table.currentQuestion,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> questionStartedAt(DateTime? value) =>
      _is.ColumnValue(
        table.questionStartedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class QuizRoomTable extends _is.Table<int?> {
  QuizRoomTable({super.tableRelation}) : super(tableName: 'quiz_room') {
    updateTable = QuizRoomUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    hostName = _is.ColumnString(
      'hostName',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    currentQuestion = _is.ColumnInt(
      'currentQuestion',
      this,
    );
    questionStartedAt = _is.ColumnDateTime(
      'questionStartedAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final QuizRoomUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnString hostName;

  late final _is.ColumnString status;

  late final _is.ColumnInt currentQuestion;

  late final _is.ColumnDateTime questionStartedAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    hostName,
    status,
    currentQuestion,
    questionStartedAt,
    createdAt,
  ];
}

class QuizRoomInclude extends _is.IncludeObject {
  QuizRoomInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => QuizRoom.t;
}

class QuizRoomIncludeList extends _is.IncludeList {
  QuizRoomIncludeList._({
    _is.WhereExpressionBuilder<QuizRoomTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuizRoom.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => QuizRoom.t;
}

class QuizRoomRepository {
  const QuizRoomRepository._();

  /// Returns a list of [QuizRoom]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<QuizRoom>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuizRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuizRoomTable>? orderBy,
    _is.OrderByListBuilder<QuizRoomTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuizRoom>(
      where: where?.call(QuizRoom.t),
      orderBy: orderBy?.call(QuizRoom.t),
      orderByList: orderByList?.call(QuizRoom.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [QuizRoom]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `QuizRoom.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<QuizRoom>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuizRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuizRoomTable>? orderBy,
    _is.OrderByListBuilder<QuizRoomTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<QuizRoom>(
      where: where?.call(QuizRoom.t),
      orderBy: orderBy?.call(QuizRoom.t),
      orderByList: orderByList?.call(QuizRoom.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [QuizRoom] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<QuizRoom?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuizRoomTable>? where,
    int? offset,
    _is.OrderByBuilder<QuizRoomTable>? orderBy,
    _is.OrderByListBuilder<QuizRoomTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuizRoom>(
      where: where?.call(QuizRoom.t),
      orderBy: orderBy?.call(QuizRoom.t),
      orderByList: orderByList?.call(QuizRoom.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuizRoom] by its [id] or null if no such row exists.
  Future<QuizRoom?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuizRoom>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuizRoom]s in the list and returns the inserted rows.
  ///
  /// The returned [QuizRoom]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuizRoom>> insert(
    _is.DatabaseSession session,
    List<QuizRoom> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuizRoom>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuizRoom] and returns the inserted row.
  ///
  /// The returned [QuizRoom] will have its `id` field set.
  Future<QuizRoom> insertRow(
    _is.DatabaseSession session,
    QuizRoom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuizRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuizRoom]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [QuizRoom]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuizRoom>> upsert(
    _is.DatabaseSession session,
    List<QuizRoom> rows, {
    required _is.ColumnSelections<QuizRoomTable> conflictColumns,
    _is.ColumnSelections<QuizRoomTable>? updateColumns,
    _is.WhereExpressionBuilder<QuizRoomTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuizRoom>(
      rows,
      conflictColumns: conflictColumns(QuizRoom.t),
      updateColumns: updateColumns?.call(QuizRoom.t),
      updateWhere: updateWhere?.call(QuizRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuizRoom] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [QuizRoom] will have its `id` field set.
  Future<QuizRoom?> upsertRow(
    _is.DatabaseSession session,
    QuizRoom row, {
    required _is.ColumnSelections<QuizRoomTable> conflictColumns,
    _is.ColumnSelections<QuizRoomTable>? updateColumns,
    _is.WhereExpressionBuilder<QuizRoomTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuizRoom>(
      row,
      conflictColumns: conflictColumns(QuizRoom.t),
      updateColumns: updateColumns?.call(QuizRoom.t),
      updateWhere: updateWhere?.call(QuizRoom.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuizRoom]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuizRoom>> update(
    _is.DatabaseSession session,
    List<QuizRoom> rows, {
    _is.ColumnSelections<QuizRoomTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuizRoom>(
      rows,
      columns: columns?.call(QuizRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuizRoom]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuizRoom> updateRow(
    _is.DatabaseSession session,
    QuizRoom row, {
    _is.ColumnSelections<QuizRoomTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuizRoom>(
      row,
      columns: columns?.call(QuizRoom.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuizRoom] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuizRoom?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<QuizRoomUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuizRoom>(
      id,
      columnValues: columnValues(QuizRoom.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuizRoom]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuizRoom>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuizRoomUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QuizRoomTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuizRoomTable>? orderBy,
    _is.OrderByListBuilder<QuizRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuizRoom>(
      columnValues: columnValues(QuizRoom.t.updateTable),
      where: where(QuizRoom.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuizRoom.t),
      orderByList: orderByList?.call(QuizRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuizRoom]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuizRoom>> delete(
    _is.DatabaseSession session,
    List<QuizRoom> rows, {
    _is.OrderByBuilder<QuizRoomTable>? orderBy,
    _is.OrderByListBuilder<QuizRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuizRoom>(
      rows,
      orderBy: orderBy?.call(QuizRoom.t),
      orderByList: orderByList?.call(QuizRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuizRoom].
  Future<QuizRoom> deleteRow(
    _is.DatabaseSession session,
    QuizRoom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuizRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuizRoom>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuizRoomTable> where,
    _is.OrderByBuilder<QuizRoomTable>? orderBy,
    _is.OrderByListBuilder<QuizRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuizRoom>(
      where: where(QuizRoom.t),
      orderBy: orderBy?.call(QuizRoom.t),
      orderByList: orderByList?.call(QuizRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuizRoomTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuizRoom>(
      where: where?.call(QuizRoom.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuizRoom] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuizRoomTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuizRoom>(
      where: where(QuizRoom.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
