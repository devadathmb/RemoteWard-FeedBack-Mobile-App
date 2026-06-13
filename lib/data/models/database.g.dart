// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $FeedbackEntriesTable extends FeedbackEntries
    with TableInfo<$FeedbackEntriesTable, FeedbackEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeedbackEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _deviceOwnerMeta = const VerificationMeta(
    'deviceOwner',
  );
  @override
  late final GeneratedColumn<String> deviceOwner = GeneratedColumn<String>(
    'device_owner',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _submitterNameMeta = const VerificationMeta(
    'submitterName',
  );
  @override
  late final GeneratedColumn<String> submitterName = GeneratedColumn<String>(
    'submitter_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _submitterEmailMeta = const VerificationMeta(
    'submitterEmail',
  );
  @override
  late final GeneratedColumn<String> submitterEmail = GeneratedColumn<String>(
    'submitter_email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _submitterContactMeta = const VerificationMeta(
    'submitterContact',
  );
  @override
  late final GeneratedColumn<String> submitterContact = GeneratedColumn<String>(
    'submitter_contact',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bugDescriptionMeta = const VerificationMeta(
    'bugDescription',
  );
  @override
  late final GeneratedColumn<String> bugDescription = GeneratedColumn<String>(
    'bug_description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mediaLinksMeta = const VerificationMeta(
    'mediaLinks',
  );
  @override
  late final GeneratedColumn<String> mediaLinks = GeneratedColumn<String>(
    'media_links',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userDeviceMeta = const VerificationMeta(
    'userDevice',
  );
  @override
  late final GeneratedColumn<String> userDevice = GeneratedColumn<String>(
    'user_device',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    deviceOwner,
    submitterName,
    submitterEmail,
    submitterContact,
    bugDescription,
    mediaLinks,
    userDevice,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feedback_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeedbackEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('device_owner')) {
      context.handle(
        _deviceOwnerMeta,
        deviceOwner.isAcceptableOrUnknown(
          data['device_owner']!,
          _deviceOwnerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_deviceOwnerMeta);
    }
    if (data.containsKey('submitter_name')) {
      context.handle(
        _submitterNameMeta,
        submitterName.isAcceptableOrUnknown(
          data['submitter_name']!,
          _submitterNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_submitterNameMeta);
    }
    if (data.containsKey('submitter_email')) {
      context.handle(
        _submitterEmailMeta,
        submitterEmail.isAcceptableOrUnknown(
          data['submitter_email']!,
          _submitterEmailMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_submitterEmailMeta);
    }
    if (data.containsKey('submitter_contact')) {
      context.handle(
        _submitterContactMeta,
        submitterContact.isAcceptableOrUnknown(
          data['submitter_contact']!,
          _submitterContactMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_submitterContactMeta);
    }
    if (data.containsKey('bug_description')) {
      context.handle(
        _bugDescriptionMeta,
        bugDescription.isAcceptableOrUnknown(
          data['bug_description']!,
          _bugDescriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bugDescriptionMeta);
    }
    if (data.containsKey('media_links')) {
      context.handle(
        _mediaLinksMeta,
        mediaLinks.isAcceptableOrUnknown(data['media_links']!, _mediaLinksMeta),
      );
    }
    if (data.containsKey('user_device')) {
      context.handle(
        _userDeviceMeta,
        userDevice.isAcceptableOrUnknown(data['user_device']!, _userDeviceMeta),
      );
    } else if (isInserting) {
      context.missing(_userDeviceMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FeedbackEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeedbackEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      deviceOwner: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_owner'],
      )!,
      submitterName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}submitter_name'],
      )!,
      submitterEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}submitter_email'],
      )!,
      submitterContact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}submitter_contact'],
      )!,
      bugDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bug_description'],
      )!,
      mediaLinks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_links'],
      ),
      userDevice: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_device'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FeedbackEntriesTable createAlias(String alias) {
    return $FeedbackEntriesTable(attachedDatabase, alias);
  }
}

class FeedbackEntry extends DataClass implements Insertable<FeedbackEntry> {
  final int id;
  final String deviceOwner;
  final String submitterName;
  final String submitterEmail;
  final String submitterContact;
  final String bugDescription;
  final String? mediaLinks;
  final String userDevice;
  final DateTime createdAt;
  const FeedbackEntry({
    required this.id,
    required this.deviceOwner,
    required this.submitterName,
    required this.submitterEmail,
    required this.submitterContact,
    required this.bugDescription,
    this.mediaLinks,
    required this.userDevice,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['device_owner'] = Variable<String>(deviceOwner);
    map['submitter_name'] = Variable<String>(submitterName);
    map['submitter_email'] = Variable<String>(submitterEmail);
    map['submitter_contact'] = Variable<String>(submitterContact);
    map['bug_description'] = Variable<String>(bugDescription);
    if (!nullToAbsent || mediaLinks != null) {
      map['media_links'] = Variable<String>(mediaLinks);
    }
    map['user_device'] = Variable<String>(userDevice);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FeedbackEntriesCompanion toCompanion(bool nullToAbsent) {
    return FeedbackEntriesCompanion(
      id: Value(id),
      deviceOwner: Value(deviceOwner),
      submitterName: Value(submitterName),
      submitterEmail: Value(submitterEmail),
      submitterContact: Value(submitterContact),
      bugDescription: Value(bugDescription),
      mediaLinks: mediaLinks == null && nullToAbsent
          ? const Value.absent()
          : Value(mediaLinks),
      userDevice: Value(userDevice),
      createdAt: Value(createdAt),
    );
  }

  factory FeedbackEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeedbackEntry(
      id: serializer.fromJson<int>(json['id']),
      deviceOwner: serializer.fromJson<String>(json['deviceOwner']),
      submitterName: serializer.fromJson<String>(json['submitterName']),
      submitterEmail: serializer.fromJson<String>(json['submitterEmail']),
      submitterContact: serializer.fromJson<String>(json['submitterContact']),
      bugDescription: serializer.fromJson<String>(json['bugDescription']),
      mediaLinks: serializer.fromJson<String?>(json['mediaLinks']),
      userDevice: serializer.fromJson<String>(json['userDevice']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'deviceOwner': serializer.toJson<String>(deviceOwner),
      'submitterName': serializer.toJson<String>(submitterName),
      'submitterEmail': serializer.toJson<String>(submitterEmail),
      'submitterContact': serializer.toJson<String>(submitterContact),
      'bugDescription': serializer.toJson<String>(bugDescription),
      'mediaLinks': serializer.toJson<String?>(mediaLinks),
      'userDevice': serializer.toJson<String>(userDevice),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FeedbackEntry copyWith({
    int? id,
    String? deviceOwner,
    String? submitterName,
    String? submitterEmail,
    String? submitterContact,
    String? bugDescription,
    Value<String?> mediaLinks = const Value.absent(),
    String? userDevice,
    DateTime? createdAt,
  }) => FeedbackEntry(
    id: id ?? this.id,
    deviceOwner: deviceOwner ?? this.deviceOwner,
    submitterName: submitterName ?? this.submitterName,
    submitterEmail: submitterEmail ?? this.submitterEmail,
    submitterContact: submitterContact ?? this.submitterContact,
    bugDescription: bugDescription ?? this.bugDescription,
    mediaLinks: mediaLinks.present ? mediaLinks.value : this.mediaLinks,
    userDevice: userDevice ?? this.userDevice,
    createdAt: createdAt ?? this.createdAt,
  );
  FeedbackEntry copyWithCompanion(FeedbackEntriesCompanion data) {
    return FeedbackEntry(
      id: data.id.present ? data.id.value : this.id,
      deviceOwner: data.deviceOwner.present
          ? data.deviceOwner.value
          : this.deviceOwner,
      submitterName: data.submitterName.present
          ? data.submitterName.value
          : this.submitterName,
      submitterEmail: data.submitterEmail.present
          ? data.submitterEmail.value
          : this.submitterEmail,
      submitterContact: data.submitterContact.present
          ? data.submitterContact.value
          : this.submitterContact,
      bugDescription: data.bugDescription.present
          ? data.bugDescription.value
          : this.bugDescription,
      mediaLinks: data.mediaLinks.present
          ? data.mediaLinks.value
          : this.mediaLinks,
      userDevice: data.userDevice.present
          ? data.userDevice.value
          : this.userDevice,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeedbackEntry(')
          ..write('id: $id, ')
          ..write('deviceOwner: $deviceOwner, ')
          ..write('submitterName: $submitterName, ')
          ..write('submitterEmail: $submitterEmail, ')
          ..write('submitterContact: $submitterContact, ')
          ..write('bugDescription: $bugDescription, ')
          ..write('mediaLinks: $mediaLinks, ')
          ..write('userDevice: $userDevice, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    deviceOwner,
    submitterName,
    submitterEmail,
    submitterContact,
    bugDescription,
    mediaLinks,
    userDevice,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeedbackEntry &&
          other.id == this.id &&
          other.deviceOwner == this.deviceOwner &&
          other.submitterName == this.submitterName &&
          other.submitterEmail == this.submitterEmail &&
          other.submitterContact == this.submitterContact &&
          other.bugDescription == this.bugDescription &&
          other.mediaLinks == this.mediaLinks &&
          other.userDevice == this.userDevice &&
          other.createdAt == this.createdAt);
}

class FeedbackEntriesCompanion extends UpdateCompanion<FeedbackEntry> {
  final Value<int> id;
  final Value<String> deviceOwner;
  final Value<String> submitterName;
  final Value<String> submitterEmail;
  final Value<String> submitterContact;
  final Value<String> bugDescription;
  final Value<String?> mediaLinks;
  final Value<String> userDevice;
  final Value<DateTime> createdAt;
  const FeedbackEntriesCompanion({
    this.id = const Value.absent(),
    this.deviceOwner = const Value.absent(),
    this.submitterName = const Value.absent(),
    this.submitterEmail = const Value.absent(),
    this.submitterContact = const Value.absent(),
    this.bugDescription = const Value.absent(),
    this.mediaLinks = const Value.absent(),
    this.userDevice = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FeedbackEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String deviceOwner,
    required String submitterName,
    required String submitterEmail,
    required String submitterContact,
    required String bugDescription,
    this.mediaLinks = const Value.absent(),
    required String userDevice,
    this.createdAt = const Value.absent(),
  }) : deviceOwner = Value(deviceOwner),
       submitterName = Value(submitterName),
       submitterEmail = Value(submitterEmail),
       submitterContact = Value(submitterContact),
       bugDescription = Value(bugDescription),
       userDevice = Value(userDevice);
  static Insertable<FeedbackEntry> custom({
    Expression<int>? id,
    Expression<String>? deviceOwner,
    Expression<String>? submitterName,
    Expression<String>? submitterEmail,
    Expression<String>? submitterContact,
    Expression<String>? bugDescription,
    Expression<String>? mediaLinks,
    Expression<String>? userDevice,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deviceOwner != null) 'device_owner': deviceOwner,
      if (submitterName != null) 'submitter_name': submitterName,
      if (submitterEmail != null) 'submitter_email': submitterEmail,
      if (submitterContact != null) 'submitter_contact': submitterContact,
      if (bugDescription != null) 'bug_description': bugDescription,
      if (mediaLinks != null) 'media_links': mediaLinks,
      if (userDevice != null) 'user_device': userDevice,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FeedbackEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? deviceOwner,
    Value<String>? submitterName,
    Value<String>? submitterEmail,
    Value<String>? submitterContact,
    Value<String>? bugDescription,
    Value<String?>? mediaLinks,
    Value<String>? userDevice,
    Value<DateTime>? createdAt,
  }) {
    return FeedbackEntriesCompanion(
      id: id ?? this.id,
      deviceOwner: deviceOwner ?? this.deviceOwner,
      submitterName: submitterName ?? this.submitterName,
      submitterEmail: submitterEmail ?? this.submitterEmail,
      submitterContact: submitterContact ?? this.submitterContact,
      bugDescription: bugDescription ?? this.bugDescription,
      mediaLinks: mediaLinks ?? this.mediaLinks,
      userDevice: userDevice ?? this.userDevice,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (deviceOwner.present) {
      map['device_owner'] = Variable<String>(deviceOwner.value);
    }
    if (submitterName.present) {
      map['submitter_name'] = Variable<String>(submitterName.value);
    }
    if (submitterEmail.present) {
      map['submitter_email'] = Variable<String>(submitterEmail.value);
    }
    if (submitterContact.present) {
      map['submitter_contact'] = Variable<String>(submitterContact.value);
    }
    if (bugDescription.present) {
      map['bug_description'] = Variable<String>(bugDescription.value);
    }
    if (mediaLinks.present) {
      map['media_links'] = Variable<String>(mediaLinks.value);
    }
    if (userDevice.present) {
      map['user_device'] = Variable<String>(userDevice.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeedbackEntriesCompanion(')
          ..write('id: $id, ')
          ..write('deviceOwner: $deviceOwner, ')
          ..write('submitterName: $submitterName, ')
          ..write('submitterEmail: $submitterEmail, ')
          ..write('submitterContact: $submitterContact, ')
          ..write('bugDescription: $bugDescription, ')
          ..write('mediaLinks: $mediaLinks, ')
          ..write('userDevice: $userDevice, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FeedbackEntriesTable feedbackEntries = $FeedbackEntriesTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [feedbackEntries];
}

typedef $$FeedbackEntriesTableCreateCompanionBuilder =
    FeedbackEntriesCompanion Function({
      Value<int> id,
      required String deviceOwner,
      required String submitterName,
      required String submitterEmail,
      required String submitterContact,
      required String bugDescription,
      Value<String?> mediaLinks,
      required String userDevice,
      Value<DateTime> createdAt,
    });
typedef $$FeedbackEntriesTableUpdateCompanionBuilder =
    FeedbackEntriesCompanion Function({
      Value<int> id,
      Value<String> deviceOwner,
      Value<String> submitterName,
      Value<String> submitterEmail,
      Value<String> submitterContact,
      Value<String> bugDescription,
      Value<String?> mediaLinks,
      Value<String> userDevice,
      Value<DateTime> createdAt,
    });

class $$FeedbackEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $FeedbackEntriesTable> {
  $$FeedbackEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceOwner => $composableBuilder(
    column: $table.deviceOwner,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get submitterName => $composableBuilder(
    column: $table.submitterName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get submitterEmail => $composableBuilder(
    column: $table.submitterEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get submitterContact => $composableBuilder(
    column: $table.submitterContact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bugDescription => $composableBuilder(
    column: $table.bugDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mediaLinks => $composableBuilder(
    column: $table.mediaLinks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userDevice => $composableBuilder(
    column: $table.userDevice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FeedbackEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $FeedbackEntriesTable> {
  $$FeedbackEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceOwner => $composableBuilder(
    column: $table.deviceOwner,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get submitterName => $composableBuilder(
    column: $table.submitterName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get submitterEmail => $composableBuilder(
    column: $table.submitterEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get submitterContact => $composableBuilder(
    column: $table.submitterContact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bugDescription => $composableBuilder(
    column: $table.bugDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mediaLinks => $composableBuilder(
    column: $table.mediaLinks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userDevice => $composableBuilder(
    column: $table.userDevice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FeedbackEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeedbackEntriesTable> {
  $$FeedbackEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get deviceOwner => $composableBuilder(
    column: $table.deviceOwner,
    builder: (column) => column,
  );

  GeneratedColumn<String> get submitterName => $composableBuilder(
    column: $table.submitterName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get submitterEmail => $composableBuilder(
    column: $table.submitterEmail,
    builder: (column) => column,
  );

  GeneratedColumn<String> get submitterContact => $composableBuilder(
    column: $table.submitterContact,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bugDescription => $composableBuilder(
    column: $table.bugDescription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mediaLinks => $composableBuilder(
    column: $table.mediaLinks,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userDevice => $composableBuilder(
    column: $table.userDevice,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$FeedbackEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeedbackEntriesTable,
          FeedbackEntry,
          $$FeedbackEntriesTableFilterComposer,
          $$FeedbackEntriesTableOrderingComposer,
          $$FeedbackEntriesTableAnnotationComposer,
          $$FeedbackEntriesTableCreateCompanionBuilder,
          $$FeedbackEntriesTableUpdateCompanionBuilder,
          (
            FeedbackEntry,
            BaseReferences<_$AppDatabase, $FeedbackEntriesTable, FeedbackEntry>,
          ),
          FeedbackEntry,
          PrefetchHooks Function()
        > {
  $$FeedbackEntriesTableTableManager(
    _$AppDatabase db,
    $FeedbackEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeedbackEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeedbackEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeedbackEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> deviceOwner = const Value.absent(),
                Value<String> submitterName = const Value.absent(),
                Value<String> submitterEmail = const Value.absent(),
                Value<String> submitterContact = const Value.absent(),
                Value<String> bugDescription = const Value.absent(),
                Value<String?> mediaLinks = const Value.absent(),
                Value<String> userDevice = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FeedbackEntriesCompanion(
                id: id,
                deviceOwner: deviceOwner,
                submitterName: submitterName,
                submitterEmail: submitterEmail,
                submitterContact: submitterContact,
                bugDescription: bugDescription,
                mediaLinks: mediaLinks,
                userDevice: userDevice,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String deviceOwner,
                required String submitterName,
                required String submitterEmail,
                required String submitterContact,
                required String bugDescription,
                Value<String?> mediaLinks = const Value.absent(),
                required String userDevice,
                Value<DateTime> createdAt = const Value.absent(),
              }) => FeedbackEntriesCompanion.insert(
                id: id,
                deviceOwner: deviceOwner,
                submitterName: submitterName,
                submitterEmail: submitterEmail,
                submitterContact: submitterContact,
                bugDescription: bugDescription,
                mediaLinks: mediaLinks,
                userDevice: userDevice,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FeedbackEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeedbackEntriesTable,
      FeedbackEntry,
      $$FeedbackEntriesTableFilterComposer,
      $$FeedbackEntriesTableOrderingComposer,
      $$FeedbackEntriesTableAnnotationComposer,
      $$FeedbackEntriesTableCreateCompanionBuilder,
      $$FeedbackEntriesTableUpdateCompanionBuilder,
      (
        FeedbackEntry,
        BaseReferences<_$AppDatabase, $FeedbackEntriesTable, FeedbackEntry>,
      ),
      FeedbackEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FeedbackEntriesTableTableManager get feedbackEntries =>
      $$FeedbackEntriesTableTableManager(_db, _db.feedbackEntries);
}
