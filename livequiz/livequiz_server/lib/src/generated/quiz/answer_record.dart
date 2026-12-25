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

abstract class AnswerRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      correct: _is.BoolJsonExtension.fromJson(jsonSerialization['correct']),
      points: jsonSerialization['points'] as int,
    );
  }

  static final t = AnswerRecordTable();

  static const db = AnswerRecordRepository._();

  @override
  int? id;

  String roomCode;

  String nickname;

  int questionIndex;

  int choiceIndex;

  bool correct;

  int points;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AnswerRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static AnswerRecordInclude include() {
    return AnswerRecordInclude._();
  }

  static AnswerRecordIncludeList includeList({
    _is.WhereExpressionBuilder<AnswerRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnswerRecordTable>? orderBy,
    _is.OrderByListBuilder<AnswerRecordTable>? orderByList,
    AnswerRecordInclude? include,
  }) {
    return AnswerRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AnswerRecord.t),
      orderByList: orderByList?.call(AnswerRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class AnswerRecordUpdateTable extends _is.UpdateTable<AnswerRecordTable> {
  AnswerRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> roomCode(String value) => _is.ColumnValue(
    table.roomCode,
    value,
  );

  _is.ColumnValue<String, String> nickname(String value) => _is.ColumnValue(
    table.nickname,
    value,
  );

  _is.ColumnValue<int, int> questionIndex(int value) => _is.ColumnValue(
    table.questionIndex,
    value,
  );

  _is.ColumnValue<int, int> choiceIndex(int value) => _is.ColumnValue(
    table.choiceIndex,
    value,
  );

  _is.ColumnValue<bool, bool> correct(bool value) => _is.ColumnValue(
    table.correct,
    value,
  );

  _is.ColumnValue<int, int> points(int value) => _is.ColumnValue(
    table.points,
    value,
  );
}

class AnswerRecordTable extends _is.Table<int?> {
  AnswerRecordTable({super.tableRelation}) : super(tableName: 'answer_record') {
    updateTable = AnswerRecordUpdateTable(this);
    roomCode = _is.ColumnString(
      'roomCode',
      this,
    );
    nickname = _is.ColumnString(
      'nickname',
      this,
    );
    questionIndex = _is.ColumnInt(
      'questionIndex',
      this,
    );
    choiceIndex = _is.ColumnInt(
      'choiceIndex',
      this,
    );
    correct = _is.ColumnBool(
      'correct',
      this,
    );
    points = _is.ColumnInt(
      'points',
      this,
    );
  }

  late final AnswerRecordUpdateTable updateTable;

  late final _is.ColumnString roomCode;

  late final _is.ColumnString nickname;

  late final _is.ColumnInt questionIndex;

  late final _is.ColumnInt choiceIndex;

  late final _is.ColumnBool correct;

  late final _is.ColumnInt points;

  @override
  List<_is.Column> get columns => [
    id,
    roomCode,
    nickname,
    questionIndex,
    choiceIndex,
    correct,
    points,
  ];
}

class AnswerRecordInclude extends _is.IncludeObject {
  AnswerRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AnswerRecord.t;
}

class AnswerRecordIncludeList extends _is.IncludeList {
  AnswerRecordIncludeList._({
    _is.WhereExpressionBuilder<AnswerRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AnswerRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AnswerRecord.t;
}

class AnswerRecordRepository {
  const AnswerRecordRepository._();

  /// Returns a list of [AnswerRecord]s matching the given query parameters.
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
  Future<List<AnswerRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnswerRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnswerRecordTable>? orderBy,
    _is.OrderByListBuilder<AnswerRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AnswerRecord>(
      where: where?.call(AnswerRecord.t),
      orderBy: orderBy?.call(AnswerRecord.t),
      orderByList: orderByList?.call(AnswerRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AnswerRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AnswerRecord.t`.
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
  _ida.Stream<List<AnswerRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnswerRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnswerRecordTable>? orderBy,
    _is.OrderByListBuilder<AnswerRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AnswerRecord>(
      where: where?.call(AnswerRecord.t),
      orderBy: orderBy?.call(AnswerRecord.t),
      orderByList: orderByList?.call(AnswerRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AnswerRecord] matching the given query parameters.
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
  Future<AnswerRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnswerRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<AnswerRecordTable>? orderBy,
    _is.OrderByListBuilder<AnswerRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AnswerRecord>(
      where: where?.call(AnswerRecord.t),
      orderBy: orderBy?.call(AnswerRecord.t),
      orderByList: orderByList?.call(AnswerRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AnswerRecord] by its [id] or null if no such row exists.
  Future<AnswerRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AnswerRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AnswerRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [AnswerRecord]s will have their `id` fields set.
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
  Future<List<AnswerRecord>> insert(
    _is.DatabaseSession session,
    List<AnswerRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AnswerRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AnswerRecord] and returns the inserted row.
  ///
  /// The returned [AnswerRecord] will have its `id` field set.
  Future<AnswerRecord> insertRow(
    _is.DatabaseSession session,
    AnswerRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AnswerRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AnswerRecord]s in the list and returns the resulting rows.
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
  /// The returned [AnswerRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AnswerRecord>> upsert(
    _is.DatabaseSession session,
    List<AnswerRecord> rows, {
    required _is.ColumnSelections<AnswerRecordTable> conflictColumns,
    _is.ColumnSelections<AnswerRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<AnswerRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AnswerRecord>(
      rows,
      conflictColumns: conflictColumns(AnswerRecord.t),
      updateColumns: updateColumns?.call(AnswerRecord.t),
      updateWhere: updateWhere?.call(AnswerRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AnswerRecord] and returns the resulting row.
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
  /// The returned [AnswerRecord] will have its `id` field set.
  Future<AnswerRecord?> upsertRow(
    _is.DatabaseSession session,
    AnswerRecord row, {
    required _is.ColumnSelections<AnswerRecordTable> conflictColumns,
    _is.ColumnSelections<AnswerRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<AnswerRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AnswerRecord>(
      row,
      conflictColumns: conflictColumns(AnswerRecord.t),
      updateColumns: updateColumns?.call(AnswerRecord.t),
      updateWhere: updateWhere?.call(AnswerRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [AnswerRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AnswerRecord>> update(
    _is.DatabaseSession session,
    List<AnswerRecord> rows, {
    _is.ColumnSelections<AnswerRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AnswerRecord>(
      rows,
      columns: columns?.call(AnswerRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AnswerRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AnswerRecord> updateRow(
    _is.DatabaseSession session,
    AnswerRecord row, {
    _is.ColumnSelections<AnswerRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AnswerRecord>(
      row,
      columns: columns?.call(AnswerRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AnswerRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AnswerRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AnswerRecordUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AnswerRecord>(
      id,
      columnValues: columnValues(AnswerRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AnswerRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AnswerRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AnswerRecordUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AnswerRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AnswerRecordTable>? orderBy,
    _is.OrderByListBuilder<AnswerRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AnswerRecord>(
      columnValues: columnValues(AnswerRecord.t.updateTable),
      where: where(AnswerRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AnswerRecord.t),
      orderByList: orderByList?.call(AnswerRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AnswerRecord]s in the list and returns the deleted rows.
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
  Future<List<AnswerRecord>> delete(
    _is.DatabaseSession session,
    List<AnswerRecord> rows, {
    _is.OrderByBuilder<AnswerRecordTable>? orderBy,
    _is.OrderByListBuilder<AnswerRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AnswerRecord>(
      rows,
      orderBy: orderBy?.call(AnswerRecord.t),
      orderByList: orderByList?.call(AnswerRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AnswerRecord].
  Future<AnswerRecord> deleteRow(
    _is.DatabaseSession session,
    AnswerRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AnswerRecord>(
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
  Future<List<AnswerRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AnswerRecordTable> where,
    _is.OrderByBuilder<AnswerRecordTable>? orderBy,
    _is.OrderByListBuilder<AnswerRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AnswerRecord>(
      where: where(AnswerRecord.t),
      orderBy: orderBy?.call(AnswerRecord.t),
      orderByList: orderByList?.call(AnswerRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AnswerRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AnswerRecord>(
      where: where?.call(AnswerRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AnswerRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AnswerRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AnswerRecord>(
      where: where(AnswerRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
