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

abstract class Nest implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Nest._({
    this.id,
    required this.label,
    required this.layingDate,
    this.predictedHatchDate,
    this.temperatureSamplesJson,
  });

  factory Nest({
    int? id,
    required String label,
    required DateTime layingDate,
    DateTime? predictedHatchDate,
    String? temperatureSamplesJson,
  }) = _NestImpl;

  factory Nest.fromJson(Map<String, dynamic> jsonSerialization) {
    return Nest(
      id: jsonSerialization['id'] as int?,
      label: jsonSerialization['label'] as String,
      layingDate:
          _is.DateTimeJsonExtension.fromJson(jsonSerialization['layingDate']),
      predictedHatchDate: jsonSerialization['predictedHatchDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['predictedHatchDate']),
      temperatureSamplesJson:
          jsonSerialization['temperatureSamplesJson'] as String?,
    );
  }

  static final t = NestTable();

  static const db = NestRepository._();

  @override
  int? id;

  String label;

  DateTime layingDate;

  DateTime? predictedHatchDate;

  String? temperatureSamplesJson;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Nest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Nest copyWith({
    int? id,
    String? label,
    DateTime? layingDate,
    DateTime? predictedHatchDate = const _is.$UndefinedDateTime(),
    String? temperatureSamplesJson,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Nest',
      if (id != null) 'id': id,
      'label': label,
      'layingDate': layingDate.toJson(),
      if (predictedHatchDate != null)
        'predictedHatchDate': predictedHatchDate?.toJson(),
      if (temperatureSamplesJson != null)
        'temperatureSamplesJson': temperatureSamplesJson,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Nest',
      if (id != null) 'id': id,
      'label': label,
      'layingDate': layingDate.toJson(),
      if (predictedHatchDate != null)
        'predictedHatchDate': predictedHatchDate?.toJson(),
      if (temperatureSamplesJson != null)
        'temperatureSamplesJson': temperatureSamplesJson,
    };
  }

  static NestInclude include() {
    return NestInclude._();
  }

  static NestIncludeList includeList({
    _is.WhereExpressionBuilder<NestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NestTable>? orderBy,
    _is.OrderByListBuilder<NestTable>? orderByList,
    NestInclude? include,
  }) {
    return NestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Nest.t),
      orderByList: orderByList?.call(Nest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NestImpl extends Nest {
  _NestImpl({
    int? id,
    required String label,
    required DateTime layingDate,
    DateTime? predictedHatchDate,
    String? temperatureSamplesJson,
  }) : super._(
          id: id,
          label: label,
          layingDate: layingDate,
          predictedHatchDate: predictedHatchDate,
          temperatureSamplesJson: temperatureSamplesJson,
        );

  /// Returns a shallow copy of this [Nest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Nest copyWith({
    Object? id = _Undefined,
    String? label,
    DateTime? layingDate,
    DateTime? predictedHatchDate = const _is.$UndefinedDateTime(),
    Object? temperatureSamplesJson = _Undefined,
  }) {
    return Nest(
      id: id is int? ? id : this.id,
      label: label ?? this.label,
      layingDate: layingDate ?? this.layingDate,
      predictedHatchDate: predictedHatchDate is _is.UndefinedSentinel
          ? this.predictedHatchDate
          : predictedHatchDate,
      temperatureSamplesJson: temperatureSamplesJson is String?
          ? temperatureSamplesJson
          : this.temperatureSamplesJson,
    );
  }
}

class NestUpdateTable extends _is.UpdateTable<NestTable> {
  NestUpdateTable(super.table);

  _is.ColumnValue<String, String> label(String value) => _is.ColumnValue(
        table.label,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> layingDate(DateTime value) =>
      _is.ColumnValue(
        table.layingDate,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> predictedHatchDate(DateTime? value) =>
      _is.ColumnValue(
        table.predictedHatchDate,
        value,
      );

  _is.ColumnValue<String, String> temperatureSamplesJson(String? value) =>
      _is.ColumnValue(
        table.temperatureSamplesJson,
        value,
      );
}

class NestTable extends _is.Table<int?> {
  NestTable({super.tableRelation}) : super(tableName: 'nest') {
    updateTable = NestUpdateTable(this);
    label = _is.ColumnString(
      'label',
      this,
    );
    layingDate = _is.ColumnDateTime(
      'layingDate',
      this,
    );
    predictedHatchDate = _is.ColumnDateTime(
      'predictedHatchDate',
      this,
    );
    temperatureSamplesJson = _is.ColumnString(
      'temperatureSamplesJson',
      this,
    );
  }

  late final NestUpdateTable updateTable;

  late final _is.ColumnString label;

  late final _is.ColumnDateTime layingDate;

  late final _is.ColumnDateTime predictedHatchDate;

  late final _is.ColumnString temperatureSamplesJson;

  @override
  List<_is.Column> get columns => [
        id,
        label,
        layingDate,
        predictedHatchDate,
        temperatureSamplesJson,
      ];
}

class NestInclude extends _is.IncludeObject {
  NestInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Nest.t;
}

class NestIncludeList extends _is.IncludeList {
  NestIncludeList._({
    _is.WhereExpressionBuilder<NestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Nest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Nest.t;
}

class NestRepository {
  const NestRepository._();

  /// Returns a list of [Nest]s matching the given query parameters.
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
  Future<List<Nest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NestTable>? orderBy,
    _is.OrderByListBuilder<NestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Nest>(
      where: where?.call(Nest.t),
      orderBy: orderBy?.call(Nest.t),
      orderByList: orderByList?.call(Nest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Nest]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Nest.t`.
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
  _ida.Stream<List<Nest>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NestTable>? orderBy,
    _is.OrderByListBuilder<NestTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Nest>(
      where: where?.call(Nest.t),
      orderBy: orderBy?.call(Nest.t),
      orderByList: orderByList?.call(Nest.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Nest] matching the given query parameters.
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
  Future<Nest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NestTable>? where,
    int? offset,
    _is.OrderByBuilder<NestTable>? orderBy,
    _is.OrderByListBuilder<NestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Nest>(
      where: where?.call(Nest.t),
      orderBy: orderBy?.call(Nest.t),
      orderByList: orderByList?.call(Nest.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Nest] by its [id] or null if no such row exists.
  Future<Nest?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Nest>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Nest]s in the list and returns the inserted rows.
  ///
  /// The returned [Nest]s will have their `id` fields set.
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
  Future<List<Nest>> insert(
    _is.DatabaseSession session,
    List<Nest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Nest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Nest] and returns the inserted row.
  ///
  /// The returned [Nest] will have its `id` field set.
  Future<Nest> insertRow(
    _is.DatabaseSession session,
    Nest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Nest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Nest]s in the list and returns the resulting rows.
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
  /// The returned [Nest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Nest>> upsert(
    _is.DatabaseSession session,
    List<Nest> rows, {
    required _is.ColumnSelections<NestTable> conflictColumns,
    _is.ColumnSelections<NestTable>? updateColumns,
    _is.WhereExpressionBuilder<NestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Nest>(
      rows,
      conflictColumns: conflictColumns(Nest.t),
      updateColumns: updateColumns?.call(Nest.t),
      updateWhere: updateWhere?.call(Nest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Nest] and returns the resulting row.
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
  /// The returned [Nest] will have its `id` field set.
  Future<Nest?> upsertRow(
    _is.DatabaseSession session,
    Nest row, {
    required _is.ColumnSelections<NestTable> conflictColumns,
    _is.ColumnSelections<NestTable>? updateColumns,
    _is.WhereExpressionBuilder<NestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Nest>(
      row,
      conflictColumns: conflictColumns(Nest.t),
      updateColumns: updateColumns?.call(Nest.t),
      updateWhere: updateWhere?.call(Nest.t),
      transaction: transaction,
    );
  }

  /// Updates all [Nest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Nest>> update(
    _is.DatabaseSession session,
    List<Nest> rows, {
    _is.ColumnSelections<NestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Nest>(
      rows,
      columns: columns?.call(Nest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Nest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Nest> updateRow(
    _is.DatabaseSession session,
    Nest row, {
    _is.ColumnSelections<NestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Nest>(
      row,
      columns: columns?.call(Nest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Nest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Nest?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<NestUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Nest>(
      id,
      columnValues: columnValues(Nest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Nest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Nest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<NestUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<NestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<NestTable>? orderBy,
    _is.OrderByListBuilder<NestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Nest>(
      columnValues: columnValues(Nest.t.updateTable),
      where: where(Nest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Nest.t),
      orderByList: orderByList?.call(Nest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Nest]s in the list and returns the deleted rows.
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
  Future<List<Nest>> delete(
    _is.DatabaseSession session,
    List<Nest> rows, {
    _is.OrderByBuilder<NestTable>? orderBy,
    _is.OrderByListBuilder<NestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Nest>(
      rows,
      orderBy: orderBy?.call(Nest.t),
      orderByList: orderByList?.call(Nest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Nest].
  Future<Nest> deleteRow(
    _is.DatabaseSession session,
    Nest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Nest>(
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
  Future<List<Nest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NestTable> where,
    _is.OrderByBuilder<NestTable>? orderBy,
    _is.OrderByListBuilder<NestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Nest>(
      where: where(Nest.t),
      orderBy: orderBy?.call(Nest.t),
      orderByList: orderByList?.call(Nest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<NestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Nest>(
      where: where?.call(Nest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Nest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<NestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Nest>(
      where: where(Nest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
