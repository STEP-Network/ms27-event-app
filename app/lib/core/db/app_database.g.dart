// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SessionsTable extends Sessions
    with TableInfo<$SessionsTable, SessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _whoMeta = const VerificationMeta('who');
  @override
  late final GeneratedColumn<String> who = GeneratedColumn<String>(
    'who',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startsAtMeta = const VerificationMeta(
    'startsAt',
  );
  @override
  late final GeneratedColumn<DateTime> startsAt = GeneratedColumn<DateTime>(
    'starts_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endsAtMeta = const VerificationMeta('endsAt');
  @override
  late final GeneratedColumn<DateTime> endsAt = GeneratedColumn<DateTime>(
    'ends_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locMeta = const VerificationMeta('loc');
  @override
  late final GeneratedColumn<String> loc = GeneratedColumn<String>(
    'loc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _interestsJsonMeta = const VerificationMeta(
    'interestsJson',
  );
  @override
  late final GeneratedColumn<String> interestsJson = GeneratedColumn<String>(
    'interests_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _speakerIdsJsonMeta = const VerificationMeta(
    'speakerIdsJson',
  );
  @override
  late final GeneratedColumn<String> speakerIdsJson = GeneratedColumn<String>(
    'speaker_ids_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _trackMeta = const VerificationMeta('track');
  @override
  late final GeneratedColumn<String> track = GeneratedColumn<String>(
    'track',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roomMeta = const VerificationMeta('room');
  @override
  late final GeneratedColumn<String> room = GeneratedColumn<String>(
    'room',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stageNameMeta = const VerificationMeta(
    'stageName',
  );
  @override
  late final GeneratedColumn<String> stageName = GeneratedColumn<String>(
    'stage_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _capacityMeta = const VerificationMeta(
    'capacity',
  );
  @override
  late final GeneratedColumn<int> capacity = GeneratedColumn<int>(
    'capacity',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _baseBookedMeta = const VerificationMeta(
    'baseBooked',
  );
  @override
  late final GeneratedColumn<int> baseBooked = GeneratedColumn<int>(
    'base_booked',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pollJsonMeta = const VerificationMeta(
    'pollJson',
  );
  @override
  late final GeneratedColumn<String> pollJson = GeneratedColumn<String>(
    'poll_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _qaEnabledMeta = const VerificationMeta(
    'qaEnabled',
  );
  @override
  late final GeneratedColumn<bool> qaEnabled = GeneratedColumn<bool>(
    'qa_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("qa_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _slidesUrlMeta = const VerificationMeta(
    'slidesUrl',
  );
  @override
  late final GeneratedColumn<String> slidesUrl = GeneratedColumn<String>(
    'slides_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordingUrlMeta = const VerificationMeta(
    'recordingUrl',
  );
  @override
  late final GeneratedColumn<String> recordingUrl = GeneratedColumn<String>(
    'recording_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _materialsReleasedAtMeta =
      const VerificationMeta('materialsReleasedAt');
  @override
  late final GeneratedColumn<DateTime> materialsReleasedAt =
      GeneratedColumn<DateTime>(
        'materials_released_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    title,
    who,
    startsAt,
    endsAt,
    loc,
    interestsJson,
    speakerIdsJson,
    description,
    track,
    room,
    stageName,
    capacity,
    baseBooked,
    pollJson,
    qaEnabled,
    slidesUrl,
    recordingUrl,
    materialsReleasedAt,
    version,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('who')) {
      context.handle(
        _whoMeta,
        who.isAcceptableOrUnknown(data['who']!, _whoMeta),
      );
    } else if (isInserting) {
      context.missing(_whoMeta);
    }
    if (data.containsKey('starts_at')) {
      context.handle(
        _startsAtMeta,
        startsAt.isAcceptableOrUnknown(data['starts_at']!, _startsAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startsAtMeta);
    }
    if (data.containsKey('ends_at')) {
      context.handle(
        _endsAtMeta,
        endsAt.isAcceptableOrUnknown(data['ends_at']!, _endsAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endsAtMeta);
    }
    if (data.containsKey('loc')) {
      context.handle(
        _locMeta,
        loc.isAcceptableOrUnknown(data['loc']!, _locMeta),
      );
    } else if (isInserting) {
      context.missing(_locMeta);
    }
    if (data.containsKey('interests_json')) {
      context.handle(
        _interestsJsonMeta,
        interestsJson.isAcceptableOrUnknown(
          data['interests_json']!,
          _interestsJsonMeta,
        ),
      );
    }
    if (data.containsKey('speaker_ids_json')) {
      context.handle(
        _speakerIdsJsonMeta,
        speakerIdsJson.isAcceptableOrUnknown(
          data['speaker_ids_json']!,
          _speakerIdsJsonMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('track')) {
      context.handle(
        _trackMeta,
        track.isAcceptableOrUnknown(data['track']!, _trackMeta),
      );
    }
    if (data.containsKey('room')) {
      context.handle(
        _roomMeta,
        room.isAcceptableOrUnknown(data['room']!, _roomMeta),
      );
    }
    if (data.containsKey('stage_name')) {
      context.handle(
        _stageNameMeta,
        stageName.isAcceptableOrUnknown(data['stage_name']!, _stageNameMeta),
      );
    }
    if (data.containsKey('capacity')) {
      context.handle(
        _capacityMeta,
        capacity.isAcceptableOrUnknown(data['capacity']!, _capacityMeta),
      );
    }
    if (data.containsKey('base_booked')) {
      context.handle(
        _baseBookedMeta,
        baseBooked.isAcceptableOrUnknown(data['base_booked']!, _baseBookedMeta),
      );
    }
    if (data.containsKey('poll_json')) {
      context.handle(
        _pollJsonMeta,
        pollJson.isAcceptableOrUnknown(data['poll_json']!, _pollJsonMeta),
      );
    }
    if (data.containsKey('qa_enabled')) {
      context.handle(
        _qaEnabledMeta,
        qaEnabled.isAcceptableOrUnknown(data['qa_enabled']!, _qaEnabledMeta),
      );
    }
    if (data.containsKey('slides_url')) {
      context.handle(
        _slidesUrlMeta,
        slidesUrl.isAcceptableOrUnknown(data['slides_url']!, _slidesUrlMeta),
      );
    }
    if (data.containsKey('recording_url')) {
      context.handle(
        _recordingUrlMeta,
        recordingUrl.isAcceptableOrUnknown(
          data['recording_url']!,
          _recordingUrlMeta,
        ),
      );
    }
    if (data.containsKey('materials_released_at')) {
      context.handle(
        _materialsReleasedAtMeta,
        materialsReleasedAt.isAcceptableOrUnknown(
          data['materials_released_at']!,
          _materialsReleasedAtMeta,
        ),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      who: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}who'],
      )!,
      startsAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}starts_at'],
      )!,
      endsAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ends_at'],
      )!,
      loc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}loc'],
      )!,
      interestsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}interests_json'],
      )!,
      speakerIdsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}speaker_ids_json'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      track: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track'],
      ),
      room: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room'],
      ),
      stageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stage_name'],
      )!,
      capacity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}capacity'],
      ),
      baseBooked: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_booked'],
      ),
      pollJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}poll_json'],
      ),
      qaEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}qa_enabled'],
      )!,
      slidesUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slides_url'],
      ),
      recordingUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recording_url'],
      ),
      materialsReleasedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}materials_released_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }
}

class SessionRow extends DataClass implements Insertable<SessionRow> {
  final String id;
  final String kind;
  final String title;
  final String who;
  final DateTime startsAt;
  final DateTime endsAt;
  final String loc;
  final String interestsJson;

  /// Programme speaker ids (2026-12-22): the reverse index behind the
  /// speaker view on the person screen — "which sessions is she on?".
  final String speakerIdsJson;
  final String description;
  final String? track;
  final String? room;

  /// The published stage's own name, so the UI never has to fall back to the
  /// compiled-in "Main Stage, Hall A". Empty when the programme has no stage
  /// record for the session (the bundled fixtures).
  final String stageName;
  final int? capacity;
  final int? baseBooked;
  final String? pollJson;
  final bool qaEnabled;
  final String? slidesUrl;
  final String? recordingUrl;
  final DateTime? materialsReleasedAt;
  final int version;
  final DateTime? updatedAt;
  const SessionRow({
    required this.id,
    required this.kind,
    required this.title,
    required this.who,
    required this.startsAt,
    required this.endsAt,
    required this.loc,
    required this.interestsJson,
    required this.speakerIdsJson,
    required this.description,
    this.track,
    this.room,
    required this.stageName,
    this.capacity,
    this.baseBooked,
    this.pollJson,
    required this.qaEnabled,
    this.slidesUrl,
    this.recordingUrl,
    this.materialsReleasedAt,
    required this.version,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    map['title'] = Variable<String>(title);
    map['who'] = Variable<String>(who);
    map['starts_at'] = Variable<DateTime>(startsAt);
    map['ends_at'] = Variable<DateTime>(endsAt);
    map['loc'] = Variable<String>(loc);
    map['interests_json'] = Variable<String>(interestsJson);
    map['speaker_ids_json'] = Variable<String>(speakerIdsJson);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || track != null) {
      map['track'] = Variable<String>(track);
    }
    if (!nullToAbsent || room != null) {
      map['room'] = Variable<String>(room);
    }
    map['stage_name'] = Variable<String>(stageName);
    if (!nullToAbsent || capacity != null) {
      map['capacity'] = Variable<int>(capacity);
    }
    if (!nullToAbsent || baseBooked != null) {
      map['base_booked'] = Variable<int>(baseBooked);
    }
    if (!nullToAbsent || pollJson != null) {
      map['poll_json'] = Variable<String>(pollJson);
    }
    map['qa_enabled'] = Variable<bool>(qaEnabled);
    if (!nullToAbsent || slidesUrl != null) {
      map['slides_url'] = Variable<String>(slidesUrl);
    }
    if (!nullToAbsent || recordingUrl != null) {
      map['recording_url'] = Variable<String>(recordingUrl);
    }
    if (!nullToAbsent || materialsReleasedAt != null) {
      map['materials_released_at'] = Variable<DateTime>(materialsReleasedAt);
    }
    map['version'] = Variable<int>(version);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      id: Value(id),
      kind: Value(kind),
      title: Value(title),
      who: Value(who),
      startsAt: Value(startsAt),
      endsAt: Value(endsAt),
      loc: Value(loc),
      interestsJson: Value(interestsJson),
      speakerIdsJson: Value(speakerIdsJson),
      description: Value(description),
      track: track == null && nullToAbsent
          ? const Value.absent()
          : Value(track),
      room: room == null && nullToAbsent ? const Value.absent() : Value(room),
      stageName: Value(stageName),
      capacity: capacity == null && nullToAbsent
          ? const Value.absent()
          : Value(capacity),
      baseBooked: baseBooked == null && nullToAbsent
          ? const Value.absent()
          : Value(baseBooked),
      pollJson: pollJson == null && nullToAbsent
          ? const Value.absent()
          : Value(pollJson),
      qaEnabled: Value(qaEnabled),
      slidesUrl: slidesUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(slidesUrl),
      recordingUrl: recordingUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(recordingUrl),
      materialsReleasedAt: materialsReleasedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(materialsReleasedAt),
      version: Value(version),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory SessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionRow(
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      title: serializer.fromJson<String>(json['title']),
      who: serializer.fromJson<String>(json['who']),
      startsAt: serializer.fromJson<DateTime>(json['startsAt']),
      endsAt: serializer.fromJson<DateTime>(json['endsAt']),
      loc: serializer.fromJson<String>(json['loc']),
      interestsJson: serializer.fromJson<String>(json['interestsJson']),
      speakerIdsJson: serializer.fromJson<String>(json['speakerIdsJson']),
      description: serializer.fromJson<String>(json['description']),
      track: serializer.fromJson<String?>(json['track']),
      room: serializer.fromJson<String?>(json['room']),
      stageName: serializer.fromJson<String>(json['stageName']),
      capacity: serializer.fromJson<int?>(json['capacity']),
      baseBooked: serializer.fromJson<int?>(json['baseBooked']),
      pollJson: serializer.fromJson<String?>(json['pollJson']),
      qaEnabled: serializer.fromJson<bool>(json['qaEnabled']),
      slidesUrl: serializer.fromJson<String?>(json['slidesUrl']),
      recordingUrl: serializer.fromJson<String?>(json['recordingUrl']),
      materialsReleasedAt: serializer.fromJson<DateTime?>(
        json['materialsReleasedAt'],
      ),
      version: serializer.fromJson<int>(json['version']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'title': serializer.toJson<String>(title),
      'who': serializer.toJson<String>(who),
      'startsAt': serializer.toJson<DateTime>(startsAt),
      'endsAt': serializer.toJson<DateTime>(endsAt),
      'loc': serializer.toJson<String>(loc),
      'interestsJson': serializer.toJson<String>(interestsJson),
      'speakerIdsJson': serializer.toJson<String>(speakerIdsJson),
      'description': serializer.toJson<String>(description),
      'track': serializer.toJson<String?>(track),
      'room': serializer.toJson<String?>(room),
      'stageName': serializer.toJson<String>(stageName),
      'capacity': serializer.toJson<int?>(capacity),
      'baseBooked': serializer.toJson<int?>(baseBooked),
      'pollJson': serializer.toJson<String?>(pollJson),
      'qaEnabled': serializer.toJson<bool>(qaEnabled),
      'slidesUrl': serializer.toJson<String?>(slidesUrl),
      'recordingUrl': serializer.toJson<String?>(recordingUrl),
      'materialsReleasedAt': serializer.toJson<DateTime?>(materialsReleasedAt),
      'version': serializer.toJson<int>(version),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  SessionRow copyWith({
    String? id,
    String? kind,
    String? title,
    String? who,
    DateTime? startsAt,
    DateTime? endsAt,
    String? loc,
    String? interestsJson,
    String? speakerIdsJson,
    String? description,
    Value<String?> track = const Value.absent(),
    Value<String?> room = const Value.absent(),
    String? stageName,
    Value<int?> capacity = const Value.absent(),
    Value<int?> baseBooked = const Value.absent(),
    Value<String?> pollJson = const Value.absent(),
    bool? qaEnabled,
    Value<String?> slidesUrl = const Value.absent(),
    Value<String?> recordingUrl = const Value.absent(),
    Value<DateTime?> materialsReleasedAt = const Value.absent(),
    int? version,
    Value<DateTime?> updatedAt = const Value.absent(),
  }) => SessionRow(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    title: title ?? this.title,
    who: who ?? this.who,
    startsAt: startsAt ?? this.startsAt,
    endsAt: endsAt ?? this.endsAt,
    loc: loc ?? this.loc,
    interestsJson: interestsJson ?? this.interestsJson,
    speakerIdsJson: speakerIdsJson ?? this.speakerIdsJson,
    description: description ?? this.description,
    track: track.present ? track.value : this.track,
    room: room.present ? room.value : this.room,
    stageName: stageName ?? this.stageName,
    capacity: capacity.present ? capacity.value : this.capacity,
    baseBooked: baseBooked.present ? baseBooked.value : this.baseBooked,
    pollJson: pollJson.present ? pollJson.value : this.pollJson,
    qaEnabled: qaEnabled ?? this.qaEnabled,
    slidesUrl: slidesUrl.present ? slidesUrl.value : this.slidesUrl,
    recordingUrl: recordingUrl.present ? recordingUrl.value : this.recordingUrl,
    materialsReleasedAt: materialsReleasedAt.present
        ? materialsReleasedAt.value
        : this.materialsReleasedAt,
    version: version ?? this.version,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  SessionRow copyWithCompanion(SessionsCompanion data) {
    return SessionRow(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      title: data.title.present ? data.title.value : this.title,
      who: data.who.present ? data.who.value : this.who,
      startsAt: data.startsAt.present ? data.startsAt.value : this.startsAt,
      endsAt: data.endsAt.present ? data.endsAt.value : this.endsAt,
      loc: data.loc.present ? data.loc.value : this.loc,
      interestsJson: data.interestsJson.present
          ? data.interestsJson.value
          : this.interestsJson,
      speakerIdsJson: data.speakerIdsJson.present
          ? data.speakerIdsJson.value
          : this.speakerIdsJson,
      description: data.description.present
          ? data.description.value
          : this.description,
      track: data.track.present ? data.track.value : this.track,
      room: data.room.present ? data.room.value : this.room,
      stageName: data.stageName.present ? data.stageName.value : this.stageName,
      capacity: data.capacity.present ? data.capacity.value : this.capacity,
      baseBooked: data.baseBooked.present
          ? data.baseBooked.value
          : this.baseBooked,
      pollJson: data.pollJson.present ? data.pollJson.value : this.pollJson,
      qaEnabled: data.qaEnabled.present ? data.qaEnabled.value : this.qaEnabled,
      slidesUrl: data.slidesUrl.present ? data.slidesUrl.value : this.slidesUrl,
      recordingUrl: data.recordingUrl.present
          ? data.recordingUrl.value
          : this.recordingUrl,
      materialsReleasedAt: data.materialsReleasedAt.present
          ? data.materialsReleasedAt.value
          : this.materialsReleasedAt,
      version: data.version.present ? data.version.value : this.version,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionRow(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('who: $who, ')
          ..write('startsAt: $startsAt, ')
          ..write('endsAt: $endsAt, ')
          ..write('loc: $loc, ')
          ..write('interestsJson: $interestsJson, ')
          ..write('speakerIdsJson: $speakerIdsJson, ')
          ..write('description: $description, ')
          ..write('track: $track, ')
          ..write('room: $room, ')
          ..write('stageName: $stageName, ')
          ..write('capacity: $capacity, ')
          ..write('baseBooked: $baseBooked, ')
          ..write('pollJson: $pollJson, ')
          ..write('qaEnabled: $qaEnabled, ')
          ..write('slidesUrl: $slidesUrl, ')
          ..write('recordingUrl: $recordingUrl, ')
          ..write('materialsReleasedAt: $materialsReleasedAt, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    kind,
    title,
    who,
    startsAt,
    endsAt,
    loc,
    interestsJson,
    speakerIdsJson,
    description,
    track,
    room,
    stageName,
    capacity,
    baseBooked,
    pollJson,
    qaEnabled,
    slidesUrl,
    recordingUrl,
    materialsReleasedAt,
    version,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionRow &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.title == this.title &&
          other.who == this.who &&
          other.startsAt == this.startsAt &&
          other.endsAt == this.endsAt &&
          other.loc == this.loc &&
          other.interestsJson == this.interestsJson &&
          other.speakerIdsJson == this.speakerIdsJson &&
          other.description == this.description &&
          other.track == this.track &&
          other.room == this.room &&
          other.stageName == this.stageName &&
          other.capacity == this.capacity &&
          other.baseBooked == this.baseBooked &&
          other.pollJson == this.pollJson &&
          other.qaEnabled == this.qaEnabled &&
          other.slidesUrl == this.slidesUrl &&
          other.recordingUrl == this.recordingUrl &&
          other.materialsReleasedAt == this.materialsReleasedAt &&
          other.version == this.version &&
          other.updatedAt == this.updatedAt);
}

class SessionsCompanion extends UpdateCompanion<SessionRow> {
  final Value<String> id;
  final Value<String> kind;
  final Value<String> title;
  final Value<String> who;
  final Value<DateTime> startsAt;
  final Value<DateTime> endsAt;
  final Value<String> loc;
  final Value<String> interestsJson;
  final Value<String> speakerIdsJson;
  final Value<String> description;
  final Value<String?> track;
  final Value<String?> room;
  final Value<String> stageName;
  final Value<int?> capacity;
  final Value<int?> baseBooked;
  final Value<String?> pollJson;
  final Value<bool> qaEnabled;
  final Value<String?> slidesUrl;
  final Value<String?> recordingUrl;
  final Value<DateTime?> materialsReleasedAt;
  final Value<int> version;
  final Value<DateTime?> updatedAt;
  final Value<int> rowid;
  const SessionsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.title = const Value.absent(),
    this.who = const Value.absent(),
    this.startsAt = const Value.absent(),
    this.endsAt = const Value.absent(),
    this.loc = const Value.absent(),
    this.interestsJson = const Value.absent(),
    this.speakerIdsJson = const Value.absent(),
    this.description = const Value.absent(),
    this.track = const Value.absent(),
    this.room = const Value.absent(),
    this.stageName = const Value.absent(),
    this.capacity = const Value.absent(),
    this.baseBooked = const Value.absent(),
    this.pollJson = const Value.absent(),
    this.qaEnabled = const Value.absent(),
    this.slidesUrl = const Value.absent(),
    this.recordingUrl = const Value.absent(),
    this.materialsReleasedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionsCompanion.insert({
    required String id,
    required String kind,
    required String title,
    required String who,
    required DateTime startsAt,
    required DateTime endsAt,
    required String loc,
    this.interestsJson = const Value.absent(),
    this.speakerIdsJson = const Value.absent(),
    this.description = const Value.absent(),
    this.track = const Value.absent(),
    this.room = const Value.absent(),
    this.stageName = const Value.absent(),
    this.capacity = const Value.absent(),
    this.baseBooked = const Value.absent(),
    this.pollJson = const Value.absent(),
    this.qaEnabled = const Value.absent(),
    this.slidesUrl = const Value.absent(),
    this.recordingUrl = const Value.absent(),
    this.materialsReleasedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       title = Value(title),
       who = Value(who),
       startsAt = Value(startsAt),
       endsAt = Value(endsAt),
       loc = Value(loc);
  static Insertable<SessionRow> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? title,
    Expression<String>? who,
    Expression<DateTime>? startsAt,
    Expression<DateTime>? endsAt,
    Expression<String>? loc,
    Expression<String>? interestsJson,
    Expression<String>? speakerIdsJson,
    Expression<String>? description,
    Expression<String>? track,
    Expression<String>? room,
    Expression<String>? stageName,
    Expression<int>? capacity,
    Expression<int>? baseBooked,
    Expression<String>? pollJson,
    Expression<bool>? qaEnabled,
    Expression<String>? slidesUrl,
    Expression<String>? recordingUrl,
    Expression<DateTime>? materialsReleasedAt,
    Expression<int>? version,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (title != null) 'title': title,
      if (who != null) 'who': who,
      if (startsAt != null) 'starts_at': startsAt,
      if (endsAt != null) 'ends_at': endsAt,
      if (loc != null) 'loc': loc,
      if (interestsJson != null) 'interests_json': interestsJson,
      if (speakerIdsJson != null) 'speaker_ids_json': speakerIdsJson,
      if (description != null) 'description': description,
      if (track != null) 'track': track,
      if (room != null) 'room': room,
      if (stageName != null) 'stage_name': stageName,
      if (capacity != null) 'capacity': capacity,
      if (baseBooked != null) 'base_booked': baseBooked,
      if (pollJson != null) 'poll_json': pollJson,
      if (qaEnabled != null) 'qa_enabled': qaEnabled,
      if (slidesUrl != null) 'slides_url': slidesUrl,
      if (recordingUrl != null) 'recording_url': recordingUrl,
      if (materialsReleasedAt != null)
        'materials_released_at': materialsReleasedAt,
      if (version != null) 'version': version,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? kind,
    Value<String>? title,
    Value<String>? who,
    Value<DateTime>? startsAt,
    Value<DateTime>? endsAt,
    Value<String>? loc,
    Value<String>? interestsJson,
    Value<String>? speakerIdsJson,
    Value<String>? description,
    Value<String?>? track,
    Value<String?>? room,
    Value<String>? stageName,
    Value<int?>? capacity,
    Value<int?>? baseBooked,
    Value<String?>? pollJson,
    Value<bool>? qaEnabled,
    Value<String?>? slidesUrl,
    Value<String?>? recordingUrl,
    Value<DateTime?>? materialsReleasedAt,
    Value<int>? version,
    Value<DateTime?>? updatedAt,
    Value<int>? rowid,
  }) {
    return SessionsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      who: who ?? this.who,
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
      loc: loc ?? this.loc,
      interestsJson: interestsJson ?? this.interestsJson,
      speakerIdsJson: speakerIdsJson ?? this.speakerIdsJson,
      description: description ?? this.description,
      track: track ?? this.track,
      room: room ?? this.room,
      stageName: stageName ?? this.stageName,
      capacity: capacity ?? this.capacity,
      baseBooked: baseBooked ?? this.baseBooked,
      pollJson: pollJson ?? this.pollJson,
      qaEnabled: qaEnabled ?? this.qaEnabled,
      slidesUrl: slidesUrl ?? this.slidesUrl,
      recordingUrl: recordingUrl ?? this.recordingUrl,
      materialsReleasedAt: materialsReleasedAt ?? this.materialsReleasedAt,
      version: version ?? this.version,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (who.present) {
      map['who'] = Variable<String>(who.value);
    }
    if (startsAt.present) {
      map['starts_at'] = Variable<DateTime>(startsAt.value);
    }
    if (endsAt.present) {
      map['ends_at'] = Variable<DateTime>(endsAt.value);
    }
    if (loc.present) {
      map['loc'] = Variable<String>(loc.value);
    }
    if (interestsJson.present) {
      map['interests_json'] = Variable<String>(interestsJson.value);
    }
    if (speakerIdsJson.present) {
      map['speaker_ids_json'] = Variable<String>(speakerIdsJson.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (track.present) {
      map['track'] = Variable<String>(track.value);
    }
    if (room.present) {
      map['room'] = Variable<String>(room.value);
    }
    if (stageName.present) {
      map['stage_name'] = Variable<String>(stageName.value);
    }
    if (capacity.present) {
      map['capacity'] = Variable<int>(capacity.value);
    }
    if (baseBooked.present) {
      map['base_booked'] = Variable<int>(baseBooked.value);
    }
    if (pollJson.present) {
      map['poll_json'] = Variable<String>(pollJson.value);
    }
    if (qaEnabled.present) {
      map['qa_enabled'] = Variable<bool>(qaEnabled.value);
    }
    if (slidesUrl.present) {
      map['slides_url'] = Variable<String>(slidesUrl.value);
    }
    if (recordingUrl.present) {
      map['recording_url'] = Variable<String>(recordingUrl.value);
    }
    if (materialsReleasedAt.present) {
      map['materials_released_at'] = Variable<DateTime>(
        materialsReleasedAt.value,
      );
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('who: $who, ')
          ..write('startsAt: $startsAt, ')
          ..write('endsAt: $endsAt, ')
          ..write('loc: $loc, ')
          ..write('interestsJson: $interestsJson, ')
          ..write('speakerIdsJson: $speakerIdsJson, ')
          ..write('description: $description, ')
          ..write('track: $track, ')
          ..write('room: $room, ')
          ..write('stageName: $stageName, ')
          ..write('capacity: $capacity, ')
          ..write('baseBooked: $baseBooked, ')
          ..write('pollJson: $pollJson, ')
          ..write('qaEnabled: $qaEnabled, ')
          ..write('slidesUrl: $slidesUrl, ')
          ..write('recordingUrl: $recordingUrl, ')
          ..write('materialsReleasedAt: $materialsReleasedAt, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SpeakersTable extends Speakers
    with TableInfo<$SpeakersTable, SpeakerRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpeakersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _companyMeta = const VerificationMeta(
    'company',
  );
  @override
  late final GeneratedColumn<String> company = GeneratedColumn<String>(
    'company',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _photoUrlMeta = const VerificationMeta(
    'photoUrl',
  );
  @override
  late final GeneratedColumn<String> photoUrl = GeneratedColumn<String>(
    'photo_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bioMeta = const VerificationMeta('bio');
  @override
  late final GeneratedColumn<String> bio = GeneratedColumn<String>(
    'bio',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    title,
    company,
    photoUrl,
    bio,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'speakers';
  @override
  VerificationContext validateIntegrity(
    Insertable<SpeakerRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('company')) {
      context.handle(
        _companyMeta,
        company.isAcceptableOrUnknown(data['company']!, _companyMeta),
      );
    }
    if (data.containsKey('photo_url')) {
      context.handle(
        _photoUrlMeta,
        photoUrl.isAcceptableOrUnknown(data['photo_url']!, _photoUrlMeta),
      );
    }
    if (data.containsKey('bio')) {
      context.handle(
        _bioMeta,
        bio.isAcceptableOrUnknown(data['bio']!, _bioMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpeakerRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpeakerRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      company: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company'],
      )!,
      photoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_url'],
      ),
      bio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bio'],
      ),
    );
  }

  @override
  $SpeakersTable createAlias(String alias) {
    return $SpeakersTable(attachedDatabase, alias);
  }
}

class SpeakerRow extends DataClass implements Insertable<SpeakerRow> {
  final String id;
  final String name;
  final String title;
  final String company;
  final String? photoUrl;
  final String? bio;
  const SpeakerRow({
    required this.id,
    required this.name,
    required this.title,
    required this.company,
    this.photoUrl,
    this.bio,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['title'] = Variable<String>(title);
    map['company'] = Variable<String>(company);
    if (!nullToAbsent || photoUrl != null) {
      map['photo_url'] = Variable<String>(photoUrl);
    }
    if (!nullToAbsent || bio != null) {
      map['bio'] = Variable<String>(bio);
    }
    return map;
  }

  SpeakersCompanion toCompanion(bool nullToAbsent) {
    return SpeakersCompanion(
      id: Value(id),
      name: Value(name),
      title: Value(title),
      company: Value(company),
      photoUrl: photoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(photoUrl),
      bio: bio == null && nullToAbsent ? const Value.absent() : Value(bio),
    );
  }

  factory SpeakerRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpeakerRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      title: serializer.fromJson<String>(json['title']),
      company: serializer.fromJson<String>(json['company']),
      photoUrl: serializer.fromJson<String?>(json['photoUrl']),
      bio: serializer.fromJson<String?>(json['bio']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'title': serializer.toJson<String>(title),
      'company': serializer.toJson<String>(company),
      'photoUrl': serializer.toJson<String?>(photoUrl),
      'bio': serializer.toJson<String?>(bio),
    };
  }

  SpeakerRow copyWith({
    String? id,
    String? name,
    String? title,
    String? company,
    Value<String?> photoUrl = const Value.absent(),
    Value<String?> bio = const Value.absent(),
  }) => SpeakerRow(
    id: id ?? this.id,
    name: name ?? this.name,
    title: title ?? this.title,
    company: company ?? this.company,
    photoUrl: photoUrl.present ? photoUrl.value : this.photoUrl,
    bio: bio.present ? bio.value : this.bio,
  );
  SpeakerRow copyWithCompanion(SpeakersCompanion data) {
    return SpeakerRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      title: data.title.present ? data.title.value : this.title,
      company: data.company.present ? data.company.value : this.company,
      photoUrl: data.photoUrl.present ? data.photoUrl.value : this.photoUrl,
      bio: data.bio.present ? data.bio.value : this.bio,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpeakerRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('title: $title, ')
          ..write('company: $company, ')
          ..write('photoUrl: $photoUrl, ')
          ..write('bio: $bio')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, title, company, photoUrl, bio);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeakerRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.title == this.title &&
          other.company == this.company &&
          other.photoUrl == this.photoUrl &&
          other.bio == this.bio);
}

class SpeakersCompanion extends UpdateCompanion<SpeakerRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> title;
  final Value<String> company;
  final Value<String?> photoUrl;
  final Value<String?> bio;
  final Value<int> rowid;
  const SpeakersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.title = const Value.absent(),
    this.company = const Value.absent(),
    this.photoUrl = const Value.absent(),
    this.bio = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SpeakersCompanion.insert({
    required String id,
    required String name,
    this.title = const Value.absent(),
    this.company = const Value.absent(),
    this.photoUrl = const Value.absent(),
    this.bio = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<SpeakerRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? title,
    Expression<String>? company,
    Expression<String>? photoUrl,
    Expression<String>? bio,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (title != null) 'title': title,
      if (company != null) 'company': company,
      if (photoUrl != null) 'photo_url': photoUrl,
      if (bio != null) 'bio': bio,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SpeakersCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? title,
    Value<String>? company,
    Value<String?>? photoUrl,
    Value<String?>? bio,
    Value<int>? rowid,
  }) {
    return SpeakersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      title: title ?? this.title,
      company: company ?? this.company,
      photoUrl: photoUrl ?? this.photoUrl,
      bio: bio ?? this.bio,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (company.present) {
      map['company'] = Variable<String>(company.value);
    }
    if (photoUrl.present) {
      map['photo_url'] = Variable<String>(photoUrl.value);
    }
    if (bio.present) {
      map['bio'] = Variable<String>(bio.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpeakersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('title: $title, ')
          ..write('company: $company, ')
          ..write('photoUrl: $photoUrl, ')
          ..write('bio: $bio, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TracksTable extends Tracks with TableInfo<$TracksTable, TrackRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TracksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tracks';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrackRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrackRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrackRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $TracksTable createAlias(String alias) {
    return $TracksTable(attachedDatabase, alias);
  }
}

class TrackRow extends DataClass implements Insertable<TrackRow> {
  final String id;
  final String name;
  final int sortOrder;
  const TrackRow({
    required this.id,
    required this.name,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  TracksCompanion toCompanion(bool nullToAbsent) {
    return TracksCompanion(
      id: Value(id),
      name: Value(name),
      sortOrder: Value(sortOrder),
    );
  }

  factory TrackRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrackRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  TrackRow copyWith({String? id, String? name, int? sortOrder}) => TrackRow(
    id: id ?? this.id,
    name: name ?? this.name,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  TrackRow copyWithCompanion(TracksCompanion data) {
    return TrackRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrackRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrackRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder);
}

class TracksCompanion extends UpdateCompanion<TrackRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const TracksCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TracksCompanion.insert({
    required String id,
    required String name,
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name);
  static Insertable<TrackRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TracksCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return TracksCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TracksCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StagesTable extends Stages with TableInfo<$StagesTable, StageRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, kind];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stages';
  @override
  VerificationContext validateIntegrity(
    Insertable<StageRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StageRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StageRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
    );
  }

  @override
  $StagesTable createAlias(String alias) {
    return $StagesTable(attachedDatabase, alias);
  }
}

class StageRow extends DataClass implements Insertable<StageRow> {
  final String id;
  final String name;
  final String kind;
  const StageRow({required this.id, required this.name, required this.kind});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['kind'] = Variable<String>(kind);
    return map;
  }

  StagesCompanion toCompanion(bool nullToAbsent) {
    return StagesCompanion(id: Value(id), name: Value(name), kind: Value(kind));
  }

  factory StageRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StageRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      kind: serializer.fromJson<String>(json['kind']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'kind': serializer.toJson<String>(kind),
    };
  }

  StageRow copyWith({String? id, String? name, String? kind}) => StageRow(
    id: id ?? this.id,
    name: name ?? this.name,
    kind: kind ?? this.kind,
  );
  StageRow copyWithCompanion(StagesCompanion data) {
    return StageRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      kind: data.kind.present ? data.kind.value : this.kind,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StageRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, kind);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StageRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.kind == this.kind);
}

class StagesCompanion extends UpdateCompanion<StageRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> kind;
  final Value<int> rowid;
  const StagesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.kind = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StagesCompanion.insert({
    required String id,
    required String name,
    required String kind,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       kind = Value(kind);
  static Insertable<StageRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? kind,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (kind != null) 'kind': kind,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StagesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? kind,
    Value<int>? rowid,
  }) {
    return StagesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StagesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoomsTable extends Rooms with TableInfo<$RoomsTable, RoomRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _capacityMeta = const VerificationMeta(
    'capacity',
  );
  @override
  late final GeneratedColumn<int> capacity = GeneratedColumn<int>(
    'capacity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _floorMeta = const VerificationMeta('floor');
  @override
  late final GeneratedColumn<String> floor = GeneratedColumn<String>(
    'floor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('1st floor'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, capacity, floor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rooms';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoomRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('capacity')) {
      context.handle(
        _capacityMeta,
        capacity.isAcceptableOrUnknown(data['capacity']!, _capacityMeta),
      );
    } else if (isInserting) {
      context.missing(_capacityMeta);
    }
    if (data.containsKey('floor')) {
      context.handle(
        _floorMeta,
        floor.isAcceptableOrUnknown(data['floor']!, _floorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RoomRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoomRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      capacity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}capacity'],
      )!,
      floor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}floor'],
      )!,
    );
  }

  @override
  $RoomsTable createAlias(String alias) {
    return $RoomsTable(attachedDatabase, alias);
  }
}

class RoomRow extends DataClass implements Insertable<RoomRow> {
  final String id;
  final String name;
  final int capacity;
  final String floor;
  const RoomRow({
    required this.id,
    required this.name,
    required this.capacity,
    required this.floor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['capacity'] = Variable<int>(capacity);
    map['floor'] = Variable<String>(floor);
    return map;
  }

  RoomsCompanion toCompanion(bool nullToAbsent) {
    return RoomsCompanion(
      id: Value(id),
      name: Value(name),
      capacity: Value(capacity),
      floor: Value(floor),
    );
  }

  factory RoomRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoomRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      capacity: serializer.fromJson<int>(json['capacity']),
      floor: serializer.fromJson<String>(json['floor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'capacity': serializer.toJson<int>(capacity),
      'floor': serializer.toJson<String>(floor),
    };
  }

  RoomRow copyWith({String? id, String? name, int? capacity, String? floor}) =>
      RoomRow(
        id: id ?? this.id,
        name: name ?? this.name,
        capacity: capacity ?? this.capacity,
        floor: floor ?? this.floor,
      );
  RoomRow copyWithCompanion(RoomsCompanion data) {
    return RoomRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      capacity: data.capacity.present ? data.capacity.value : this.capacity,
      floor: data.floor.present ? data.floor.value : this.floor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoomRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('capacity: $capacity, ')
          ..write('floor: $floor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, capacity, floor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoomRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.capacity == this.capacity &&
          other.floor == this.floor);
}

class RoomsCompanion extends UpdateCompanion<RoomRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> capacity;
  final Value<String> floor;
  final Value<int> rowid;
  const RoomsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.capacity = const Value.absent(),
    this.floor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoomsCompanion.insert({
    required String id,
    required String name,
    required int capacity,
    this.floor = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       capacity = Value(capacity);
  static Insertable<RoomRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? capacity,
    Expression<String>? floor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (capacity != null) 'capacity': capacity,
      if (floor != null) 'floor': floor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoomsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? capacity,
    Value<String>? floor,
    Value<int>? rowid,
  }) {
    return RoomsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      capacity: capacity ?? this.capacity,
      floor: floor ?? this.floor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (capacity.present) {
      map['capacity'] = Variable<int>(capacity.value);
    }
    if (floor.present) {
      map['floor'] = Variable<String>(floor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('capacity: $capacity, ')
          ..write('floor: $floor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MasterclassAvailabilitiesTable extends MasterclassAvailabilities
    with
        TableInfo<$MasterclassAvailabilitiesTable, MasterclassAvailabilityRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MasterclassAvailabilitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _capacityMeta = const VerificationMeta(
    'capacity',
  );
  @override
  late final GeneratedColumn<int> capacity = GeneratedColumn<int>(
    'capacity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bookedByOthersMeta = const VerificationMeta(
    'bookedByOthers',
  );
  @override
  late final GeneratedColumn<int> bookedByOthers = GeneratedColumn<int>(
    'booked_by_others',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waitlistCountMeta = const VerificationMeta(
    'waitlistCount',
  );
  @override
  late final GeneratedColumn<int> waitlistCount = GeneratedColumn<int>(
    'waitlist_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _waitlistEnabledMeta = const VerificationMeta(
    'waitlistEnabled',
  );
  @override
  late final GeneratedColumn<bool> waitlistEnabled = GeneratedColumn<bool>(
    'waitlist_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("waitlist_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    sessionId,
    capacity,
    bookedByOthers,
    waitlistCount,
    waitlistEnabled,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'masterclass_availabilities';
  @override
  VerificationContext validateIntegrity(
    Insertable<MasterclassAvailabilityRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('capacity')) {
      context.handle(
        _capacityMeta,
        capacity.isAcceptableOrUnknown(data['capacity']!, _capacityMeta),
      );
    } else if (isInserting) {
      context.missing(_capacityMeta);
    }
    if (data.containsKey('booked_by_others')) {
      context.handle(
        _bookedByOthersMeta,
        bookedByOthers.isAcceptableOrUnknown(
          data['booked_by_others']!,
          _bookedByOthersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bookedByOthersMeta);
    }
    if (data.containsKey('waitlist_count')) {
      context.handle(
        _waitlistCountMeta,
        waitlistCount.isAcceptableOrUnknown(
          data['waitlist_count']!,
          _waitlistCountMeta,
        ),
      );
    }
    if (data.containsKey('waitlist_enabled')) {
      context.handle(
        _waitlistEnabledMeta,
        waitlistEnabled.isAcceptableOrUnknown(
          data['waitlist_enabled']!,
          _waitlistEnabledMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sessionId};
  @override
  MasterclassAvailabilityRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MasterclassAvailabilityRow(
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      capacity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}capacity'],
      )!,
      bookedByOthers: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}booked_by_others'],
      )!,
      waitlistCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}waitlist_count'],
      )!,
      waitlistEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}waitlist_enabled'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $MasterclassAvailabilitiesTable createAlias(String alias) {
    return $MasterclassAvailabilitiesTable(attachedDatabase, alias);
  }
}

class MasterclassAvailabilityRow extends DataClass
    implements Insertable<MasterclassAvailabilityRow> {
  final String sessionId;
  final int capacity;
  final int bookedByOthers;
  final int waitlistCount;
  final bool waitlistEnabled;
  final DateTime? updatedAt;
  const MasterclassAvailabilityRow({
    required this.sessionId,
    required this.capacity,
    required this.bookedByOthers,
    required this.waitlistCount,
    required this.waitlistEnabled,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['session_id'] = Variable<String>(sessionId);
    map['capacity'] = Variable<int>(capacity);
    map['booked_by_others'] = Variable<int>(bookedByOthers);
    map['waitlist_count'] = Variable<int>(waitlistCount);
    map['waitlist_enabled'] = Variable<bool>(waitlistEnabled);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  MasterclassAvailabilitiesCompanion toCompanion(bool nullToAbsent) {
    return MasterclassAvailabilitiesCompanion(
      sessionId: Value(sessionId),
      capacity: Value(capacity),
      bookedByOthers: Value(bookedByOthers),
      waitlistCount: Value(waitlistCount),
      waitlistEnabled: Value(waitlistEnabled),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory MasterclassAvailabilityRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MasterclassAvailabilityRow(
      sessionId: serializer.fromJson<String>(json['sessionId']),
      capacity: serializer.fromJson<int>(json['capacity']),
      bookedByOthers: serializer.fromJson<int>(json['bookedByOthers']),
      waitlistCount: serializer.fromJson<int>(json['waitlistCount']),
      waitlistEnabled: serializer.fromJson<bool>(json['waitlistEnabled']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sessionId': serializer.toJson<String>(sessionId),
      'capacity': serializer.toJson<int>(capacity),
      'bookedByOthers': serializer.toJson<int>(bookedByOthers),
      'waitlistCount': serializer.toJson<int>(waitlistCount),
      'waitlistEnabled': serializer.toJson<bool>(waitlistEnabled),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  MasterclassAvailabilityRow copyWith({
    String? sessionId,
    int? capacity,
    int? bookedByOthers,
    int? waitlistCount,
    bool? waitlistEnabled,
    Value<DateTime?> updatedAt = const Value.absent(),
  }) => MasterclassAvailabilityRow(
    sessionId: sessionId ?? this.sessionId,
    capacity: capacity ?? this.capacity,
    bookedByOthers: bookedByOthers ?? this.bookedByOthers,
    waitlistCount: waitlistCount ?? this.waitlistCount,
    waitlistEnabled: waitlistEnabled ?? this.waitlistEnabled,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  MasterclassAvailabilityRow copyWithCompanion(
    MasterclassAvailabilitiesCompanion data,
  ) {
    return MasterclassAvailabilityRow(
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      capacity: data.capacity.present ? data.capacity.value : this.capacity,
      bookedByOthers: data.bookedByOthers.present
          ? data.bookedByOthers.value
          : this.bookedByOthers,
      waitlistCount: data.waitlistCount.present
          ? data.waitlistCount.value
          : this.waitlistCount,
      waitlistEnabled: data.waitlistEnabled.present
          ? data.waitlistEnabled.value
          : this.waitlistEnabled,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MasterclassAvailabilityRow(')
          ..write('sessionId: $sessionId, ')
          ..write('capacity: $capacity, ')
          ..write('bookedByOthers: $bookedByOthers, ')
          ..write('waitlistCount: $waitlistCount, ')
          ..write('waitlistEnabled: $waitlistEnabled, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    sessionId,
    capacity,
    bookedByOthers,
    waitlistCount,
    waitlistEnabled,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MasterclassAvailabilityRow &&
          other.sessionId == this.sessionId &&
          other.capacity == this.capacity &&
          other.bookedByOthers == this.bookedByOthers &&
          other.waitlistCount == this.waitlistCount &&
          other.waitlistEnabled == this.waitlistEnabled &&
          other.updatedAt == this.updatedAt);
}

class MasterclassAvailabilitiesCompanion
    extends UpdateCompanion<MasterclassAvailabilityRow> {
  final Value<String> sessionId;
  final Value<int> capacity;
  final Value<int> bookedByOthers;
  final Value<int> waitlistCount;
  final Value<bool> waitlistEnabled;
  final Value<DateTime?> updatedAt;
  final Value<int> rowid;
  const MasterclassAvailabilitiesCompanion({
    this.sessionId = const Value.absent(),
    this.capacity = const Value.absent(),
    this.bookedByOthers = const Value.absent(),
    this.waitlistCount = const Value.absent(),
    this.waitlistEnabled = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MasterclassAvailabilitiesCompanion.insert({
    required String sessionId,
    required int capacity,
    required int bookedByOthers,
    this.waitlistCount = const Value.absent(),
    this.waitlistEnabled = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : sessionId = Value(sessionId),
       capacity = Value(capacity),
       bookedByOthers = Value(bookedByOthers);
  static Insertable<MasterclassAvailabilityRow> custom({
    Expression<String>? sessionId,
    Expression<int>? capacity,
    Expression<int>? bookedByOthers,
    Expression<int>? waitlistCount,
    Expression<bool>? waitlistEnabled,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sessionId != null) 'session_id': sessionId,
      if (capacity != null) 'capacity': capacity,
      if (bookedByOthers != null) 'booked_by_others': bookedByOthers,
      if (waitlistCount != null) 'waitlist_count': waitlistCount,
      if (waitlistEnabled != null) 'waitlist_enabled': waitlistEnabled,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MasterclassAvailabilitiesCompanion copyWith({
    Value<String>? sessionId,
    Value<int>? capacity,
    Value<int>? bookedByOthers,
    Value<int>? waitlistCount,
    Value<bool>? waitlistEnabled,
    Value<DateTime?>? updatedAt,
    Value<int>? rowid,
  }) {
    return MasterclassAvailabilitiesCompanion(
      sessionId: sessionId ?? this.sessionId,
      capacity: capacity ?? this.capacity,
      bookedByOthers: bookedByOthers ?? this.bookedByOthers,
      waitlistCount: waitlistCount ?? this.waitlistCount,
      waitlistEnabled: waitlistEnabled ?? this.waitlistEnabled,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (capacity.present) {
      map['capacity'] = Variable<int>(capacity.value);
    }
    if (bookedByOthers.present) {
      map['booked_by_others'] = Variable<int>(bookedByOthers.value);
    }
    if (waitlistCount.present) {
      map['waitlist_count'] = Variable<int>(waitlistCount.value);
    }
    if (waitlistEnabled.present) {
      map['waitlist_enabled'] = Variable<bool>(waitlistEnabled.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MasterclassAvailabilitiesCompanion(')
          ..write('sessionId: $sessionId, ')
          ..write('capacity: $capacity, ')
          ..write('bookedByOthers: $bookedByOthers, ')
          ..write('waitlistCount: $waitlistCount, ')
          ..write('waitlistEnabled: $waitlistEnabled, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AgendaItemsTable extends AgendaItems
    with TableInfo<$AgendaItemsTable, AgendaItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AgendaItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pendingMeta = const VerificationMeta(
    'pending',
  );
  @override
  late final GeneratedColumn<bool> pending = GeneratedColumn<bool>(
    'pending',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _waitlistPositionMeta = const VerificationMeta(
    'waitlistPosition',
  );
  @override
  late final GeneratedColumn<int> waitlistPosition = GeneratedColumn<int>(
    'waitlist_position',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    sessionId,
    kind,
    pending,
    waitlistPosition,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'agenda_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<AgendaItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('pending')) {
      context.handle(
        _pendingMeta,
        pending.isAcceptableOrUnknown(data['pending']!, _pendingMeta),
      );
    }
    if (data.containsKey('waitlist_position')) {
      context.handle(
        _waitlistPositionMeta,
        waitlistPosition.isAcceptableOrUnknown(
          data['waitlist_position']!,
          _waitlistPositionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sessionId};
  @override
  AgendaItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AgendaItemRow(
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      pending: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending'],
      )!,
      waitlistPosition: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}waitlist_position'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AgendaItemsTable createAlias(String alias) {
    return $AgendaItemsTable(attachedDatabase, alias);
  }
}

class AgendaItemRow extends DataClass implements Insertable<AgendaItemRow> {
  final String sessionId;
  final String kind;
  final bool pending;
  final int? waitlistPosition;
  final DateTime createdAt;
  const AgendaItemRow({
    required this.sessionId,
    required this.kind,
    required this.pending,
    this.waitlistPosition,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['session_id'] = Variable<String>(sessionId);
    map['kind'] = Variable<String>(kind);
    map['pending'] = Variable<bool>(pending);
    if (!nullToAbsent || waitlistPosition != null) {
      map['waitlist_position'] = Variable<int>(waitlistPosition);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AgendaItemsCompanion toCompanion(bool nullToAbsent) {
    return AgendaItemsCompanion(
      sessionId: Value(sessionId),
      kind: Value(kind),
      pending: Value(pending),
      waitlistPosition: waitlistPosition == null && nullToAbsent
          ? const Value.absent()
          : Value(waitlistPosition),
      createdAt: Value(createdAt),
    );
  }

  factory AgendaItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AgendaItemRow(
      sessionId: serializer.fromJson<String>(json['sessionId']),
      kind: serializer.fromJson<String>(json['kind']),
      pending: serializer.fromJson<bool>(json['pending']),
      waitlistPosition: serializer.fromJson<int?>(json['waitlistPosition']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sessionId': serializer.toJson<String>(sessionId),
      'kind': serializer.toJson<String>(kind),
      'pending': serializer.toJson<bool>(pending),
      'waitlistPosition': serializer.toJson<int?>(waitlistPosition),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AgendaItemRow copyWith({
    String? sessionId,
    String? kind,
    bool? pending,
    Value<int?> waitlistPosition = const Value.absent(),
    DateTime? createdAt,
  }) => AgendaItemRow(
    sessionId: sessionId ?? this.sessionId,
    kind: kind ?? this.kind,
    pending: pending ?? this.pending,
    waitlistPosition: waitlistPosition.present
        ? waitlistPosition.value
        : this.waitlistPosition,
    createdAt: createdAt ?? this.createdAt,
  );
  AgendaItemRow copyWithCompanion(AgendaItemsCompanion data) {
    return AgendaItemRow(
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      kind: data.kind.present ? data.kind.value : this.kind,
      pending: data.pending.present ? data.pending.value : this.pending,
      waitlistPosition: data.waitlistPosition.present
          ? data.waitlistPosition.value
          : this.waitlistPosition,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AgendaItemRow(')
          ..write('sessionId: $sessionId, ')
          ..write('kind: $kind, ')
          ..write('pending: $pending, ')
          ..write('waitlistPosition: $waitlistPosition, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(sessionId, kind, pending, waitlistPosition, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgendaItemRow &&
          other.sessionId == this.sessionId &&
          other.kind == this.kind &&
          other.pending == this.pending &&
          other.waitlistPosition == this.waitlistPosition &&
          other.createdAt == this.createdAt);
}

class AgendaItemsCompanion extends UpdateCompanion<AgendaItemRow> {
  final Value<String> sessionId;
  final Value<String> kind;
  final Value<bool> pending;
  final Value<int?> waitlistPosition;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AgendaItemsCompanion({
    this.sessionId = const Value.absent(),
    this.kind = const Value.absent(),
    this.pending = const Value.absent(),
    this.waitlistPosition = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AgendaItemsCompanion.insert({
    required String sessionId,
    required String kind,
    this.pending = const Value.absent(),
    this.waitlistPosition = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : sessionId = Value(sessionId),
       kind = Value(kind),
       createdAt = Value(createdAt);
  static Insertable<AgendaItemRow> custom({
    Expression<String>? sessionId,
    Expression<String>? kind,
    Expression<bool>? pending,
    Expression<int>? waitlistPosition,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sessionId != null) 'session_id': sessionId,
      if (kind != null) 'kind': kind,
      if (pending != null) 'pending': pending,
      if (waitlistPosition != null) 'waitlist_position': waitlistPosition,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AgendaItemsCompanion copyWith({
    Value<String>? sessionId,
    Value<String>? kind,
    Value<bool>? pending,
    Value<int?>? waitlistPosition,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return AgendaItemsCompanion(
      sessionId: sessionId ?? this.sessionId,
      kind: kind ?? this.kind,
      pending: pending ?? this.pending,
      waitlistPosition: waitlistPosition ?? this.waitlistPosition,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (pending.present) {
      map['pending'] = Variable<bool>(pending.value);
    }
    if (waitlistPosition.present) {
      map['waitlist_position'] = Variable<int>(waitlistPosition.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AgendaItemsCompanion(')
          ..write('sessionId: $sessionId, ')
          ..write('kind: $kind, ')
          ..write('pending: $pending, ')
          ..write('waitlistPosition: $waitlistPosition, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttendeesTable extends Attendees
    with TableInfo<$AttendeesTable, AttendeeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttendeesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
    'color_hex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _interestsJsonMeta = const VerificationMeta(
    'interestsJson',
  );
  @override
  late final GeneratedColumn<String> interestsJson = GeneratedColumn<String>(
    'interests_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _speakerIdsJsonMeta = const VerificationMeta(
    'speakerIdsJson',
  );
  @override
  late final GeneratedColumn<String> speakerIdsJson = GeneratedColumn<String>(
    'speaker_ids_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _busyJsonMeta = const VerificationMeta(
    'busyJson',
  );
  @override
  late final GeneratedColumn<String> busyJson = GeneratedColumn<String>(
    'busy_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _photoUrlMeta = const VerificationMeta(
    'photoUrl',
  );
  @override
  late final GeneratedColumn<String> photoUrl = GeneratedColumn<String>(
    'photo_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _companyMeta = const VerificationMeta(
    'company',
  );
  @override
  late final GeneratedColumn<String> company = GeneratedColumn<String>(
    'company',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    role,
    groupId,
    colorHex,
    interestsJson,
    speakerIdsJson,
    busyJson,
    photoUrl,
    title,
    company,
    email,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attendees';
  @override
  VerificationContext validateIntegrity(
    Insertable<AttendeeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    } else if (isInserting) {
      context.missing(_colorHexMeta);
    }
    if (data.containsKey('interests_json')) {
      context.handle(
        _interestsJsonMeta,
        interestsJson.isAcceptableOrUnknown(
          data['interests_json']!,
          _interestsJsonMeta,
        ),
      );
    }
    if (data.containsKey('speaker_ids_json')) {
      context.handle(
        _speakerIdsJsonMeta,
        speakerIdsJson.isAcceptableOrUnknown(
          data['speaker_ids_json']!,
          _speakerIdsJsonMeta,
        ),
      );
    }
    if (data.containsKey('busy_json')) {
      context.handle(
        _busyJsonMeta,
        busyJson.isAcceptableOrUnknown(data['busy_json']!, _busyJsonMeta),
      );
    }
    if (data.containsKey('photo_url')) {
      context.handle(
        _photoUrlMeta,
        photoUrl.isAcceptableOrUnknown(data['photo_url']!, _photoUrlMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('company')) {
      context.handle(
        _companyMeta,
        company.isAcceptableOrUnknown(data['company']!, _companyMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AttendeeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttendeeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_hex'],
      )!,
      interestsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}interests_json'],
      )!,
      speakerIdsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}speaker_ids_json'],
      )!,
      busyJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}busy_json'],
      )!,
      photoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_url'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      company: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
    );
  }

  @override
  $AttendeesTable createAlias(String alias) {
    return $AttendeesTable(attachedDatabase, alias);
  }
}

class AttendeeRow extends DataClass implements Insertable<AttendeeRow> {
  final String id;
  final String name;
  final String role;
  final String groupId;
  final String colorHex;
  final String interestsJson;

  /// Programme speaker ids (2026-12-22): the reverse index behind the
  /// speaker view on the person screen — "which sessions is she on?".
  final String speakerIdsJson;
  final String busyJson;
  final String? photoUrl;
  final String? title;
  final String? company;
  final String? email;
  const AttendeeRow({
    required this.id,
    required this.name,
    required this.role,
    required this.groupId,
    required this.colorHex,
    required this.interestsJson,
    required this.speakerIdsJson,
    required this.busyJson,
    this.photoUrl,
    this.title,
    this.company,
    this.email,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['role'] = Variable<String>(role);
    map['group_id'] = Variable<String>(groupId);
    map['color_hex'] = Variable<String>(colorHex);
    map['interests_json'] = Variable<String>(interestsJson);
    map['speaker_ids_json'] = Variable<String>(speakerIdsJson);
    map['busy_json'] = Variable<String>(busyJson);
    if (!nullToAbsent || photoUrl != null) {
      map['photo_url'] = Variable<String>(photoUrl);
    }
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || company != null) {
      map['company'] = Variable<String>(company);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    return map;
  }

  AttendeesCompanion toCompanion(bool nullToAbsent) {
    return AttendeesCompanion(
      id: Value(id),
      name: Value(name),
      role: Value(role),
      groupId: Value(groupId),
      colorHex: Value(colorHex),
      interestsJson: Value(interestsJson),
      speakerIdsJson: Value(speakerIdsJson),
      busyJson: Value(busyJson),
      photoUrl: photoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(photoUrl),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      company: company == null && nullToAbsent
          ? const Value.absent()
          : Value(company),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
    );
  }

  factory AttendeeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttendeeRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      role: serializer.fromJson<String>(json['role']),
      groupId: serializer.fromJson<String>(json['groupId']),
      colorHex: serializer.fromJson<String>(json['colorHex']),
      interestsJson: serializer.fromJson<String>(json['interestsJson']),
      speakerIdsJson: serializer.fromJson<String>(json['speakerIdsJson']),
      busyJson: serializer.fromJson<String>(json['busyJson']),
      photoUrl: serializer.fromJson<String?>(json['photoUrl']),
      title: serializer.fromJson<String?>(json['title']),
      company: serializer.fromJson<String?>(json['company']),
      email: serializer.fromJson<String?>(json['email']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'role': serializer.toJson<String>(role),
      'groupId': serializer.toJson<String>(groupId),
      'colorHex': serializer.toJson<String>(colorHex),
      'interestsJson': serializer.toJson<String>(interestsJson),
      'speakerIdsJson': serializer.toJson<String>(speakerIdsJson),
      'busyJson': serializer.toJson<String>(busyJson),
      'photoUrl': serializer.toJson<String?>(photoUrl),
      'title': serializer.toJson<String?>(title),
      'company': serializer.toJson<String?>(company),
      'email': serializer.toJson<String?>(email),
    };
  }

  AttendeeRow copyWith({
    String? id,
    String? name,
    String? role,
    String? groupId,
    String? colorHex,
    String? interestsJson,
    String? speakerIdsJson,
    String? busyJson,
    Value<String?> photoUrl = const Value.absent(),
    Value<String?> title = const Value.absent(),
    Value<String?> company = const Value.absent(),
    Value<String?> email = const Value.absent(),
  }) => AttendeeRow(
    id: id ?? this.id,
    name: name ?? this.name,
    role: role ?? this.role,
    groupId: groupId ?? this.groupId,
    colorHex: colorHex ?? this.colorHex,
    interestsJson: interestsJson ?? this.interestsJson,
    speakerIdsJson: speakerIdsJson ?? this.speakerIdsJson,
    busyJson: busyJson ?? this.busyJson,
    photoUrl: photoUrl.present ? photoUrl.value : this.photoUrl,
    title: title.present ? title.value : this.title,
    company: company.present ? company.value : this.company,
    email: email.present ? email.value : this.email,
  );
  AttendeeRow copyWithCompanion(AttendeesCompanion data) {
    return AttendeeRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      role: data.role.present ? data.role.value : this.role,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      interestsJson: data.interestsJson.present
          ? data.interestsJson.value
          : this.interestsJson,
      speakerIdsJson: data.speakerIdsJson.present
          ? data.speakerIdsJson.value
          : this.speakerIdsJson,
      busyJson: data.busyJson.present ? data.busyJson.value : this.busyJson,
      photoUrl: data.photoUrl.present ? data.photoUrl.value : this.photoUrl,
      title: data.title.present ? data.title.value : this.title,
      company: data.company.present ? data.company.value : this.company,
      email: data.email.present ? data.email.value : this.email,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttendeeRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('role: $role, ')
          ..write('groupId: $groupId, ')
          ..write('colorHex: $colorHex, ')
          ..write('interestsJson: $interestsJson, ')
          ..write('speakerIdsJson: $speakerIdsJson, ')
          ..write('busyJson: $busyJson, ')
          ..write('photoUrl: $photoUrl, ')
          ..write('title: $title, ')
          ..write('company: $company, ')
          ..write('email: $email')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    role,
    groupId,
    colorHex,
    interestsJson,
    speakerIdsJson,
    busyJson,
    photoUrl,
    title,
    company,
    email,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttendeeRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.role == this.role &&
          other.groupId == this.groupId &&
          other.colorHex == this.colorHex &&
          other.interestsJson == this.interestsJson &&
          other.speakerIdsJson == this.speakerIdsJson &&
          other.busyJson == this.busyJson &&
          other.photoUrl == this.photoUrl &&
          other.title == this.title &&
          other.company == this.company &&
          other.email == this.email);
}

class AttendeesCompanion extends UpdateCompanion<AttendeeRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> role;
  final Value<String> groupId;
  final Value<String> colorHex;
  final Value<String> interestsJson;
  final Value<String> speakerIdsJson;
  final Value<String> busyJson;
  final Value<String?> photoUrl;
  final Value<String?> title;
  final Value<String?> company;
  final Value<String?> email;
  final Value<int> rowid;
  const AttendeesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.role = const Value.absent(),
    this.groupId = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.interestsJson = const Value.absent(),
    this.speakerIdsJson = const Value.absent(),
    this.busyJson = const Value.absent(),
    this.photoUrl = const Value.absent(),
    this.title = const Value.absent(),
    this.company = const Value.absent(),
    this.email = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttendeesCompanion.insert({
    required String id,
    required String name,
    required String role,
    required String groupId,
    required String colorHex,
    this.interestsJson = const Value.absent(),
    this.speakerIdsJson = const Value.absent(),
    this.busyJson = const Value.absent(),
    this.photoUrl = const Value.absent(),
    this.title = const Value.absent(),
    this.company = const Value.absent(),
    this.email = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       role = Value(role),
       groupId = Value(groupId),
       colorHex = Value(colorHex);
  static Insertable<AttendeeRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? role,
    Expression<String>? groupId,
    Expression<String>? colorHex,
    Expression<String>? interestsJson,
    Expression<String>? speakerIdsJson,
    Expression<String>? busyJson,
    Expression<String>? photoUrl,
    Expression<String>? title,
    Expression<String>? company,
    Expression<String>? email,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (role != null) 'role': role,
      if (groupId != null) 'group_id': groupId,
      if (colorHex != null) 'color_hex': colorHex,
      if (interestsJson != null) 'interests_json': interestsJson,
      if (speakerIdsJson != null) 'speaker_ids_json': speakerIdsJson,
      if (busyJson != null) 'busy_json': busyJson,
      if (photoUrl != null) 'photo_url': photoUrl,
      if (title != null) 'title': title,
      if (company != null) 'company': company,
      if (email != null) 'email': email,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttendeesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? role,
    Value<String>? groupId,
    Value<String>? colorHex,
    Value<String>? interestsJson,
    Value<String>? speakerIdsJson,
    Value<String>? busyJson,
    Value<String?>? photoUrl,
    Value<String?>? title,
    Value<String?>? company,
    Value<String?>? email,
    Value<int>? rowid,
  }) {
    return AttendeesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      groupId: groupId ?? this.groupId,
      colorHex: colorHex ?? this.colorHex,
      interestsJson: interestsJson ?? this.interestsJson,
      speakerIdsJson: speakerIdsJson ?? this.speakerIdsJson,
      busyJson: busyJson ?? this.busyJson,
      photoUrl: photoUrl ?? this.photoUrl,
      title: title ?? this.title,
      company: company ?? this.company,
      email: email ?? this.email,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (interestsJson.present) {
      map['interests_json'] = Variable<String>(interestsJson.value);
    }
    if (speakerIdsJson.present) {
      map['speaker_ids_json'] = Variable<String>(speakerIdsJson.value);
    }
    if (busyJson.present) {
      map['busy_json'] = Variable<String>(busyJson.value);
    }
    if (photoUrl.present) {
      map['photo_url'] = Variable<String>(photoUrl.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (company.present) {
      map['company'] = Variable<String>(company.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttendeesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('role: $role, ')
          ..write('groupId: $groupId, ')
          ..write('colorHex: $colorHex, ')
          ..write('interestsJson: $interestsJson, ')
          ..write('speakerIdsJson: $speakerIdsJson, ')
          ..write('busyJson: $busyJson, ')
          ..write('photoUrl: $photoUrl, ')
          ..write('title: $title, ')
          ..write('company: $company, ')
          ..write('email: $email, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecommendationsTable extends Recommendations
    with TableInfo<$RecommendationsTable, RecommendationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecommendationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _personIdMeta = const VerificationMeta(
    'personId',
  );
  @override
  late final GeneratedColumn<String> personId = GeneratedColumn<String>(
    'person_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonJsonMeta = const VerificationMeta(
    'reasonJson',
  );
  @override
  late final GeneratedColumn<String> reasonJson = GeneratedColumn<String>(
    'reason_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<int> score = GeneratedColumn<int>(
    'score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _rankMeta = const VerificationMeta('rank');
  @override
  late final GeneratedColumn<int> rank = GeneratedColumn<int>(
    'rank',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [personId, reasonJson, score, rank];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recommendations';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecommendationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('person_id')) {
      context.handle(
        _personIdMeta,
        personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta),
      );
    } else if (isInserting) {
      context.missing(_personIdMeta);
    }
    if (data.containsKey('reason_json')) {
      context.handle(
        _reasonJsonMeta,
        reasonJson.isAcceptableOrUnknown(data['reason_json']!, _reasonJsonMeta),
      );
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    }
    if (data.containsKey('rank')) {
      context.handle(
        _rankMeta,
        rank.isAcceptableOrUnknown(data['rank']!, _rankMeta),
      );
    } else if (isInserting) {
      context.missing(_rankMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {personId};
  @override
  RecommendationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecommendationRow(
      personId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}person_id'],
      )!,
      reasonJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason_json'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score'],
      )!,
      rank: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rank'],
      )!,
    );
  }

  @override
  $RecommendationsTable createAlias(String alias) {
    return $RecommendationsTable(attachedDatabase, alias);
  }
}

class RecommendationRow extends DataClass
    implements Insertable<RecommendationRow> {
  final String personId;
  final String reasonJson;
  final int score;
  final int rank;
  const RecommendationRow({
    required this.personId,
    required this.reasonJson,
    required this.score,
    required this.rank,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['person_id'] = Variable<String>(personId);
    map['reason_json'] = Variable<String>(reasonJson);
    map['score'] = Variable<int>(score);
    map['rank'] = Variable<int>(rank);
    return map;
  }

  RecommendationsCompanion toCompanion(bool nullToAbsent) {
    return RecommendationsCompanion(
      personId: Value(personId),
      reasonJson: Value(reasonJson),
      score: Value(score),
      rank: Value(rank),
    );
  }

  factory RecommendationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecommendationRow(
      personId: serializer.fromJson<String>(json['personId']),
      reasonJson: serializer.fromJson<String>(json['reasonJson']),
      score: serializer.fromJson<int>(json['score']),
      rank: serializer.fromJson<int>(json['rank']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'personId': serializer.toJson<String>(personId),
      'reasonJson': serializer.toJson<String>(reasonJson),
      'score': serializer.toJson<int>(score),
      'rank': serializer.toJson<int>(rank),
    };
  }

  RecommendationRow copyWith({
    String? personId,
    String? reasonJson,
    int? score,
    int? rank,
  }) => RecommendationRow(
    personId: personId ?? this.personId,
    reasonJson: reasonJson ?? this.reasonJson,
    score: score ?? this.score,
    rank: rank ?? this.rank,
  );
  RecommendationRow copyWithCompanion(RecommendationsCompanion data) {
    return RecommendationRow(
      personId: data.personId.present ? data.personId.value : this.personId,
      reasonJson: data.reasonJson.present
          ? data.reasonJson.value
          : this.reasonJson,
      score: data.score.present ? data.score.value : this.score,
      rank: data.rank.present ? data.rank.value : this.rank,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationRow(')
          ..write('personId: $personId, ')
          ..write('reasonJson: $reasonJson, ')
          ..write('score: $score, ')
          ..write('rank: $rank')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(personId, reasonJson, score, rank);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecommendationRow &&
          other.personId == this.personId &&
          other.reasonJson == this.reasonJson &&
          other.score == this.score &&
          other.rank == this.rank);
}

class RecommendationsCompanion extends UpdateCompanion<RecommendationRow> {
  final Value<String> personId;
  final Value<String> reasonJson;
  final Value<int> score;
  final Value<int> rank;
  final Value<int> rowid;
  const RecommendationsCompanion({
    this.personId = const Value.absent(),
    this.reasonJson = const Value.absent(),
    this.score = const Value.absent(),
    this.rank = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecommendationsCompanion.insert({
    required String personId,
    this.reasonJson = const Value.absent(),
    this.score = const Value.absent(),
    required int rank,
    this.rowid = const Value.absent(),
  }) : personId = Value(personId),
       rank = Value(rank);
  static Insertable<RecommendationRow> custom({
    Expression<String>? personId,
    Expression<String>? reasonJson,
    Expression<int>? score,
    Expression<int>? rank,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (personId != null) 'person_id': personId,
      if (reasonJson != null) 'reason_json': reasonJson,
      if (score != null) 'score': score,
      if (rank != null) 'rank': rank,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecommendationsCompanion copyWith({
    Value<String>? personId,
    Value<String>? reasonJson,
    Value<int>? score,
    Value<int>? rank,
    Value<int>? rowid,
  }) {
    return RecommendationsCompanion(
      personId: personId ?? this.personId,
      reasonJson: reasonJson ?? this.reasonJson,
      score: score ?? this.score,
      rank: rank ?? this.rank,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (personId.present) {
      map['person_id'] = Variable<String>(personId.value);
    }
    if (reasonJson.present) {
      map['reason_json'] = Variable<String>(reasonJson.value);
    }
    if (score.present) {
      map['score'] = Variable<int>(score.value);
    }
    if (rank.present) {
      map['rank'] = Variable<int>(rank.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationsCompanion(')
          ..write('personId: $personId, ')
          ..write('reasonJson: $reasonJson, ')
          ..write('score: $score, ')
          ..write('rank: $rank, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MeetingsTable extends Meetings
    with TableInfo<$MeetingsTable, MeetingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MeetingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _personIdMeta = const VerificationMeta(
    'personId',
  );
  @override
  late final GeneratedColumn<String> personId = GeneratedColumn<String>(
    'person_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _directionMeta = const VerificationMeta(
    'direction',
  );
  @override
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
    'direction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMinMeta = const VerificationMeta(
    'startMin',
  );
  @override
  late final GeneratedColumn<int> startMin = GeneratedColumn<int>(
    'start_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locationIdMeta = const VerificationMeta(
    'locationId',
  );
  @override
  late final GeneratedColumn<String> locationId = GeneratedColumn<String>(
    'location_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _tableNoMeta = const VerificationMeta(
    'tableNo',
  );
  @override
  late final GeneratedColumn<int> tableNo = GeneratedColumn<int>(
    'table_no',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationMinMeta = const VerificationMeta(
    'durationMin',
  );
  @override
  late final GeneratedColumn<int> durationMin = GeneratedColumn<int>(
    'duration_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _unreadCountMeta = const VerificationMeta(
    'unreadCount',
  );
  @override
  late final GeneratedColumn<int> unreadCount = GeneratedColumn<int>(
    'unread_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pendingMeta = const VerificationMeta(
    'pending',
  );
  @override
  late final GeneratedColumn<bool> pending = GeneratedColumn<bool>(
    'pending',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    personId,
    direction,
    status,
    startMin,
    location,
    locationId,
    note,
    tableNo,
    durationMin,
    unreadCount,
    pending,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meetings';
  @override
  VerificationContext validateIntegrity(
    Insertable<MeetingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('person_id')) {
      context.handle(
        _personIdMeta,
        personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta),
      );
    } else if (isInserting) {
      context.missing(_personIdMeta);
    }
    if (data.containsKey('direction')) {
      context.handle(
        _directionMeta,
        direction.isAcceptableOrUnknown(data['direction']!, _directionMeta),
      );
    } else if (isInserting) {
      context.missing(_directionMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('start_min')) {
      context.handle(
        _startMinMeta,
        startMin.isAcceptableOrUnknown(data['start_min']!, _startMinMeta),
      );
    } else if (isInserting) {
      context.missing(_startMinMeta);
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    } else if (isInserting) {
      context.missing(_locationMeta);
    }
    if (data.containsKey('location_id')) {
      context.handle(
        _locationIdMeta,
        locationId.isAcceptableOrUnknown(data['location_id']!, _locationIdMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('table_no')) {
      context.handle(
        _tableNoMeta,
        tableNo.isAcceptableOrUnknown(data['table_no']!, _tableNoMeta),
      );
    }
    if (data.containsKey('duration_min')) {
      context.handle(
        _durationMinMeta,
        durationMin.isAcceptableOrUnknown(
          data['duration_min']!,
          _durationMinMeta,
        ),
      );
    }
    if (data.containsKey('unread_count')) {
      context.handle(
        _unreadCountMeta,
        unreadCount.isAcceptableOrUnknown(
          data['unread_count']!,
          _unreadCountMeta,
        ),
      );
    }
    if (data.containsKey('pending')) {
      context.handle(
        _pendingMeta,
        pending.isAcceptableOrUnknown(data['pending']!, _pendingMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MeetingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MeetingRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      personId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}person_id'],
      )!,
      direction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direction'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      startMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_min'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      )!,
      locationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location_id'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      tableNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}table_no'],
      ),
      durationMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_min'],
      )!,
      unreadCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unread_count'],
      )!,
      pending: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $MeetingsTable createAlias(String alias) {
    return $MeetingsTable(attachedDatabase, alias);
  }
}

class MeetingRow extends DataClass implements Insertable<MeetingRow> {
  final String id;
  final String personId;
  final String direction;
  final String status;
  final int startMin;
  final String location;
  final String? locationId;
  final String note;
  final int? tableNo;
  final int durationMin;
  final int unreadCount;
  final bool pending;
  final DateTime? updatedAt;
  const MeetingRow({
    required this.id,
    required this.personId,
    required this.direction,
    required this.status,
    required this.startMin,
    required this.location,
    this.locationId,
    required this.note,
    this.tableNo,
    required this.durationMin,
    required this.unreadCount,
    required this.pending,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['person_id'] = Variable<String>(personId);
    map['direction'] = Variable<String>(direction);
    map['status'] = Variable<String>(status);
    map['start_min'] = Variable<int>(startMin);
    map['location'] = Variable<String>(location);
    if (!nullToAbsent || locationId != null) {
      map['location_id'] = Variable<String>(locationId);
    }
    map['note'] = Variable<String>(note);
    if (!nullToAbsent || tableNo != null) {
      map['table_no'] = Variable<int>(tableNo);
    }
    map['duration_min'] = Variable<int>(durationMin);
    map['unread_count'] = Variable<int>(unreadCount);
    map['pending'] = Variable<bool>(pending);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  MeetingsCompanion toCompanion(bool nullToAbsent) {
    return MeetingsCompanion(
      id: Value(id),
      personId: Value(personId),
      direction: Value(direction),
      status: Value(status),
      startMin: Value(startMin),
      location: Value(location),
      locationId: locationId == null && nullToAbsent
          ? const Value.absent()
          : Value(locationId),
      note: Value(note),
      tableNo: tableNo == null && nullToAbsent
          ? const Value.absent()
          : Value(tableNo),
      durationMin: Value(durationMin),
      unreadCount: Value(unreadCount),
      pending: Value(pending),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory MeetingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MeetingRow(
      id: serializer.fromJson<String>(json['id']),
      personId: serializer.fromJson<String>(json['personId']),
      direction: serializer.fromJson<String>(json['direction']),
      status: serializer.fromJson<String>(json['status']),
      startMin: serializer.fromJson<int>(json['startMin']),
      location: serializer.fromJson<String>(json['location']),
      locationId: serializer.fromJson<String?>(json['locationId']),
      note: serializer.fromJson<String>(json['note']),
      tableNo: serializer.fromJson<int?>(json['tableNo']),
      durationMin: serializer.fromJson<int>(json['durationMin']),
      unreadCount: serializer.fromJson<int>(json['unreadCount']),
      pending: serializer.fromJson<bool>(json['pending']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'personId': serializer.toJson<String>(personId),
      'direction': serializer.toJson<String>(direction),
      'status': serializer.toJson<String>(status),
      'startMin': serializer.toJson<int>(startMin),
      'location': serializer.toJson<String>(location),
      'locationId': serializer.toJson<String?>(locationId),
      'note': serializer.toJson<String>(note),
      'tableNo': serializer.toJson<int?>(tableNo),
      'durationMin': serializer.toJson<int>(durationMin),
      'unreadCount': serializer.toJson<int>(unreadCount),
      'pending': serializer.toJson<bool>(pending),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  MeetingRow copyWith({
    String? id,
    String? personId,
    String? direction,
    String? status,
    int? startMin,
    String? location,
    Value<String?> locationId = const Value.absent(),
    String? note,
    Value<int?> tableNo = const Value.absent(),
    int? durationMin,
    int? unreadCount,
    bool? pending,
    Value<DateTime?> updatedAt = const Value.absent(),
  }) => MeetingRow(
    id: id ?? this.id,
    personId: personId ?? this.personId,
    direction: direction ?? this.direction,
    status: status ?? this.status,
    startMin: startMin ?? this.startMin,
    location: location ?? this.location,
    locationId: locationId.present ? locationId.value : this.locationId,
    note: note ?? this.note,
    tableNo: tableNo.present ? tableNo.value : this.tableNo,
    durationMin: durationMin ?? this.durationMin,
    unreadCount: unreadCount ?? this.unreadCount,
    pending: pending ?? this.pending,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  MeetingRow copyWithCompanion(MeetingsCompanion data) {
    return MeetingRow(
      id: data.id.present ? data.id.value : this.id,
      personId: data.personId.present ? data.personId.value : this.personId,
      direction: data.direction.present ? data.direction.value : this.direction,
      status: data.status.present ? data.status.value : this.status,
      startMin: data.startMin.present ? data.startMin.value : this.startMin,
      location: data.location.present ? data.location.value : this.location,
      locationId: data.locationId.present
          ? data.locationId.value
          : this.locationId,
      note: data.note.present ? data.note.value : this.note,
      tableNo: data.tableNo.present ? data.tableNo.value : this.tableNo,
      durationMin: data.durationMin.present
          ? data.durationMin.value
          : this.durationMin,
      unreadCount: data.unreadCount.present
          ? data.unreadCount.value
          : this.unreadCount,
      pending: data.pending.present ? data.pending.value : this.pending,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MeetingRow(')
          ..write('id: $id, ')
          ..write('personId: $personId, ')
          ..write('direction: $direction, ')
          ..write('status: $status, ')
          ..write('startMin: $startMin, ')
          ..write('location: $location, ')
          ..write('locationId: $locationId, ')
          ..write('note: $note, ')
          ..write('tableNo: $tableNo, ')
          ..write('durationMin: $durationMin, ')
          ..write('unreadCount: $unreadCount, ')
          ..write('pending: $pending, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    personId,
    direction,
    status,
    startMin,
    location,
    locationId,
    note,
    tableNo,
    durationMin,
    unreadCount,
    pending,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MeetingRow &&
          other.id == this.id &&
          other.personId == this.personId &&
          other.direction == this.direction &&
          other.status == this.status &&
          other.startMin == this.startMin &&
          other.location == this.location &&
          other.locationId == this.locationId &&
          other.note == this.note &&
          other.tableNo == this.tableNo &&
          other.durationMin == this.durationMin &&
          other.unreadCount == this.unreadCount &&
          other.pending == this.pending &&
          other.updatedAt == this.updatedAt);
}

class MeetingsCompanion extends UpdateCompanion<MeetingRow> {
  final Value<String> id;
  final Value<String> personId;
  final Value<String> direction;
  final Value<String> status;
  final Value<int> startMin;
  final Value<String> location;
  final Value<String?> locationId;
  final Value<String> note;
  final Value<int?> tableNo;
  final Value<int> durationMin;
  final Value<int> unreadCount;
  final Value<bool> pending;
  final Value<DateTime?> updatedAt;
  final Value<int> rowid;
  const MeetingsCompanion({
    this.id = const Value.absent(),
    this.personId = const Value.absent(),
    this.direction = const Value.absent(),
    this.status = const Value.absent(),
    this.startMin = const Value.absent(),
    this.location = const Value.absent(),
    this.locationId = const Value.absent(),
    this.note = const Value.absent(),
    this.tableNo = const Value.absent(),
    this.durationMin = const Value.absent(),
    this.unreadCount = const Value.absent(),
    this.pending = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MeetingsCompanion.insert({
    required String id,
    required String personId,
    required String direction,
    required String status,
    required int startMin,
    required String location,
    this.locationId = const Value.absent(),
    this.note = const Value.absent(),
    this.tableNo = const Value.absent(),
    this.durationMin = const Value.absent(),
    this.unreadCount = const Value.absent(),
    this.pending = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       personId = Value(personId),
       direction = Value(direction),
       status = Value(status),
       startMin = Value(startMin),
       location = Value(location);
  static Insertable<MeetingRow> custom({
    Expression<String>? id,
    Expression<String>? personId,
    Expression<String>? direction,
    Expression<String>? status,
    Expression<int>? startMin,
    Expression<String>? location,
    Expression<String>? locationId,
    Expression<String>? note,
    Expression<int>? tableNo,
    Expression<int>? durationMin,
    Expression<int>? unreadCount,
    Expression<bool>? pending,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (personId != null) 'person_id': personId,
      if (direction != null) 'direction': direction,
      if (status != null) 'status': status,
      if (startMin != null) 'start_min': startMin,
      if (location != null) 'location': location,
      if (locationId != null) 'location_id': locationId,
      if (note != null) 'note': note,
      if (tableNo != null) 'table_no': tableNo,
      if (durationMin != null) 'duration_min': durationMin,
      if (unreadCount != null) 'unread_count': unreadCount,
      if (pending != null) 'pending': pending,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MeetingsCompanion copyWith({
    Value<String>? id,
    Value<String>? personId,
    Value<String>? direction,
    Value<String>? status,
    Value<int>? startMin,
    Value<String>? location,
    Value<String?>? locationId,
    Value<String>? note,
    Value<int?>? tableNo,
    Value<int>? durationMin,
    Value<int>? unreadCount,
    Value<bool>? pending,
    Value<DateTime?>? updatedAt,
    Value<int>? rowid,
  }) {
    return MeetingsCompanion(
      id: id ?? this.id,
      personId: personId ?? this.personId,
      direction: direction ?? this.direction,
      status: status ?? this.status,
      startMin: startMin ?? this.startMin,
      location: location ?? this.location,
      locationId: locationId ?? this.locationId,
      note: note ?? this.note,
      tableNo: tableNo ?? this.tableNo,
      durationMin: durationMin ?? this.durationMin,
      unreadCount: unreadCount ?? this.unreadCount,
      pending: pending ?? this.pending,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<String>(personId.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startMin.present) {
      map['start_min'] = Variable<int>(startMin.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (locationId.present) {
      map['location_id'] = Variable<String>(locationId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (tableNo.present) {
      map['table_no'] = Variable<int>(tableNo.value);
    }
    if (durationMin.present) {
      map['duration_min'] = Variable<int>(durationMin.value);
    }
    if (unreadCount.present) {
      map['unread_count'] = Variable<int>(unreadCount.value);
    }
    if (pending.present) {
      map['pending'] = Variable<bool>(pending.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MeetingsCompanion(')
          ..write('id: $id, ')
          ..write('personId: $personId, ')
          ..write('direction: $direction, ')
          ..write('status: $status, ')
          ..write('startMin: $startMin, ')
          ..write('location: $location, ')
          ..write('locationId: $locationId, ')
          ..write('note: $note, ')
          ..write('tableNo: $tableNo, ')
          ..write('durationMin: $durationMin, ')
          ..write('unreadCount: $unreadCount, ')
          ..write('pending: $pending, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChatMessagesTable extends ChatMessages
    with TableInfo<$ChatMessagesTable, ChatMessageRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatMessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _meetingIdMeta = const VerificationMeta(
    'meetingId',
  );
  @override
  late final GeneratedColumn<String> meetingId = GeneratedColumn<String>(
    'meeting_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromMeMeta = const VerificationMeta('fromMe');
  @override
  late final GeneratedColumn<bool> fromMe = GeneratedColumn<bool>(
    'from_me',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("from_me" IN (0, 1))',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('text'),
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sentAtMeta = const VerificationMeta('sentAt');
  @override
  late final GeneratedColumn<DateTime> sentAt = GeneratedColumn<DateTime>(
    'sent_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readAtMeta = const VerificationMeta('readAt');
  @override
  late final GeneratedColumn<DateTime> readAt = GeneratedColumn<DateTime>(
    'read_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendingMeta = const VerificationMeta(
    'pending',
  );
  @override
  late final GeneratedColumn<bool> pending = GeneratedColumn<bool>(
    'pending',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    meetingId,
    fromMe,
    kind,
    body,
    sentAt,
    readAt,
    pending,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chat_messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChatMessageRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('meeting_id')) {
      context.handle(
        _meetingIdMeta,
        meetingId.isAcceptableOrUnknown(data['meeting_id']!, _meetingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_meetingIdMeta);
    }
    if (data.containsKey('from_me')) {
      context.handle(
        _fromMeMeta,
        fromMe.isAcceptableOrUnknown(data['from_me']!, _fromMeMeta),
      );
    } else if (isInserting) {
      context.missing(_fromMeMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('sent_at')) {
      context.handle(
        _sentAtMeta,
        sentAt.isAcceptableOrUnknown(data['sent_at']!, _sentAtMeta),
      );
    } else if (isInserting) {
      context.missing(_sentAtMeta);
    }
    if (data.containsKey('read_at')) {
      context.handle(
        _readAtMeta,
        readAt.isAcceptableOrUnknown(data['read_at']!, _readAtMeta),
      );
    }
    if (data.containsKey('pending')) {
      context.handle(
        _pendingMeta,
        pending.isAcceptableOrUnknown(data['pending']!, _pendingMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChatMessageRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatMessageRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      meetingId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meeting_id'],
      )!,
      fromMe: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}from_me'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      sentAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}sent_at'],
      )!,
      readAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}read_at'],
      ),
      pending: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending'],
      )!,
    );
  }

  @override
  $ChatMessagesTable createAlias(String alias) {
    return $ChatMessagesTable(attachedDatabase, alias);
  }
}

class ChatMessageRow extends DataClass implements Insertable<ChatMessageRow> {
  final String id;
  final String meetingId;
  final bool fromMe;
  final String kind;
  final String body;
  final DateTime sentAt;
  final DateTime? readAt;
  final bool pending;
  const ChatMessageRow({
    required this.id,
    required this.meetingId,
    required this.fromMe,
    required this.kind,
    required this.body,
    required this.sentAt,
    this.readAt,
    required this.pending,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['meeting_id'] = Variable<String>(meetingId);
    map['from_me'] = Variable<bool>(fromMe);
    map['kind'] = Variable<String>(kind);
    map['body'] = Variable<String>(body);
    map['sent_at'] = Variable<DateTime>(sentAt);
    if (!nullToAbsent || readAt != null) {
      map['read_at'] = Variable<DateTime>(readAt);
    }
    map['pending'] = Variable<bool>(pending);
    return map;
  }

  ChatMessagesCompanion toCompanion(bool nullToAbsent) {
    return ChatMessagesCompanion(
      id: Value(id),
      meetingId: Value(meetingId),
      fromMe: Value(fromMe),
      kind: Value(kind),
      body: Value(body),
      sentAt: Value(sentAt),
      readAt: readAt == null && nullToAbsent
          ? const Value.absent()
          : Value(readAt),
      pending: Value(pending),
    );
  }

  factory ChatMessageRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatMessageRow(
      id: serializer.fromJson<String>(json['id']),
      meetingId: serializer.fromJson<String>(json['meetingId']),
      fromMe: serializer.fromJson<bool>(json['fromMe']),
      kind: serializer.fromJson<String>(json['kind']),
      body: serializer.fromJson<String>(json['body']),
      sentAt: serializer.fromJson<DateTime>(json['sentAt']),
      readAt: serializer.fromJson<DateTime?>(json['readAt']),
      pending: serializer.fromJson<bool>(json['pending']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'meetingId': serializer.toJson<String>(meetingId),
      'fromMe': serializer.toJson<bool>(fromMe),
      'kind': serializer.toJson<String>(kind),
      'body': serializer.toJson<String>(body),
      'sentAt': serializer.toJson<DateTime>(sentAt),
      'readAt': serializer.toJson<DateTime?>(readAt),
      'pending': serializer.toJson<bool>(pending),
    };
  }

  ChatMessageRow copyWith({
    String? id,
    String? meetingId,
    bool? fromMe,
    String? kind,
    String? body,
    DateTime? sentAt,
    Value<DateTime?> readAt = const Value.absent(),
    bool? pending,
  }) => ChatMessageRow(
    id: id ?? this.id,
    meetingId: meetingId ?? this.meetingId,
    fromMe: fromMe ?? this.fromMe,
    kind: kind ?? this.kind,
    body: body ?? this.body,
    sentAt: sentAt ?? this.sentAt,
    readAt: readAt.present ? readAt.value : this.readAt,
    pending: pending ?? this.pending,
  );
  ChatMessageRow copyWithCompanion(ChatMessagesCompanion data) {
    return ChatMessageRow(
      id: data.id.present ? data.id.value : this.id,
      meetingId: data.meetingId.present ? data.meetingId.value : this.meetingId,
      fromMe: data.fromMe.present ? data.fromMe.value : this.fromMe,
      kind: data.kind.present ? data.kind.value : this.kind,
      body: data.body.present ? data.body.value : this.body,
      sentAt: data.sentAt.present ? data.sentAt.value : this.sentAt,
      readAt: data.readAt.present ? data.readAt.value : this.readAt,
      pending: data.pending.present ? data.pending.value : this.pending,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatMessageRow(')
          ..write('id: $id, ')
          ..write('meetingId: $meetingId, ')
          ..write('fromMe: $fromMe, ')
          ..write('kind: $kind, ')
          ..write('body: $body, ')
          ..write('sentAt: $sentAt, ')
          ..write('readAt: $readAt, ')
          ..write('pending: $pending')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, meetingId, fromMe, kind, body, sentAt, readAt, pending);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatMessageRow &&
          other.id == this.id &&
          other.meetingId == this.meetingId &&
          other.fromMe == this.fromMe &&
          other.kind == this.kind &&
          other.body == this.body &&
          other.sentAt == this.sentAt &&
          other.readAt == this.readAt &&
          other.pending == this.pending);
}

class ChatMessagesCompanion extends UpdateCompanion<ChatMessageRow> {
  final Value<String> id;
  final Value<String> meetingId;
  final Value<bool> fromMe;
  final Value<String> kind;
  final Value<String> body;
  final Value<DateTime> sentAt;
  final Value<DateTime?> readAt;
  final Value<bool> pending;
  final Value<int> rowid;
  const ChatMessagesCompanion({
    this.id = const Value.absent(),
    this.meetingId = const Value.absent(),
    this.fromMe = const Value.absent(),
    this.kind = const Value.absent(),
    this.body = const Value.absent(),
    this.sentAt = const Value.absent(),
    this.readAt = const Value.absent(),
    this.pending = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChatMessagesCompanion.insert({
    required String id,
    required String meetingId,
    required bool fromMe,
    this.kind = const Value.absent(),
    required String body,
    required DateTime sentAt,
    this.readAt = const Value.absent(),
    this.pending = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       meetingId = Value(meetingId),
       fromMe = Value(fromMe),
       body = Value(body),
       sentAt = Value(sentAt);
  static Insertable<ChatMessageRow> custom({
    Expression<String>? id,
    Expression<String>? meetingId,
    Expression<bool>? fromMe,
    Expression<String>? kind,
    Expression<String>? body,
    Expression<DateTime>? sentAt,
    Expression<DateTime>? readAt,
    Expression<bool>? pending,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (meetingId != null) 'meeting_id': meetingId,
      if (fromMe != null) 'from_me': fromMe,
      if (kind != null) 'kind': kind,
      if (body != null) 'body': body,
      if (sentAt != null) 'sent_at': sentAt,
      if (readAt != null) 'read_at': readAt,
      if (pending != null) 'pending': pending,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChatMessagesCompanion copyWith({
    Value<String>? id,
    Value<String>? meetingId,
    Value<bool>? fromMe,
    Value<String>? kind,
    Value<String>? body,
    Value<DateTime>? sentAt,
    Value<DateTime?>? readAt,
    Value<bool>? pending,
    Value<int>? rowid,
  }) {
    return ChatMessagesCompanion(
      id: id ?? this.id,
      meetingId: meetingId ?? this.meetingId,
      fromMe: fromMe ?? this.fromMe,
      kind: kind ?? this.kind,
      body: body ?? this.body,
      sentAt: sentAt ?? this.sentAt,
      readAt: readAt ?? this.readAt,
      pending: pending ?? this.pending,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (meetingId.present) {
      map['meeting_id'] = Variable<String>(meetingId.value);
    }
    if (fromMe.present) {
      map['from_me'] = Variable<bool>(fromMe.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (sentAt.present) {
      map['sent_at'] = Variable<DateTime>(sentAt.value);
    }
    if (readAt.present) {
      map['read_at'] = Variable<DateTime>(readAt.value);
    }
    if (pending.present) {
      map['pending'] = Variable<bool>(pending.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatMessagesCompanion(')
          ..write('id: $id, ')
          ..write('meetingId: $meetingId, ')
          ..write('fromMe: $fromMe, ')
          ..write('kind: $kind, ')
          ..write('body: $body, ')
          ..write('sentAt: $sentAt, ')
          ..write('readAt: $readAt, ')
          ..write('pending: $pending, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InboxItemsTable extends InboxItems
    with TableInfo<$InboxItemsTable, InboxItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InboxItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atLabelMeta = const VerificationMeta(
    'atLabel',
  );
  @override
  late final GeneratedColumn<String> atLabel = GeneratedColumn<String>(
    'at_label',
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readMeta = const VerificationMeta('read');
  @override
  late final GeneratedColumn<bool> read = GeneratedColumn<bool>(
    'read',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("read" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _personIdMeta = const VerificationMeta(
    'personId',
  );
  @override
  late final GeneratedColumn<String> personId = GeneratedColumn<String>(
    'person_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sponsorMeta = const VerificationMeta(
    'sponsor',
  );
  @override
  late final GeneratedColumn<String> sponsor = GeneratedColumn<String>(
    'sponsor',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deepLinkMeta = const VerificationMeta(
    'deepLink',
  );
  @override
  late final GeneratedColumn<String> deepLink = GeneratedColumn<String>(
    'deep_link',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pushIdMeta = const VerificationMeta('pushId');
  @override
  late final GeneratedColumn<String> pushId = GeneratedColumn<String>(
    'push_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    title,
    body,
    atLabel,
    createdAt,
    read,
    sessionId,
    personId,
    sponsor,
    deepLink,
    pushId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inbox_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<InboxItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('at_label')) {
      context.handle(
        _atLabelMeta,
        atLabel.isAcceptableOrUnknown(data['at_label']!, _atLabelMeta),
      );
    } else if (isInserting) {
      context.missing(_atLabelMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('read')) {
      context.handle(
        _readMeta,
        read.isAcceptableOrUnknown(data['read']!, _readMeta),
      );
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    }
    if (data.containsKey('person_id')) {
      context.handle(
        _personIdMeta,
        personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta),
      );
    }
    if (data.containsKey('sponsor')) {
      context.handle(
        _sponsorMeta,
        sponsor.isAcceptableOrUnknown(data['sponsor']!, _sponsorMeta),
      );
    }
    if (data.containsKey('deep_link')) {
      context.handle(
        _deepLinkMeta,
        deepLink.isAcceptableOrUnknown(data['deep_link']!, _deepLinkMeta),
      );
    }
    if (data.containsKey('push_id')) {
      context.handle(
        _pushIdMeta,
        pushId.isAcceptableOrUnknown(data['push_id']!, _pushIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InboxItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InboxItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      atLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}at_label'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      read: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}read'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      ),
      personId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}person_id'],
      ),
      sponsor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sponsor'],
      ),
      deepLink: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deep_link'],
      ),
      pushId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}push_id'],
      ),
    );
  }

  @override
  $InboxItemsTable createAlias(String alias) {
    return $InboxItemsTable(attachedDatabase, alias);
  }
}

class InboxItemRow extends DataClass implements Insertable<InboxItemRow> {
  final String id;
  final String kind;
  final String title;
  final String body;
  final String atLabel;
  final DateTime createdAt;
  final bool read;
  final String? sessionId;
  final String? personId;
  final String? sponsor;
  final String? deepLink;
  final String? pushId;
  const InboxItemRow({
    required this.id,
    required this.kind,
    required this.title,
    required this.body,
    required this.atLabel,
    required this.createdAt,
    required this.read,
    this.sessionId,
    this.personId,
    this.sponsor,
    this.deepLink,
    this.pushId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['at_label'] = Variable<String>(atLabel);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['read'] = Variable<bool>(read);
    if (!nullToAbsent || sessionId != null) {
      map['session_id'] = Variable<String>(sessionId);
    }
    if (!nullToAbsent || personId != null) {
      map['person_id'] = Variable<String>(personId);
    }
    if (!nullToAbsent || sponsor != null) {
      map['sponsor'] = Variable<String>(sponsor);
    }
    if (!nullToAbsent || deepLink != null) {
      map['deep_link'] = Variable<String>(deepLink);
    }
    if (!nullToAbsent || pushId != null) {
      map['push_id'] = Variable<String>(pushId);
    }
    return map;
  }

  InboxItemsCompanion toCompanion(bool nullToAbsent) {
    return InboxItemsCompanion(
      id: Value(id),
      kind: Value(kind),
      title: Value(title),
      body: Value(body),
      atLabel: Value(atLabel),
      createdAt: Value(createdAt),
      read: Value(read),
      sessionId: sessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(sessionId),
      personId: personId == null && nullToAbsent
          ? const Value.absent()
          : Value(personId),
      sponsor: sponsor == null && nullToAbsent
          ? const Value.absent()
          : Value(sponsor),
      deepLink: deepLink == null && nullToAbsent
          ? const Value.absent()
          : Value(deepLink),
      pushId: pushId == null && nullToAbsent
          ? const Value.absent()
          : Value(pushId),
    );
  }

  factory InboxItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InboxItemRow(
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      atLabel: serializer.fromJson<String>(json['atLabel']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      read: serializer.fromJson<bool>(json['read']),
      sessionId: serializer.fromJson<String?>(json['sessionId']),
      personId: serializer.fromJson<String?>(json['personId']),
      sponsor: serializer.fromJson<String?>(json['sponsor']),
      deepLink: serializer.fromJson<String?>(json['deepLink']),
      pushId: serializer.fromJson<String?>(json['pushId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'atLabel': serializer.toJson<String>(atLabel),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'read': serializer.toJson<bool>(read),
      'sessionId': serializer.toJson<String?>(sessionId),
      'personId': serializer.toJson<String?>(personId),
      'sponsor': serializer.toJson<String?>(sponsor),
      'deepLink': serializer.toJson<String?>(deepLink),
      'pushId': serializer.toJson<String?>(pushId),
    };
  }

  InboxItemRow copyWith({
    String? id,
    String? kind,
    String? title,
    String? body,
    String? atLabel,
    DateTime? createdAt,
    bool? read,
    Value<String?> sessionId = const Value.absent(),
    Value<String?> personId = const Value.absent(),
    Value<String?> sponsor = const Value.absent(),
    Value<String?> deepLink = const Value.absent(),
    Value<String?> pushId = const Value.absent(),
  }) => InboxItemRow(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    title: title ?? this.title,
    body: body ?? this.body,
    atLabel: atLabel ?? this.atLabel,
    createdAt: createdAt ?? this.createdAt,
    read: read ?? this.read,
    sessionId: sessionId.present ? sessionId.value : this.sessionId,
    personId: personId.present ? personId.value : this.personId,
    sponsor: sponsor.present ? sponsor.value : this.sponsor,
    deepLink: deepLink.present ? deepLink.value : this.deepLink,
    pushId: pushId.present ? pushId.value : this.pushId,
  );
  InboxItemRow copyWithCompanion(InboxItemsCompanion data) {
    return InboxItemRow(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      atLabel: data.atLabel.present ? data.atLabel.value : this.atLabel,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      read: data.read.present ? data.read.value : this.read,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      personId: data.personId.present ? data.personId.value : this.personId,
      sponsor: data.sponsor.present ? data.sponsor.value : this.sponsor,
      deepLink: data.deepLink.present ? data.deepLink.value : this.deepLink,
      pushId: data.pushId.present ? data.pushId.value : this.pushId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InboxItemRow(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('atLabel: $atLabel, ')
          ..write('createdAt: $createdAt, ')
          ..write('read: $read, ')
          ..write('sessionId: $sessionId, ')
          ..write('personId: $personId, ')
          ..write('sponsor: $sponsor, ')
          ..write('deepLink: $deepLink, ')
          ..write('pushId: $pushId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    title,
    body,
    atLabel,
    createdAt,
    read,
    sessionId,
    personId,
    sponsor,
    deepLink,
    pushId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InboxItemRow &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.title == this.title &&
          other.body == this.body &&
          other.atLabel == this.atLabel &&
          other.createdAt == this.createdAt &&
          other.read == this.read &&
          other.sessionId == this.sessionId &&
          other.personId == this.personId &&
          other.sponsor == this.sponsor &&
          other.deepLink == this.deepLink &&
          other.pushId == this.pushId);
}

class InboxItemsCompanion extends UpdateCompanion<InboxItemRow> {
  final Value<String> id;
  final Value<String> kind;
  final Value<String> title;
  final Value<String> body;
  final Value<String> atLabel;
  final Value<DateTime> createdAt;
  final Value<bool> read;
  final Value<String?> sessionId;
  final Value<String?> personId;
  final Value<String?> sponsor;
  final Value<String?> deepLink;
  final Value<String?> pushId;
  final Value<int> rowid;
  const InboxItemsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.atLabel = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.read = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.personId = const Value.absent(),
    this.sponsor = const Value.absent(),
    this.deepLink = const Value.absent(),
    this.pushId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InboxItemsCompanion.insert({
    required String id,
    required String kind,
    required String title,
    required String body,
    required String atLabel,
    required DateTime createdAt,
    this.read = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.personId = const Value.absent(),
    this.sponsor = const Value.absent(),
    this.deepLink = const Value.absent(),
    this.pushId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       title = Value(title),
       body = Value(body),
       atLabel = Value(atLabel),
       createdAt = Value(createdAt);
  static Insertable<InboxItemRow> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? atLabel,
    Expression<DateTime>? createdAt,
    Expression<bool>? read,
    Expression<String>? sessionId,
    Expression<String>? personId,
    Expression<String>? sponsor,
    Expression<String>? deepLink,
    Expression<String>? pushId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (atLabel != null) 'at_label': atLabel,
      if (createdAt != null) 'created_at': createdAt,
      if (read != null) 'read': read,
      if (sessionId != null) 'session_id': sessionId,
      if (personId != null) 'person_id': personId,
      if (sponsor != null) 'sponsor': sponsor,
      if (deepLink != null) 'deep_link': deepLink,
      if (pushId != null) 'push_id': pushId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InboxItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? kind,
    Value<String>? title,
    Value<String>? body,
    Value<String>? atLabel,
    Value<DateTime>? createdAt,
    Value<bool>? read,
    Value<String?>? sessionId,
    Value<String?>? personId,
    Value<String?>? sponsor,
    Value<String?>? deepLink,
    Value<String?>? pushId,
    Value<int>? rowid,
  }) {
    return InboxItemsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      body: body ?? this.body,
      atLabel: atLabel ?? this.atLabel,
      createdAt: createdAt ?? this.createdAt,
      read: read ?? this.read,
      sessionId: sessionId ?? this.sessionId,
      personId: personId ?? this.personId,
      sponsor: sponsor ?? this.sponsor,
      deepLink: deepLink ?? this.deepLink,
      pushId: pushId ?? this.pushId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (atLabel.present) {
      map['at_label'] = Variable<String>(atLabel.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (read.present) {
      map['read'] = Variable<bool>(read.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<String>(personId.value);
    }
    if (sponsor.present) {
      map['sponsor'] = Variable<String>(sponsor.value);
    }
    if (deepLink.present) {
      map['deep_link'] = Variable<String>(deepLink.value);
    }
    if (pushId.present) {
      map['push_id'] = Variable<String>(pushId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InboxItemsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('atLabel: $atLabel, ')
          ..write('createdAt: $createdAt, ')
          ..write('read: $read, ')
          ..write('sessionId: $sessionId, ')
          ..write('personId: $personId, ')
          ..write('sponsor: $sponsor, ')
          ..write('deepLink: $deepLink, ')
          ..write('pushId: $pushId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RatingsTable extends Ratings with TableInfo<$RatingsTable, RatingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RatingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _starsMeta = const VerificationMeta('stars');
  @override
  late final GeneratedColumn<int> stars = GeneratedColumn<int>(
    'stars',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _feedbackMeta = const VerificationMeta(
    'feedback',
  );
  @override
  late final GeneratedColumn<String> feedback = GeneratedColumn<String>(
    'feedback',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _anonymousMeta = const VerificationMeta(
    'anonymous',
  );
  @override
  late final GeneratedColumn<bool> anonymous = GeneratedColumn<bool>(
    'anonymous',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("anonymous" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _pendingMeta = const VerificationMeta(
    'pending',
  );
  @override
  late final GeneratedColumn<bool> pending = GeneratedColumn<bool>(
    'pending',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    sessionId,
    stars,
    tagsJson,
    feedback,
    anonymous,
    pending,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ratings';
  @override
  VerificationContext validateIntegrity(
    Insertable<RatingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('stars')) {
      context.handle(
        _starsMeta,
        stars.isAcceptableOrUnknown(data['stars']!, _starsMeta),
      );
    } else if (isInserting) {
      context.missing(_starsMeta);
    }
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    }
    if (data.containsKey('feedback')) {
      context.handle(
        _feedbackMeta,
        feedback.isAcceptableOrUnknown(data['feedback']!, _feedbackMeta),
      );
    }
    if (data.containsKey('anonymous')) {
      context.handle(
        _anonymousMeta,
        anonymous.isAcceptableOrUnknown(data['anonymous']!, _anonymousMeta),
      );
    }
    if (data.containsKey('pending')) {
      context.handle(
        _pendingMeta,
        pending.isAcceptableOrUnknown(data['pending']!, _pendingMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sessionId};
  @override
  RatingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RatingRow(
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      stars: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stars'],
      )!,
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      )!,
      feedback: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feedback'],
      )!,
      anonymous: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}anonymous'],
      )!,
      pending: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending'],
      )!,
    );
  }

  @override
  $RatingsTable createAlias(String alias) {
    return $RatingsTable(attachedDatabase, alias);
  }
}

class RatingRow extends DataClass implements Insertable<RatingRow> {
  final String sessionId;
  final int stars;
  final String tagsJson;
  final String feedback;
  final bool anonymous;
  final bool pending;
  const RatingRow({
    required this.sessionId,
    required this.stars,
    required this.tagsJson,
    required this.feedback,
    required this.anonymous,
    required this.pending,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['session_id'] = Variable<String>(sessionId);
    map['stars'] = Variable<int>(stars);
    map['tags_json'] = Variable<String>(tagsJson);
    map['feedback'] = Variable<String>(feedback);
    map['anonymous'] = Variable<bool>(anonymous);
    map['pending'] = Variable<bool>(pending);
    return map;
  }

  RatingsCompanion toCompanion(bool nullToAbsent) {
    return RatingsCompanion(
      sessionId: Value(sessionId),
      stars: Value(stars),
      tagsJson: Value(tagsJson),
      feedback: Value(feedback),
      anonymous: Value(anonymous),
      pending: Value(pending),
    );
  }

  factory RatingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RatingRow(
      sessionId: serializer.fromJson<String>(json['sessionId']),
      stars: serializer.fromJson<int>(json['stars']),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
      feedback: serializer.fromJson<String>(json['feedback']),
      anonymous: serializer.fromJson<bool>(json['anonymous']),
      pending: serializer.fromJson<bool>(json['pending']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sessionId': serializer.toJson<String>(sessionId),
      'stars': serializer.toJson<int>(stars),
      'tagsJson': serializer.toJson<String>(tagsJson),
      'feedback': serializer.toJson<String>(feedback),
      'anonymous': serializer.toJson<bool>(anonymous),
      'pending': serializer.toJson<bool>(pending),
    };
  }

  RatingRow copyWith({
    String? sessionId,
    int? stars,
    String? tagsJson,
    String? feedback,
    bool? anonymous,
    bool? pending,
  }) => RatingRow(
    sessionId: sessionId ?? this.sessionId,
    stars: stars ?? this.stars,
    tagsJson: tagsJson ?? this.tagsJson,
    feedback: feedback ?? this.feedback,
    anonymous: anonymous ?? this.anonymous,
    pending: pending ?? this.pending,
  );
  RatingRow copyWithCompanion(RatingsCompanion data) {
    return RatingRow(
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      stars: data.stars.present ? data.stars.value : this.stars,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      feedback: data.feedback.present ? data.feedback.value : this.feedback,
      anonymous: data.anonymous.present ? data.anonymous.value : this.anonymous,
      pending: data.pending.present ? data.pending.value : this.pending,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RatingRow(')
          ..write('sessionId: $sessionId, ')
          ..write('stars: $stars, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('feedback: $feedback, ')
          ..write('anonymous: $anonymous, ')
          ..write('pending: $pending')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(sessionId, stars, tagsJson, feedback, anonymous, pending);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RatingRow &&
          other.sessionId == this.sessionId &&
          other.stars == this.stars &&
          other.tagsJson == this.tagsJson &&
          other.feedback == this.feedback &&
          other.anonymous == this.anonymous &&
          other.pending == this.pending);
}

class RatingsCompanion extends UpdateCompanion<RatingRow> {
  final Value<String> sessionId;
  final Value<int> stars;
  final Value<String> tagsJson;
  final Value<String> feedback;
  final Value<bool> anonymous;
  final Value<bool> pending;
  final Value<int> rowid;
  const RatingsCompanion({
    this.sessionId = const Value.absent(),
    this.stars = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.feedback = const Value.absent(),
    this.anonymous = const Value.absent(),
    this.pending = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RatingsCompanion.insert({
    required String sessionId,
    required int stars,
    this.tagsJson = const Value.absent(),
    this.feedback = const Value.absent(),
    this.anonymous = const Value.absent(),
    this.pending = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : sessionId = Value(sessionId),
       stars = Value(stars);
  static Insertable<RatingRow> custom({
    Expression<String>? sessionId,
    Expression<int>? stars,
    Expression<String>? tagsJson,
    Expression<String>? feedback,
    Expression<bool>? anonymous,
    Expression<bool>? pending,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sessionId != null) 'session_id': sessionId,
      if (stars != null) 'stars': stars,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (feedback != null) 'feedback': feedback,
      if (anonymous != null) 'anonymous': anonymous,
      if (pending != null) 'pending': pending,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RatingsCompanion copyWith({
    Value<String>? sessionId,
    Value<int>? stars,
    Value<String>? tagsJson,
    Value<String>? feedback,
    Value<bool>? anonymous,
    Value<bool>? pending,
    Value<int>? rowid,
  }) {
    return RatingsCompanion(
      sessionId: sessionId ?? this.sessionId,
      stars: stars ?? this.stars,
      tagsJson: tagsJson ?? this.tagsJson,
      feedback: feedback ?? this.feedback,
      anonymous: anonymous ?? this.anonymous,
      pending: pending ?? this.pending,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (stars.present) {
      map['stars'] = Variable<int>(stars.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (feedback.present) {
      map['feedback'] = Variable<String>(feedback.value);
    }
    if (anonymous.present) {
      map['anonymous'] = Variable<bool>(anonymous.value);
    }
    if (pending.present) {
      map['pending'] = Variable<bool>(pending.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RatingsCompanion(')
          ..write('sessionId: $sessionId, ')
          ..write('stars: $stars, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('feedback: $feedback, ')
          ..write('anonymous: $anonymous, ')
          ..write('pending: $pending, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ContactsTable extends Contacts
    with TableInfo<$ContactsTable, ContactRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContactsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _personIdMeta = const VerificationMeta(
    'personId',
  );
  @override
  late final GeneratedColumn<String> personId = GeneratedColumn<String>(
    'person_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _metAtMeta = const VerificationMeta('metAt');
  @override
  late final GeneratedColumn<DateTime> metAt = GeneratedColumn<DateTime>(
    'met_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('scan'),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendingMeta = const VerificationMeta(
    'pending',
  );
  @override
  late final GeneratedColumn<bool> pending = GeneratedColumn<bool>(
    'pending',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    personId,
    metAt,
    source,
    note,
    pending,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contacts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContactRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('person_id')) {
      context.handle(
        _personIdMeta,
        personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta),
      );
    } else if (isInserting) {
      context.missing(_personIdMeta);
    }
    if (data.containsKey('met_at')) {
      context.handle(
        _metAtMeta,
        metAt.isAcceptableOrUnknown(data['met_at']!, _metAtMeta),
      );
    } else if (isInserting) {
      context.missing(_metAtMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('pending')) {
      context.handle(
        _pendingMeta,
        pending.isAcceptableOrUnknown(data['pending']!, _pendingMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {personId};
  @override
  ContactRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContactRow(
      personId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}person_id'],
      )!,
      metAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}met_at'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      pending: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending'],
      )!,
    );
  }

  @override
  $ContactsTable createAlias(String alias) {
    return $ContactsTable(attachedDatabase, alias);
  }
}

class ContactRow extends DataClass implements Insertable<ContactRow> {
  final String personId;
  final DateTime metAt;
  final String source;
  final String? note;
  final bool pending;
  const ContactRow({
    required this.personId,
    required this.metAt,
    required this.source,
    this.note,
    required this.pending,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['person_id'] = Variable<String>(personId);
    map['met_at'] = Variable<DateTime>(metAt);
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['pending'] = Variable<bool>(pending);
    return map;
  }

  ContactsCompanion toCompanion(bool nullToAbsent) {
    return ContactsCompanion(
      personId: Value(personId),
      metAt: Value(metAt),
      source: Value(source),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      pending: Value(pending),
    );
  }

  factory ContactRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContactRow(
      personId: serializer.fromJson<String>(json['personId']),
      metAt: serializer.fromJson<DateTime>(json['metAt']),
      source: serializer.fromJson<String>(json['source']),
      note: serializer.fromJson<String?>(json['note']),
      pending: serializer.fromJson<bool>(json['pending']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'personId': serializer.toJson<String>(personId),
      'metAt': serializer.toJson<DateTime>(metAt),
      'source': serializer.toJson<String>(source),
      'note': serializer.toJson<String?>(note),
      'pending': serializer.toJson<bool>(pending),
    };
  }

  ContactRow copyWith({
    String? personId,
    DateTime? metAt,
    String? source,
    Value<String?> note = const Value.absent(),
    bool? pending,
  }) => ContactRow(
    personId: personId ?? this.personId,
    metAt: metAt ?? this.metAt,
    source: source ?? this.source,
    note: note.present ? note.value : this.note,
    pending: pending ?? this.pending,
  );
  ContactRow copyWithCompanion(ContactsCompanion data) {
    return ContactRow(
      personId: data.personId.present ? data.personId.value : this.personId,
      metAt: data.metAt.present ? data.metAt.value : this.metAt,
      source: data.source.present ? data.source.value : this.source,
      note: data.note.present ? data.note.value : this.note,
      pending: data.pending.present ? data.pending.value : this.pending,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContactRow(')
          ..write('personId: $personId, ')
          ..write('metAt: $metAt, ')
          ..write('source: $source, ')
          ..write('note: $note, ')
          ..write('pending: $pending')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(personId, metAt, source, note, pending);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContactRow &&
          other.personId == this.personId &&
          other.metAt == this.metAt &&
          other.source == this.source &&
          other.note == this.note &&
          other.pending == this.pending);
}

class ContactsCompanion extends UpdateCompanion<ContactRow> {
  final Value<String> personId;
  final Value<DateTime> metAt;
  final Value<String> source;
  final Value<String?> note;
  final Value<bool> pending;
  final Value<int> rowid;
  const ContactsCompanion({
    this.personId = const Value.absent(),
    this.metAt = const Value.absent(),
    this.source = const Value.absent(),
    this.note = const Value.absent(),
    this.pending = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContactsCompanion.insert({
    required String personId,
    required DateTime metAt,
    this.source = const Value.absent(),
    this.note = const Value.absent(),
    this.pending = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : personId = Value(personId),
       metAt = Value(metAt);
  static Insertable<ContactRow> custom({
    Expression<String>? personId,
    Expression<DateTime>? metAt,
    Expression<String>? source,
    Expression<String>? note,
    Expression<bool>? pending,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (personId != null) 'person_id': personId,
      if (metAt != null) 'met_at': metAt,
      if (source != null) 'source': source,
      if (note != null) 'note': note,
      if (pending != null) 'pending': pending,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContactsCompanion copyWith({
    Value<String>? personId,
    Value<DateTime>? metAt,
    Value<String>? source,
    Value<String?>? note,
    Value<bool>? pending,
    Value<int>? rowid,
  }) {
    return ContactsCompanion(
      personId: personId ?? this.personId,
      metAt: metAt ?? this.metAt,
      source: source ?? this.source,
      note: note ?? this.note,
      pending: pending ?? this.pending,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (personId.present) {
      map['person_id'] = Variable<String>(personId.value);
    }
    if (metAt.present) {
      map['met_at'] = Variable<DateTime>(metAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (pending.present) {
      map['pending'] = Variable<bool>(pending.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContactsCompanion(')
          ..write('personId: $personId, ')
          ..write('metAt: $metAt, ')
          ..write('source: $source, ')
          ..write('note: $note, ')
          ..write('pending: $pending, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LeadsTable extends Leads with TableInfo<$LeadsTable, LeadRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LeadsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jsonMeta = const VerificationMeta('json');
  @override
  late final GeneratedColumn<String> json = GeneratedColumn<String>(
    'json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scannedAtMeta = const VerificationMeta(
    'scannedAt',
  );
  @override
  late final GeneratedColumn<DateTime> scannedAt = GeneratedColumn<DateTime>(
    'scanned_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pendingMeta = const VerificationMeta(
    'pending',
  );
  @override
  late final GeneratedColumn<bool> pending = GeneratedColumn<bool>(
    'pending',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pending" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, json, scannedAt, pending];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'leads';
  @override
  VerificationContext validateIntegrity(
    Insertable<LeadRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('json')) {
      context.handle(
        _jsonMeta,
        json.isAcceptableOrUnknown(data['json']!, _jsonMeta),
      );
    } else if (isInserting) {
      context.missing(_jsonMeta);
    }
    if (data.containsKey('scanned_at')) {
      context.handle(
        _scannedAtMeta,
        scannedAt.isAcceptableOrUnknown(data['scanned_at']!, _scannedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_scannedAtMeta);
    }
    if (data.containsKey('pending')) {
      context.handle(
        _pendingMeta,
        pending.isAcceptableOrUnknown(data['pending']!, _pendingMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LeadRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LeadRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      json: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}json'],
      )!,
      scannedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scanned_at'],
      )!,
      pending: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pending'],
      )!,
    );
  }

  @override
  $LeadsTable createAlias(String alias) {
    return $LeadsTable(attachedDatabase, alias);
  }
}

class LeadRow extends DataClass implements Insertable<LeadRow> {
  final String id;
  final String json;
  final DateTime scannedAt;
  final bool pending;
  const LeadRow({
    required this.id,
    required this.json,
    required this.scannedAt,
    required this.pending,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['json'] = Variable<String>(json);
    map['scanned_at'] = Variable<DateTime>(scannedAt);
    map['pending'] = Variable<bool>(pending);
    return map;
  }

  LeadsCompanion toCompanion(bool nullToAbsent) {
    return LeadsCompanion(
      id: Value(id),
      json: Value(json),
      scannedAt: Value(scannedAt),
      pending: Value(pending),
    );
  }

  factory LeadRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LeadRow(
      id: serializer.fromJson<String>(json['id']),
      json: serializer.fromJson<String>(json['json']),
      scannedAt: serializer.fromJson<DateTime>(json['scannedAt']),
      pending: serializer.fromJson<bool>(json['pending']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'json': serializer.toJson<String>(json),
      'scannedAt': serializer.toJson<DateTime>(scannedAt),
      'pending': serializer.toJson<bool>(pending),
    };
  }

  LeadRow copyWith({
    String? id,
    String? json,
    DateTime? scannedAt,
    bool? pending,
  }) => LeadRow(
    id: id ?? this.id,
    json: json ?? this.json,
    scannedAt: scannedAt ?? this.scannedAt,
    pending: pending ?? this.pending,
  );
  LeadRow copyWithCompanion(LeadsCompanion data) {
    return LeadRow(
      id: data.id.present ? data.id.value : this.id,
      json: data.json.present ? data.json.value : this.json,
      scannedAt: data.scannedAt.present ? data.scannedAt.value : this.scannedAt,
      pending: data.pending.present ? data.pending.value : this.pending,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LeadRow(')
          ..write('id: $id, ')
          ..write('json: $json, ')
          ..write('scannedAt: $scannedAt, ')
          ..write('pending: $pending')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, json, scannedAt, pending);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LeadRow &&
          other.id == this.id &&
          other.json == this.json &&
          other.scannedAt == this.scannedAt &&
          other.pending == this.pending);
}

class LeadsCompanion extends UpdateCompanion<LeadRow> {
  final Value<String> id;
  final Value<String> json;
  final Value<DateTime> scannedAt;
  final Value<bool> pending;
  final Value<int> rowid;
  const LeadsCompanion({
    this.id = const Value.absent(),
    this.json = const Value.absent(),
    this.scannedAt = const Value.absent(),
    this.pending = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LeadsCompanion.insert({
    required String id,
    required String json,
    required DateTime scannedAt,
    this.pending = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       json = Value(json),
       scannedAt = Value(scannedAt);
  static Insertable<LeadRow> custom({
    Expression<String>? id,
    Expression<String>? json,
    Expression<DateTime>? scannedAt,
    Expression<bool>? pending,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (json != null) 'json': json,
      if (scannedAt != null) 'scanned_at': scannedAt,
      if (pending != null) 'pending': pending,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LeadsCompanion copyWith({
    Value<String>? id,
    Value<String>? json,
    Value<DateTime>? scannedAt,
    Value<bool>? pending,
    Value<int>? rowid,
  }) {
    return LeadsCompanion(
      id: id ?? this.id,
      json: json ?? this.json,
      scannedAt: scannedAt ?? this.scannedAt,
      pending: pending ?? this.pending,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (json.present) {
      map['json'] = Variable<String>(json.value);
    }
    if (scannedAt.present) {
      map['scanned_at'] = Variable<DateTime>(scannedAt.value);
    }
    if (pending.present) {
      map['pending'] = Variable<bool>(pending.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LeadsCompanion(')
          ..write('id: $id, ')
          ..write('json: $json, ')
          ..write('scannedAt: $scannedAt, ')
          ..write('pending: $pending, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ContentDocsTable extends ContentDocs
    with TableInfo<$ContentDocsTable, ContentDocRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContentDocsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jsonMeta = const VerificationMeta('json');
  @override
  late final GeneratedColumn<String> json = GeneratedColumn<String>(
    'json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _etagMeta = const VerificationMeta('etag');
  @override
  late final GeneratedColumn<String> etag = GeneratedColumn<String>(
    'etag',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [key, json, etag, version, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'content_docs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContentDocRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('json')) {
      context.handle(
        _jsonMeta,
        json.isAcceptableOrUnknown(data['json']!, _jsonMeta),
      );
    } else if (isInserting) {
      context.missing(_jsonMeta);
    }
    if (data.containsKey('etag')) {
      context.handle(
        _etagMeta,
        etag.isAcceptableOrUnknown(data['etag']!, _etagMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  ContentDocRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContentDocRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      json: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}json'],
      )!,
      etag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}etag'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $ContentDocsTable createAlias(String alias) {
    return $ContentDocsTable(attachedDatabase, alias);
  }
}

class ContentDocRow extends DataClass implements Insertable<ContentDocRow> {
  final String key;
  final String json;
  final String? etag;
  final int version;
  final DateTime? updatedAt;
  const ContentDocRow({
    required this.key,
    required this.json,
    this.etag,
    required this.version,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['json'] = Variable<String>(json);
    if (!nullToAbsent || etag != null) {
      map['etag'] = Variable<String>(etag);
    }
    map['version'] = Variable<int>(version);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  ContentDocsCompanion toCompanion(bool nullToAbsent) {
    return ContentDocsCompanion(
      key: Value(key),
      json: Value(json),
      etag: etag == null && nullToAbsent ? const Value.absent() : Value(etag),
      version: Value(version),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory ContentDocRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContentDocRow(
      key: serializer.fromJson<String>(json['key']),
      json: serializer.fromJson<String>(json['json']),
      etag: serializer.fromJson<String?>(json['etag']),
      version: serializer.fromJson<int>(json['version']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'json': serializer.toJson<String>(json),
      'etag': serializer.toJson<String?>(etag),
      'version': serializer.toJson<int>(version),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  ContentDocRow copyWith({
    String? key,
    String? json,
    Value<String?> etag = const Value.absent(),
    int? version,
    Value<DateTime?> updatedAt = const Value.absent(),
  }) => ContentDocRow(
    key: key ?? this.key,
    json: json ?? this.json,
    etag: etag.present ? etag.value : this.etag,
    version: version ?? this.version,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  ContentDocRow copyWithCompanion(ContentDocsCompanion data) {
    return ContentDocRow(
      key: data.key.present ? data.key.value : this.key,
      json: data.json.present ? data.json.value : this.json,
      etag: data.etag.present ? data.etag.value : this.etag,
      version: data.version.present ? data.version.value : this.version,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContentDocRow(')
          ..write('key: $key, ')
          ..write('json: $json, ')
          ..write('etag: $etag, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, json, etag, version, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentDocRow &&
          other.key == this.key &&
          other.json == this.json &&
          other.etag == this.etag &&
          other.version == this.version &&
          other.updatedAt == this.updatedAt);
}

class ContentDocsCompanion extends UpdateCompanion<ContentDocRow> {
  final Value<String> key;
  final Value<String> json;
  final Value<String?> etag;
  final Value<int> version;
  final Value<DateTime?> updatedAt;
  final Value<int> rowid;
  const ContentDocsCompanion({
    this.key = const Value.absent(),
    this.json = const Value.absent(),
    this.etag = const Value.absent(),
    this.version = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContentDocsCompanion.insert({
    required String key,
    required String json,
    this.etag = const Value.absent(),
    this.version = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       json = Value(json);
  static Insertable<ContentDocRow> custom({
    Expression<String>? key,
    Expression<String>? json,
    Expression<String>? etag,
    Expression<int>? version,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (json != null) 'json': json,
      if (etag != null) 'etag': etag,
      if (version != null) 'version': version,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContentDocsCompanion copyWith({
    Value<String>? key,
    Value<String>? json,
    Value<String?>? etag,
    Value<int>? version,
    Value<DateTime?>? updatedAt,
    Value<int>? rowid,
  }) {
    return ContentDocsCompanion(
      key: key ?? this.key,
      json: json ?? this.json,
      etag: etag ?? this.etag,
      version: version ?? this.version,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (json.present) {
      map['json'] = Variable<String>(json.value);
    }
    if (etag.present) {
      map['etag'] = Variable<String>(etag.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContentDocsCompanion(')
          ..write('key: $key, ')
          ..write('json: $json, ')
          ..write('etag: $etag, ')
          ..write('version: $version, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KvTable extends Kv with TableInfo<$KvTable, KvRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KvTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kv';
  @override
  VerificationContext validateIntegrity(
    Insertable<KvRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  KvRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KvRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $KvTable createAlias(String alias) {
    return $KvTable(attachedDatabase, alias);
  }
}

class KvRow extends DataClass implements Insertable<KvRow> {
  final String key;
  final String value;
  const KvRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  KvCompanion toCompanion(bool nullToAbsent) {
    return KvCompanion(key: Value(key), value: Value(value));
  }

  factory KvRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KvRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  KvRow copyWith({String? key, String? value}) =>
      KvRow(key: key ?? this.key, value: value ?? this.value);
  KvRow copyWithCompanion(KvCompanion data) {
    return KvRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KvRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KvRow && other.key == this.key && other.value == this.value);
}

class KvCompanion extends UpdateCompanion<KvRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const KvCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KvCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<KvRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KvCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return KvCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KvCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutboxTable extends Outbox with TableInfo<$OutboxTable, OutboxRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutboxTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyJsonMeta = const VerificationMeta(
    'bodyJson',
  );
  @override
  late final GeneratedColumn<String> bodyJson = GeneratedColumn<String>(
    'body_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
    'tag',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nextAttemptAtMeta = const VerificationMeta(
    'nextAttemptAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextAttemptAt =
      GeneratedColumn<DateTime>(
        'next_attempt_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    method,
    path,
    bodyJson,
    tag,
    priority,
    attempts,
    nextAttemptAt,
    status,
    lastError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outbox';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutboxRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    } else if (isInserting) {
      context.missing(_methodMeta);
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    if (data.containsKey('body_json')) {
      context.handle(
        _bodyJsonMeta,
        bodyJson.isAcceptableOrUnknown(data['body_json']!, _bodyJsonMeta),
      );
    }
    if (data.containsKey('tag')) {
      context.handle(
        _tagMeta,
        tag.isAcceptableOrUnknown(data['tag']!, _tagMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('next_attempt_at')) {
      context.handle(
        _nextAttemptAtMeta,
        nextAttemptAt.isAcceptableOrUnknown(
          data['next_attempt_at']!,
          _nextAttemptAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nextAttemptAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OutboxRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutboxRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
      bodyJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body_json'],
      ),
      tag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag'],
      ),
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      nextAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_attempt_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
    );
  }

  @override
  $OutboxTable createAlias(String alias) {
    return $OutboxTable(attachedDatabase, alias);
  }
}

class OutboxRow extends DataClass implements Insertable<OutboxRow> {
  final String id;
  final DateTime createdAt;
  final String method;
  final String path;
  final String? bodyJson;
  final String? tag;
  final int priority;
  final int attempts;
  final DateTime nextAttemptAt;
  final String status;
  final String? lastError;
  const OutboxRow({
    required this.id,
    required this.createdAt,
    required this.method,
    required this.path,
    this.bodyJson,
    this.tag,
    required this.priority,
    required this.attempts,
    required this.nextAttemptAt,
    required this.status,
    this.lastError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['method'] = Variable<String>(method);
    map['path'] = Variable<String>(path);
    if (!nullToAbsent || bodyJson != null) {
      map['body_json'] = Variable<String>(bodyJson);
    }
    if (!nullToAbsent || tag != null) {
      map['tag'] = Variable<String>(tag);
    }
    map['priority'] = Variable<int>(priority);
    map['attempts'] = Variable<int>(attempts);
    map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    return map;
  }

  OutboxCompanion toCompanion(bool nullToAbsent) {
    return OutboxCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      method: Value(method),
      path: Value(path),
      bodyJson: bodyJson == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyJson),
      tag: tag == null && nullToAbsent ? const Value.absent() : Value(tag),
      priority: Value(priority),
      attempts: Value(attempts),
      nextAttemptAt: Value(nextAttemptAt),
      status: Value(status),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
    );
  }

  factory OutboxRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutboxRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      method: serializer.fromJson<String>(json['method']),
      path: serializer.fromJson<String>(json['path']),
      bodyJson: serializer.fromJson<String?>(json['bodyJson']),
      tag: serializer.fromJson<String?>(json['tag']),
      priority: serializer.fromJson<int>(json['priority']),
      attempts: serializer.fromJson<int>(json['attempts']),
      nextAttemptAt: serializer.fromJson<DateTime>(json['nextAttemptAt']),
      status: serializer.fromJson<String>(json['status']),
      lastError: serializer.fromJson<String?>(json['lastError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'method': serializer.toJson<String>(method),
      'path': serializer.toJson<String>(path),
      'bodyJson': serializer.toJson<String?>(bodyJson),
      'tag': serializer.toJson<String?>(tag),
      'priority': serializer.toJson<int>(priority),
      'attempts': serializer.toJson<int>(attempts),
      'nextAttemptAt': serializer.toJson<DateTime>(nextAttemptAt),
      'status': serializer.toJson<String>(status),
      'lastError': serializer.toJson<String?>(lastError),
    };
  }

  OutboxRow copyWith({
    String? id,
    DateTime? createdAt,
    String? method,
    String? path,
    Value<String?> bodyJson = const Value.absent(),
    Value<String?> tag = const Value.absent(),
    int? priority,
    int? attempts,
    DateTime? nextAttemptAt,
    String? status,
    Value<String?> lastError = const Value.absent(),
  }) => OutboxRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    method: method ?? this.method,
    path: path ?? this.path,
    bodyJson: bodyJson.present ? bodyJson.value : this.bodyJson,
    tag: tag.present ? tag.value : this.tag,
    priority: priority ?? this.priority,
    attempts: attempts ?? this.attempts,
    nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
    status: status ?? this.status,
    lastError: lastError.present ? lastError.value : this.lastError,
  );
  OutboxRow copyWithCompanion(OutboxCompanion data) {
    return OutboxRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      method: data.method.present ? data.method.value : this.method,
      path: data.path.present ? data.path.value : this.path,
      bodyJson: data.bodyJson.present ? data.bodyJson.value : this.bodyJson,
      tag: data.tag.present ? data.tag.value : this.tag,
      priority: data.priority.present ? data.priority.value : this.priority,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      nextAttemptAt: data.nextAttemptAt.present
          ? data.nextAttemptAt.value
          : this.nextAttemptAt,
      status: data.status.present ? data.status.value : this.status,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutboxRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('method: $method, ')
          ..write('path: $path, ')
          ..write('bodyJson: $bodyJson, ')
          ..write('tag: $tag, ')
          ..write('priority: $priority, ')
          ..write('attempts: $attempts, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('status: $status, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    method,
    path,
    bodyJson,
    tag,
    priority,
    attempts,
    nextAttemptAt,
    status,
    lastError,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutboxRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.method == this.method &&
          other.path == this.path &&
          other.bodyJson == this.bodyJson &&
          other.tag == this.tag &&
          other.priority == this.priority &&
          other.attempts == this.attempts &&
          other.nextAttemptAt == this.nextAttemptAt &&
          other.status == this.status &&
          other.lastError == this.lastError);
}

class OutboxCompanion extends UpdateCompanion<OutboxRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<String> method;
  final Value<String> path;
  final Value<String?> bodyJson;
  final Value<String?> tag;
  final Value<int> priority;
  final Value<int> attempts;
  final Value<DateTime> nextAttemptAt;
  final Value<String> status;
  final Value<String?> lastError;
  final Value<int> rowid;
  const OutboxCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.method = const Value.absent(),
    this.path = const Value.absent(),
    this.bodyJson = const Value.absent(),
    this.tag = const Value.absent(),
    this.priority = const Value.absent(),
    this.attempts = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    this.status = const Value.absent(),
    this.lastError = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutboxCompanion.insert({
    required String id,
    required DateTime createdAt,
    required String method,
    required String path,
    this.bodyJson = const Value.absent(),
    this.tag = const Value.absent(),
    this.priority = const Value.absent(),
    this.attempts = const Value.absent(),
    required DateTime nextAttemptAt,
    this.status = const Value.absent(),
    this.lastError = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       method = Value(method),
       path = Value(path),
       nextAttemptAt = Value(nextAttemptAt);
  static Insertable<OutboxRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<String>? method,
    Expression<String>? path,
    Expression<String>? bodyJson,
    Expression<String>? tag,
    Expression<int>? priority,
    Expression<int>? attempts,
    Expression<DateTime>? nextAttemptAt,
    Expression<String>? status,
    Expression<String>? lastError,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (method != null) 'method': method,
      if (path != null) 'path': path,
      if (bodyJson != null) 'body_json': bodyJson,
      if (tag != null) 'tag': tag,
      if (priority != null) 'priority': priority,
      if (attempts != null) 'attempts': attempts,
      if (nextAttemptAt != null) 'next_attempt_at': nextAttemptAt,
      if (status != null) 'status': status,
      if (lastError != null) 'last_error': lastError,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutboxCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<String>? method,
    Value<String>? path,
    Value<String?>? bodyJson,
    Value<String?>? tag,
    Value<int>? priority,
    Value<int>? attempts,
    Value<DateTime>? nextAttemptAt,
    Value<String>? status,
    Value<String?>? lastError,
    Value<int>? rowid,
  }) {
    return OutboxCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      method: method ?? this.method,
      path: path ?? this.path,
      bodyJson: bodyJson ?? this.bodyJson,
      tag: tag ?? this.tag,
      priority: priority ?? this.priority,
      attempts: attempts ?? this.attempts,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      status: status ?? this.status,
      lastError: lastError ?? this.lastError,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (bodyJson.present) {
      map['body_json'] = Variable<String>(bodyJson.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (nextAttemptAt.present) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutboxCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('method: $method, ')
          ..write('path: $path, ')
          ..write('bodyJson: $bodyJson, ')
          ..write('tag: $tag, ')
          ..write('priority: $priority, ')
          ..write('attempts: $attempts, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('status: $status, ')
          ..write('lastError: $lastError, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncStateTable extends SyncState
    with TableInfo<$SyncStateTable, SyncStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _collectionMeta = const VerificationMeta(
    'collection',
  );
  @override
  late final GeneratedColumn<String> collection = GeneratedColumn<String>(
    'collection',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _etagMeta = const VerificationMeta('etag');
  @override
  late final GeneratedColumn<String> etag = GeneratedColumn<String>(
    'etag',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedSinceMeta = const VerificationMeta(
    'updatedSince',
  );
  @override
  late final GeneratedColumn<DateTime> updatedSince = GeneratedColumn<DateTime>(
    'updated_since',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
    'last_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    collection,
    etag,
    updatedSince,
    lastSyncedAt,
    version,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncStateData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('collection')) {
      context.handle(
        _collectionMeta,
        collection.isAcceptableOrUnknown(data['collection']!, _collectionMeta),
      );
    } else if (isInserting) {
      context.missing(_collectionMeta);
    }
    if (data.containsKey('etag')) {
      context.handle(
        _etagMeta,
        etag.isAcceptableOrUnknown(data['etag']!, _etagMeta),
      );
    }
    if (data.containsKey('updated_since')) {
      context.handle(
        _updatedSinceMeta,
        updatedSince.isAcceptableOrUnknown(
          data['updated_since']!,
          _updatedSinceMeta,
        ),
      );
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {collection};
  @override
  SyncStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncStateData(
      collection: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collection'],
      )!,
      etag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}etag'],
      ),
      updatedSince: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_since'],
      ),
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_synced_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
    );
  }

  @override
  $SyncStateTable createAlias(String alias) {
    return $SyncStateTable(attachedDatabase, alias);
  }
}

class SyncStateData extends DataClass implements Insertable<SyncStateData> {
  final String collection;
  final String? etag;
  final DateTime? updatedSince;
  final DateTime? lastSyncedAt;
  final int version;
  const SyncStateData({
    required this.collection,
    this.etag,
    this.updatedSince,
    this.lastSyncedAt,
    required this.version,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['collection'] = Variable<String>(collection);
    if (!nullToAbsent || etag != null) {
      map['etag'] = Variable<String>(etag);
    }
    if (!nullToAbsent || updatedSince != null) {
      map['updated_since'] = Variable<DateTime>(updatedSince);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    map['version'] = Variable<int>(version);
    return map;
  }

  SyncStateCompanion toCompanion(bool nullToAbsent) {
    return SyncStateCompanion(
      collection: Value(collection),
      etag: etag == null && nullToAbsent ? const Value.absent() : Value(etag),
      updatedSince: updatedSince == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedSince),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      version: Value(version),
    );
  }

  factory SyncStateData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncStateData(
      collection: serializer.fromJson<String>(json['collection']),
      etag: serializer.fromJson<String?>(json['etag']),
      updatedSince: serializer.fromJson<DateTime?>(json['updatedSince']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
      version: serializer.fromJson<int>(json['version']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'collection': serializer.toJson<String>(collection),
      'etag': serializer.toJson<String?>(etag),
      'updatedSince': serializer.toJson<DateTime?>(updatedSince),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
      'version': serializer.toJson<int>(version),
    };
  }

  SyncStateData copyWith({
    String? collection,
    Value<String?> etag = const Value.absent(),
    Value<DateTime?> updatedSince = const Value.absent(),
    Value<DateTime?> lastSyncedAt = const Value.absent(),
    int? version,
  }) => SyncStateData(
    collection: collection ?? this.collection,
    etag: etag.present ? etag.value : this.etag,
    updatedSince: updatedSince.present ? updatedSince.value : this.updatedSince,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
    version: version ?? this.version,
  );
  SyncStateData copyWithCompanion(SyncStateCompanion data) {
    return SyncStateData(
      collection: data.collection.present
          ? data.collection.value
          : this.collection,
      etag: data.etag.present ? data.etag.value : this.etag,
      updatedSince: data.updatedSince.present
          ? data.updatedSince.value
          : this.updatedSince,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      version: data.version.present ? data.version.value : this.version,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateData(')
          ..write('collection: $collection, ')
          ..write('etag: $etag, ')
          ..write('updatedSince: $updatedSince, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('version: $version')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(collection, etag, updatedSince, lastSyncedAt, version);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncStateData &&
          other.collection == this.collection &&
          other.etag == this.etag &&
          other.updatedSince == this.updatedSince &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.version == this.version);
}

class SyncStateCompanion extends UpdateCompanion<SyncStateData> {
  final Value<String> collection;
  final Value<String?> etag;
  final Value<DateTime?> updatedSince;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> version;
  final Value<int> rowid;
  const SyncStateCompanion({
    this.collection = const Value.absent(),
    this.etag = const Value.absent(),
    this.updatedSince = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncStateCompanion.insert({
    required String collection,
    this.etag = const Value.absent(),
    this.updatedSince = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : collection = Value(collection);
  static Insertable<SyncStateData> custom({
    Expression<String>? collection,
    Expression<String>? etag,
    Expression<DateTime>? updatedSince,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? version,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (collection != null) 'collection': collection,
      if (etag != null) 'etag': etag,
      if (updatedSince != null) 'updated_since': updatedSince,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (version != null) 'version': version,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncStateCompanion copyWith({
    Value<String>? collection,
    Value<String?>? etag,
    Value<DateTime?>? updatedSince,
    Value<DateTime?>? lastSyncedAt,
    Value<int>? version,
    Value<int>? rowid,
  }) {
    return SyncStateCompanion(
      collection: collection ?? this.collection,
      etag: etag ?? this.etag,
      updatedSince: updatedSince ?? this.updatedSince,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      version: version ?? this.version,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (collection.present) {
      map['collection'] = Variable<String>(collection.value);
    }
    if (etag.present) {
      map['etag'] = Variable<String>(etag.value);
    }
    if (updatedSince.present) {
      map['updated_since'] = Variable<DateTime>(updatedSince.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateCompanion(')
          ..write('collection: $collection, ')
          ..write('etag: $etag, ')
          ..write('updatedSince: $updatedSince, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('version: $version, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AnalyticsEventsTable extends AnalyticsEvents
    with TableInfo<$AnalyticsEventsTable, AnalyticsEventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnalyticsEventsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refIdMeta = const VerificationMeta('refId');
  @override
  late final GeneratedColumn<String> refId = GeneratedColumn<String>(
    'ref_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nMeta = const VerificationMeta('n');
  @override
  late final GeneratedColumn<int> n = GeneratedColumn<int>(
    'n',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _minuteMeta = const VerificationMeta('minute');
  @override
  late final GeneratedColumn<DateTime> minute = GeneratedColumn<DateTime>(
    'minute',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _metaJsonMeta = const VerificationMeta(
    'metaJson',
  );
  @override
  late final GeneratedColumn<String> metaJson = GeneratedColumn<String>(
    'meta_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    refId,
    n,
    minute,
    metaJson,
    occurredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'analytics_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnalyticsEventRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('ref_id')) {
      context.handle(
        _refIdMeta,
        refId.isAcceptableOrUnknown(data['ref_id']!, _refIdMeta),
      );
    }
    if (data.containsKey('n')) {
      context.handle(_nMeta, n.isAcceptableOrUnknown(data['n']!, _nMeta));
    }
    if (data.containsKey('minute')) {
      context.handle(
        _minuteMeta,
        minute.isAcceptableOrUnknown(data['minute']!, _minuteMeta),
      );
    }
    if (data.containsKey('meta_json')) {
      context.handle(
        _metaJsonMeta,
        metaJson.isAcceptableOrUnknown(data['meta_json']!, _metaJsonMeta),
      );
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AnalyticsEventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnalyticsEventRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      refId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_id'],
      ),
      n: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}n'],
      )!,
      minute: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}minute'],
      ),
      metaJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meta_json'],
      ),
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at'],
      )!,
    );
  }

  @override
  $AnalyticsEventsTable createAlias(String alias) {
    return $AnalyticsEventsTable(attachedDatabase, alias);
  }
}

class AnalyticsEventRow extends DataClass
    implements Insertable<AnalyticsEventRow> {
  final int id;
  final String kind;
  final String? refId;
  final int n;
  final DateTime? minute;
  final String? metaJson;
  final DateTime occurredAt;
  const AnalyticsEventRow({
    required this.id,
    required this.kind,
    this.refId,
    required this.n,
    this.minute,
    this.metaJson,
    required this.occurredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || refId != null) {
      map['ref_id'] = Variable<String>(refId);
    }
    map['n'] = Variable<int>(n);
    if (!nullToAbsent || minute != null) {
      map['minute'] = Variable<DateTime>(minute);
    }
    if (!nullToAbsent || metaJson != null) {
      map['meta_json'] = Variable<String>(metaJson);
    }
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    return map;
  }

  AnalyticsEventsCompanion toCompanion(bool nullToAbsent) {
    return AnalyticsEventsCompanion(
      id: Value(id),
      kind: Value(kind),
      refId: refId == null && nullToAbsent
          ? const Value.absent()
          : Value(refId),
      n: Value(n),
      minute: minute == null && nullToAbsent
          ? const Value.absent()
          : Value(minute),
      metaJson: metaJson == null && nullToAbsent
          ? const Value.absent()
          : Value(metaJson),
      occurredAt: Value(occurredAt),
    );
  }

  factory AnalyticsEventRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnalyticsEventRow(
      id: serializer.fromJson<int>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      refId: serializer.fromJson<String?>(json['refId']),
      n: serializer.fromJson<int>(json['n']),
      minute: serializer.fromJson<DateTime?>(json['minute']),
      metaJson: serializer.fromJson<String?>(json['metaJson']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'kind': serializer.toJson<String>(kind),
      'refId': serializer.toJson<String?>(refId),
      'n': serializer.toJson<int>(n),
      'minute': serializer.toJson<DateTime?>(minute),
      'metaJson': serializer.toJson<String?>(metaJson),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
    };
  }

  AnalyticsEventRow copyWith({
    int? id,
    String? kind,
    Value<String?> refId = const Value.absent(),
    int? n,
    Value<DateTime?> minute = const Value.absent(),
    Value<String?> metaJson = const Value.absent(),
    DateTime? occurredAt,
  }) => AnalyticsEventRow(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    refId: refId.present ? refId.value : this.refId,
    n: n ?? this.n,
    minute: minute.present ? minute.value : this.minute,
    metaJson: metaJson.present ? metaJson.value : this.metaJson,
    occurredAt: occurredAt ?? this.occurredAt,
  );
  AnalyticsEventRow copyWithCompanion(AnalyticsEventsCompanion data) {
    return AnalyticsEventRow(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      refId: data.refId.present ? data.refId.value : this.refId,
      n: data.n.present ? data.n.value : this.n,
      minute: data.minute.present ? data.minute.value : this.minute,
      metaJson: data.metaJson.present ? data.metaJson.value : this.metaJson,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnalyticsEventRow(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('refId: $refId, ')
          ..write('n: $n, ')
          ..write('minute: $minute, ')
          ..write('metaJson: $metaJson, ')
          ..write('occurredAt: $occurredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, kind, refId, n, minute, metaJson, occurredAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnalyticsEventRow &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.refId == this.refId &&
          other.n == this.n &&
          other.minute == this.minute &&
          other.metaJson == this.metaJson &&
          other.occurredAt == this.occurredAt);
}

class AnalyticsEventsCompanion extends UpdateCompanion<AnalyticsEventRow> {
  final Value<int> id;
  final Value<String> kind;
  final Value<String?> refId;
  final Value<int> n;
  final Value<DateTime?> minute;
  final Value<String?> metaJson;
  final Value<DateTime> occurredAt;
  const AnalyticsEventsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.refId = const Value.absent(),
    this.n = const Value.absent(),
    this.minute = const Value.absent(),
    this.metaJson = const Value.absent(),
    this.occurredAt = const Value.absent(),
  });
  AnalyticsEventsCompanion.insert({
    this.id = const Value.absent(),
    required String kind,
    this.refId = const Value.absent(),
    this.n = const Value.absent(),
    this.minute = const Value.absent(),
    this.metaJson = const Value.absent(),
    required DateTime occurredAt,
  }) : kind = Value(kind),
       occurredAt = Value(occurredAt);
  static Insertable<AnalyticsEventRow> custom({
    Expression<int>? id,
    Expression<String>? kind,
    Expression<String>? refId,
    Expression<int>? n,
    Expression<DateTime>? minute,
    Expression<String>? metaJson,
    Expression<DateTime>? occurredAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (refId != null) 'ref_id': refId,
      if (n != null) 'n': n,
      if (minute != null) 'minute': minute,
      if (metaJson != null) 'meta_json': metaJson,
      if (occurredAt != null) 'occurred_at': occurredAt,
    });
  }

  AnalyticsEventsCompanion copyWith({
    Value<int>? id,
    Value<String>? kind,
    Value<String?>? refId,
    Value<int>? n,
    Value<DateTime?>? minute,
    Value<String?>? metaJson,
    Value<DateTime>? occurredAt,
  }) {
    return AnalyticsEventsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      refId: refId ?? this.refId,
      n: n ?? this.n,
      minute: minute ?? this.minute,
      metaJson: metaJson ?? this.metaJson,
      occurredAt: occurredAt ?? this.occurredAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (refId.present) {
      map['ref_id'] = Variable<String>(refId.value);
    }
    if (n.present) {
      map['n'] = Variable<int>(n.value);
    }
    if (minute.present) {
      map['minute'] = Variable<DateTime>(minute.value);
    }
    if (metaJson.present) {
      map['meta_json'] = Variable<String>(metaJson.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnalyticsEventsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('refId: $refId, ')
          ..write('n: $n, ')
          ..write('minute: $minute, ')
          ..write('metaJson: $metaJson, ')
          ..write('occurredAt: $occurredAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $SpeakersTable speakers = $SpeakersTable(this);
  late final $TracksTable tracks = $TracksTable(this);
  late final $StagesTable stages = $StagesTable(this);
  late final $RoomsTable rooms = $RoomsTable(this);
  late final $MasterclassAvailabilitiesTable masterclassAvailabilities =
      $MasterclassAvailabilitiesTable(this);
  late final $AgendaItemsTable agendaItems = $AgendaItemsTable(this);
  late final $AttendeesTable attendees = $AttendeesTable(this);
  late final $RecommendationsTable recommendations = $RecommendationsTable(
    this,
  );
  late final $MeetingsTable meetings = $MeetingsTable(this);
  late final $ChatMessagesTable chatMessages = $ChatMessagesTable(this);
  late final $InboxItemsTable inboxItems = $InboxItemsTable(this);
  late final $RatingsTable ratings = $RatingsTable(this);
  late final $ContactsTable contacts = $ContactsTable(this);
  late final $LeadsTable leads = $LeadsTable(this);
  late final $ContentDocsTable contentDocs = $ContentDocsTable(this);
  late final $KvTable kv = $KvTable(this);
  late final $OutboxTable outbox = $OutboxTable(this);
  late final $SyncStateTable syncState = $SyncStateTable(this);
  late final $AnalyticsEventsTable analyticsEvents = $AnalyticsEventsTable(
    this,
  );
  late final SessionsDao sessionsDao = SessionsDao(this as AppDatabase);
  late final SocialDao socialDao = SocialDao(this as AppDatabase);
  late final AgendaDao agendaDao = AgendaDao(this as AppDatabase);
  late final InboxDao inboxDao = InboxDao(this as AppDatabase);
  late final ContentDao contentDao = ContentDao(this as AppDatabase);
  late final OutboxDao outboxDao = OutboxDao(this as AppDatabase);
  late final AnalyticsDao analyticsDao = AnalyticsDao(this as AppDatabase);
  late final EngagementDao engagementDao = EngagementDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sessions,
    speakers,
    tracks,
    stages,
    rooms,
    masterclassAvailabilities,
    agendaItems,
    attendees,
    recommendations,
    meetings,
    chatMessages,
    inboxItems,
    ratings,
    contacts,
    leads,
    contentDocs,
    kv,
    outbox,
    syncState,
    analyticsEvents,
  ];
}

typedef $$SessionsTableCreateCompanionBuilder = SessionsCompanion Function({
  required String id,
  required String kind,
  required String title,
  required String who,
  required DateTime startsAt,
  required DateTime endsAt,
  required String loc,
  Value<String> interestsJson,
  Value<String> speakerIdsJson,
  Value<String> description,
  Value<String?> track,
  Value<String?> room,
  Value<String> stageName,
  Value<int?> capacity,
  Value<int?> baseBooked,
  Value<String?> pollJson,
  Value<bool> qaEnabled,
  Value<String?> slidesUrl,
  Value<String?> recordingUrl,
  Value<DateTime?> materialsReleasedAt,
  Value<int> version,
  Value<DateTime?> updatedAt,
  Value<int> rowid,
});
typedef $$SessionsTableUpdateCompanionBuilder = SessionsCompanion Function({
  Value<String> id,
  Value<String> kind,
  Value<String> title,
  Value<String> who,
  Value<DateTime> startsAt,
  Value<DateTime> endsAt,
  Value<String> loc,
  Value<String> interestsJson,
  Value<String> speakerIdsJson,
  Value<String> description,
  Value<String?> track,
  Value<String?> room,
  Value<String> stageName,
  Value<int?> capacity,
  Value<int?> baseBooked,
  Value<String?> pollJson,
  Value<bool> qaEnabled,
  Value<String?> slidesUrl,
  Value<String?> recordingUrl,
  Value<DateTime?> materialsReleasedAt,
  Value<int> version,
  Value<DateTime?> updatedAt,
  Value<int> rowid,
});

class $$SessionsTableFilterComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get who => $composableBuilder(
    column: $table.who,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startsAt => $composableBuilder(
    column: $table.startsAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loc => $composableBuilder(
    column: $table.loc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get interestsJson => $composableBuilder(
    column: $table.interestsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speakerIdsJson => $composableBuilder(
    column: $table.speakerIdsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get track => $composableBuilder(
    column: $table.track,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stageName => $composableBuilder(
    column: $table.stageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get capacity => $composableBuilder(
    column: $table.capacity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseBooked => $composableBuilder(
    column: $table.baseBooked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pollJson => $composableBuilder(
    column: $table.pollJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get qaEnabled => $composableBuilder(
    column: $table.qaEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get slidesUrl => $composableBuilder(
    column: $table.slidesUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordingUrl => $composableBuilder(
    column: $table.recordingUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get materialsReleasedAt => $composableBuilder(
    column: $table.materialsReleasedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get who => $composableBuilder(
    column: $table.who,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startsAt => $composableBuilder(
    column: $table.startsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loc => $composableBuilder(
    column: $table.loc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interestsJson => $composableBuilder(
    column: $table.interestsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speakerIdsJson => $composableBuilder(
    column: $table.speakerIdsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get track => $composableBuilder(
    column: $table.track,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stageName => $composableBuilder(
    column: $table.stageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get capacity => $composableBuilder(
    column: $table.capacity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseBooked => $composableBuilder(
    column: $table.baseBooked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pollJson => $composableBuilder(
    column: $table.pollJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get qaEnabled => $composableBuilder(
    column: $table.qaEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slidesUrl => $composableBuilder(
    column: $table.slidesUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordingUrl => $composableBuilder(
    column: $table.recordingUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get materialsReleasedAt => $composableBuilder(
    column: $table.materialsReleasedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get who =>
      $composableBuilder(column: $table.who, builder: (column) => column);

  GeneratedColumn<DateTime> get startsAt =>
      $composableBuilder(column: $table.startsAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endsAt =>
      $composableBuilder(column: $table.endsAt, builder: (column) => column);

  GeneratedColumn<String> get loc =>
      $composableBuilder(column: $table.loc, builder: (column) => column);

  GeneratedColumn<String> get interestsJson => $composableBuilder(
    column: $table.interestsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get speakerIdsJson => $composableBuilder(
    column: $table.speakerIdsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get track =>
      $composableBuilder(column: $table.track, builder: (column) => column);

  GeneratedColumn<String> get room =>
      $composableBuilder(column: $table.room, builder: (column) => column);

  GeneratedColumn<String> get stageName =>
      $composableBuilder(column: $table.stageName, builder: (column) => column);

  GeneratedColumn<int> get capacity =>
      $composableBuilder(column: $table.capacity, builder: (column) => column);

  GeneratedColumn<int> get baseBooked => $composableBuilder(
    column: $table.baseBooked,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pollJson =>
      $composableBuilder(column: $table.pollJson, builder: (column) => column);

  GeneratedColumn<bool> get qaEnabled =>
      $composableBuilder(column: $table.qaEnabled, builder: (column) => column);

  GeneratedColumn<String> get slidesUrl =>
      $composableBuilder(column: $table.slidesUrl, builder: (column) => column);

  GeneratedColumn<String> get recordingUrl => $composableBuilder(
    column: $table.recordingUrl,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get materialsReleasedAt => $composableBuilder(
    column: $table.materialsReleasedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionsTable,
          SessionRow,
          $$SessionsTableFilterComposer,
          $$SessionsTableOrderingComposer,
          $$SessionsTableAnnotationComposer,
          $$SessionsTableCreateCompanionBuilder,
          $$SessionsTableUpdateCompanionBuilder,
          (
            SessionRow,
            BaseReferences<_$AppDatabase, $SessionsTable, SessionRow>,
          ),
          SessionRow,
          PrefetchHooks Function()
        > {
  $$SessionsTableTableManager(_$AppDatabase db, $SessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> who = const Value.absent(),
                Value<DateTime> startsAt = const Value.absent(),
                Value<DateTime> endsAt = const Value.absent(),
                Value<String> loc = const Value.absent(),
                Value<String> interestsJson = const Value.absent(),
                Value<String> speakerIdsJson = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> track = const Value.absent(),
                Value<String?> room = const Value.absent(),
                Value<String> stageName = const Value.absent(),
                Value<int?> capacity = const Value.absent(),
                Value<int?> baseBooked = const Value.absent(),
                Value<String?> pollJson = const Value.absent(),
                Value<bool> qaEnabled = const Value.absent(),
                Value<String?> slidesUrl = const Value.absent(),
                Value<String?> recordingUrl = const Value.absent(),
                Value<DateTime?> materialsReleasedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion(
                id: id,
                kind: kind,
                title: title,
                who: who,
                startsAt: startsAt,
                endsAt: endsAt,
                loc: loc,
                interestsJson: interestsJson,
                speakerIdsJson: speakerIdsJson,
                description: description,
                track: track,
                room: room,
                stageName: stageName,
                capacity: capacity,
                baseBooked: baseBooked,
                pollJson: pollJson,
                qaEnabled: qaEnabled,
                slidesUrl: slidesUrl,
                recordingUrl: recordingUrl,
                materialsReleasedAt: materialsReleasedAt,
                version: version,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kind,
                required String title,
                required String who,
                required DateTime startsAt,
                required DateTime endsAt,
                required String loc,
                Value<String> interestsJson = const Value.absent(),
                Value<String> speakerIdsJson = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> track = const Value.absent(),
                Value<String?> room = const Value.absent(),
                Value<String> stageName = const Value.absent(),
                Value<int?> capacity = const Value.absent(),
                Value<int?> baseBooked = const Value.absent(),
                Value<String?> pollJson = const Value.absent(),
                Value<bool> qaEnabled = const Value.absent(),
                Value<String?> slidesUrl = const Value.absent(),
                Value<String?> recordingUrl = const Value.absent(),
                Value<DateTime?> materialsReleasedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion.insert(
                id: id,
                kind: kind,
                title: title,
                who: who,
                startsAt: startsAt,
                endsAt: endsAt,
                loc: loc,
                interestsJson: interestsJson,
                speakerIdsJson: speakerIdsJson,
                description: description,
                track: track,
                room: room,
                stageName: stageName,
                capacity: capacity,
                baseBooked: baseBooked,
                pollJson: pollJson,
                qaEnabled: qaEnabled,
                slidesUrl: slidesUrl,
                recordingUrl: recordingUrl,
                materialsReleasedAt: materialsReleasedAt,
                version: version,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SessionsTable, SessionRow>(table),
                  BaseReferences<_$AppDatabase, $SessionsTable, SessionRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionsTable,
      SessionRow,
      $$SessionsTableFilterComposer,
      $$SessionsTableOrderingComposer,
      $$SessionsTableAnnotationComposer,
      $$SessionsTableCreateCompanionBuilder,
      $$SessionsTableUpdateCompanionBuilder,
      (SessionRow, BaseReferences<_$AppDatabase, $SessionsTable, SessionRow>),
      SessionRow,
      PrefetchHooks Function()
    >;
typedef $$SpeakersTableCreateCompanionBuilder = SpeakersCompanion Function({
  required String id,
  required String name,
  Value<String> title,
  Value<String> company,
  Value<String?> photoUrl,
  Value<String?> bio,
  Value<int> rowid,
});
typedef $$SpeakersTableUpdateCompanionBuilder = SpeakersCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> title,
  Value<String> company,
  Value<String?> photoUrl,
  Value<String?> bio,
  Value<int> rowid,
});

class $$SpeakersTableFilterComposer
    extends Composer<_$AppDatabase, $SpeakersTable> {
  $$SpeakersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get company => $composableBuilder(
    column: $table.company,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoUrl => $composableBuilder(
    column: $table.photoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bio => $composableBuilder(
    column: $table.bio,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SpeakersTableOrderingComposer
    extends Composer<_$AppDatabase, $SpeakersTable> {
  $$SpeakersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get company => $composableBuilder(
    column: $table.company,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoUrl => $composableBuilder(
    column: $table.photoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bio => $composableBuilder(
    column: $table.bio,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SpeakersTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpeakersTable> {
  $$SpeakersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get company =>
      $composableBuilder(column: $table.company, builder: (column) => column);

  GeneratedColumn<String> get photoUrl =>
      $composableBuilder(column: $table.photoUrl, builder: (column) => column);

  GeneratedColumn<String> get bio =>
      $composableBuilder(column: $table.bio, builder: (column) => column);
}

class $$SpeakersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SpeakersTable,
          SpeakerRow,
          $$SpeakersTableFilterComposer,
          $$SpeakersTableOrderingComposer,
          $$SpeakersTableAnnotationComposer,
          $$SpeakersTableCreateCompanionBuilder,
          $$SpeakersTableUpdateCompanionBuilder,
          (
            SpeakerRow,
            BaseReferences<_$AppDatabase, $SpeakersTable, SpeakerRow>,
          ),
          SpeakerRow,
          PrefetchHooks Function()
        > {
  $$SpeakersTableTableManager(_$AppDatabase db, $SpeakersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpeakersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpeakersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpeakersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> company = const Value.absent(),
                Value<String?> photoUrl = const Value.absent(),
                Value<String?> bio = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SpeakersCompanion(
                id: id,
                name: name,
                title: title,
                company: company,
                photoUrl: photoUrl,
                bio: bio,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> title = const Value.absent(),
                Value<String> company = const Value.absent(),
                Value<String?> photoUrl = const Value.absent(),
                Value<String?> bio = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SpeakersCompanion.insert(
                id: id,
                name: name,
                title: title,
                company: company,
                photoUrl: photoUrl,
                bio: bio,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SpeakersTable, SpeakerRow>(table),
                  BaseReferences<_$AppDatabase, $SpeakersTable, SpeakerRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SpeakersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SpeakersTable,
      SpeakerRow,
      $$SpeakersTableFilterComposer,
      $$SpeakersTableOrderingComposer,
      $$SpeakersTableAnnotationComposer,
      $$SpeakersTableCreateCompanionBuilder,
      $$SpeakersTableUpdateCompanionBuilder,
      (SpeakerRow, BaseReferences<_$AppDatabase, $SpeakersTable, SpeakerRow>),
      SpeakerRow,
      PrefetchHooks Function()
    >;
typedef $$TracksTableCreateCompanionBuilder = TracksCompanion Function({
  required String id,
  required String name,
  Value<int> sortOrder,
  Value<int> rowid,
});
typedef $$TracksTableUpdateCompanionBuilder = TracksCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<int> sortOrder,
  Value<int> rowid,
});

class $$TracksTableFilterComposer
    extends Composer<_$AppDatabase, $TracksTable> {
  $$TracksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TracksTableOrderingComposer
    extends Composer<_$AppDatabase, $TracksTable> {
  $$TracksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TracksTableAnnotationComposer
    extends Composer<_$AppDatabase, $TracksTable> {
  $$TracksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$TracksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TracksTable,
          TrackRow,
          $$TracksTableFilterComposer,
          $$TracksTableOrderingComposer,
          $$TracksTableAnnotationComposer,
          $$TracksTableCreateCompanionBuilder,
          $$TracksTableUpdateCompanionBuilder,
          (TrackRow, BaseReferences<_$AppDatabase, $TracksTable, TrackRow>),
          TrackRow,
          PrefetchHooks Function()
        > {
  $$TracksTableTableManager(_$AppDatabase db, $TracksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TracksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TracksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TracksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TracksCompanion(
                id: id,
                name: name,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TracksCompanion.insert(
                id: id,
                name: name,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TracksTable, TrackRow>(table),
                  BaseReferences<_$AppDatabase, $TracksTable, TrackRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TracksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TracksTable,
      TrackRow,
      $$TracksTableFilterComposer,
      $$TracksTableOrderingComposer,
      $$TracksTableAnnotationComposer,
      $$TracksTableCreateCompanionBuilder,
      $$TracksTableUpdateCompanionBuilder,
      (TrackRow, BaseReferences<_$AppDatabase, $TracksTable, TrackRow>),
      TrackRow,
      PrefetchHooks Function()
    >;
typedef $$StagesTableCreateCompanionBuilder = StagesCompanion Function({
  required String id,
  required String name,
  required String kind,
  Value<int> rowid,
});
typedef $$StagesTableUpdateCompanionBuilder = StagesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> kind,
  Value<int> rowid,
});

class $$StagesTableFilterComposer
    extends Composer<_$AppDatabase, $StagesTable> {
  $$StagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StagesTableOrderingComposer
    extends Composer<_$AppDatabase, $StagesTable> {
  $$StagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $StagesTable> {
  $$StagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);
}

class $$StagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StagesTable,
          StageRow,
          $$StagesTableFilterComposer,
          $$StagesTableOrderingComposer,
          $$StagesTableAnnotationComposer,
          $$StagesTableCreateCompanionBuilder,
          $$StagesTableUpdateCompanionBuilder,
          (StageRow, BaseReferences<_$AppDatabase, $StagesTable, StageRow>),
          StageRow,
          PrefetchHooks Function()
        > {
  $$StagesTableTableManager(_$AppDatabase db, $StagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => StagesCompanion(id: id, name: name, kind: kind, rowid: rowid),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String kind,
                Value<int> rowid = const Value.absent(),
              }) => StagesCompanion.insert(
                id: id,
                name: name,
                kind: kind,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StagesTable, StageRow>(table),
                  BaseReferences<_$AppDatabase, $StagesTable, StageRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StagesTable,
      StageRow,
      $$StagesTableFilterComposer,
      $$StagesTableOrderingComposer,
      $$StagesTableAnnotationComposer,
      $$StagesTableCreateCompanionBuilder,
      $$StagesTableUpdateCompanionBuilder,
      (StageRow, BaseReferences<_$AppDatabase, $StagesTable, StageRow>),
      StageRow,
      PrefetchHooks Function()
    >;
typedef $$RoomsTableCreateCompanionBuilder = RoomsCompanion Function({
  required String id,
  required String name,
  required int capacity,
  Value<String> floor,
  Value<int> rowid,
});
typedef $$RoomsTableUpdateCompanionBuilder = RoomsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<int> capacity,
  Value<String> floor,
  Value<int> rowid,
});

class $$RoomsTableFilterComposer extends Composer<_$AppDatabase, $RoomsTable> {
  $$RoomsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get capacity => $composableBuilder(
    column: $table.capacity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get floor => $composableBuilder(
    column: $table.floor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RoomsTableOrderingComposer
    extends Composer<_$AppDatabase, $RoomsTable> {
  $$RoomsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get capacity => $composableBuilder(
    column: $table.capacity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get floor => $composableBuilder(
    column: $table.floor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RoomsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoomsTable> {
  $$RoomsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get capacity =>
      $composableBuilder(column: $table.capacity, builder: (column) => column);

  GeneratedColumn<String> get floor =>
      $composableBuilder(column: $table.floor, builder: (column) => column);
}

class $$RoomsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoomsTable,
          RoomRow,
          $$RoomsTableFilterComposer,
          $$RoomsTableOrderingComposer,
          $$RoomsTableAnnotationComposer,
          $$RoomsTableCreateCompanionBuilder,
          $$RoomsTableUpdateCompanionBuilder,
          (RoomRow, BaseReferences<_$AppDatabase, $RoomsTable, RoomRow>),
          RoomRow,
          PrefetchHooks Function()
        > {
  $$RoomsTableTableManager(_$AppDatabase db, $RoomsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoomsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> capacity = const Value.absent(),
                Value<String> floor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomsCompanion(
                id: id,
                name: name,
                capacity: capacity,
                floor: floor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int capacity,
                Value<String> floor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomsCompanion.insert(
                id: id,
                name: name,
                capacity: capacity,
                floor: floor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoomsTable, RoomRow>(table),
                  BaseReferences<_$AppDatabase, $RoomsTable, RoomRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RoomsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoomsTable,
      RoomRow,
      $$RoomsTableFilterComposer,
      $$RoomsTableOrderingComposer,
      $$RoomsTableAnnotationComposer,
      $$RoomsTableCreateCompanionBuilder,
      $$RoomsTableUpdateCompanionBuilder,
      (RoomRow, BaseReferences<_$AppDatabase, $RoomsTable, RoomRow>),
      RoomRow,
      PrefetchHooks Function()
    >;
typedef $$MasterclassAvailabilitiesTableCreateCompanionBuilder =
    MasterclassAvailabilitiesCompanion Function({
      required String sessionId,
      required int capacity,
      required int bookedByOthers,
      Value<int> waitlistCount,
      Value<bool> waitlistEnabled,
      Value<DateTime?> updatedAt,
      Value<int> rowid,
    });
typedef $$MasterclassAvailabilitiesTableUpdateCompanionBuilder =
    MasterclassAvailabilitiesCompanion Function({
      Value<String> sessionId,
      Value<int> capacity,
      Value<int> bookedByOthers,
      Value<int> waitlistCount,
      Value<bool> waitlistEnabled,
      Value<DateTime?> updatedAt,
      Value<int> rowid,
    });

class $$MasterclassAvailabilitiesTableFilterComposer
    extends Composer<_$AppDatabase, $MasterclassAvailabilitiesTable> {
  $$MasterclassAvailabilitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get capacity => $composableBuilder(
    column: $table.capacity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bookedByOthers => $composableBuilder(
    column: $table.bookedByOthers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waitlistCount => $composableBuilder(
    column: $table.waitlistCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get waitlistEnabled => $composableBuilder(
    column: $table.waitlistEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MasterclassAvailabilitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $MasterclassAvailabilitiesTable> {
  $$MasterclassAvailabilitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get capacity => $composableBuilder(
    column: $table.capacity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bookedByOthers => $composableBuilder(
    column: $table.bookedByOthers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waitlistCount => $composableBuilder(
    column: $table.waitlistCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get waitlistEnabled => $composableBuilder(
    column: $table.waitlistEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MasterclassAvailabilitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MasterclassAvailabilitiesTable> {
  $$MasterclassAvailabilitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<int> get capacity =>
      $composableBuilder(column: $table.capacity, builder: (column) => column);

  GeneratedColumn<int> get bookedByOthers => $composableBuilder(
    column: $table.bookedByOthers,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waitlistCount => $composableBuilder(
    column: $table.waitlistCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get waitlistEnabled => $composableBuilder(
    column: $table.waitlistEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MasterclassAvailabilitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MasterclassAvailabilitiesTable,
          MasterclassAvailabilityRow,
          $$MasterclassAvailabilitiesTableFilterComposer,
          $$MasterclassAvailabilitiesTableOrderingComposer,
          $$MasterclassAvailabilitiesTableAnnotationComposer,
          $$MasterclassAvailabilitiesTableCreateCompanionBuilder,
          $$MasterclassAvailabilitiesTableUpdateCompanionBuilder,
          (
            MasterclassAvailabilityRow,
            BaseReferences<
              _$AppDatabase,
              $MasterclassAvailabilitiesTable,
              MasterclassAvailabilityRow
            >,
          ),
          MasterclassAvailabilityRow,
          PrefetchHooks Function()
        > {
  $$MasterclassAvailabilitiesTableTableManager(
    _$AppDatabase db,
    $MasterclassAvailabilitiesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MasterclassAvailabilitiesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MasterclassAvailabilitiesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MasterclassAvailabilitiesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> sessionId = const Value.absent(),
                Value<int> capacity = const Value.absent(),
                Value<int> bookedByOthers = const Value.absent(),
                Value<int> waitlistCount = const Value.absent(),
                Value<bool> waitlistEnabled = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MasterclassAvailabilitiesCompanion(
                sessionId: sessionId,
                capacity: capacity,
                bookedByOthers: bookedByOthers,
                waitlistCount: waitlistCount,
                waitlistEnabled: waitlistEnabled,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sessionId,
                required int capacity,
                required int bookedByOthers,
                Value<int> waitlistCount = const Value.absent(),
                Value<bool> waitlistEnabled = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MasterclassAvailabilitiesCompanion.insert(
                sessionId: sessionId,
                capacity: capacity,
                bookedByOthers: bookedByOthers,
                waitlistCount: waitlistCount,
                waitlistEnabled: waitlistEnabled,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MasterclassAvailabilitiesTable,
                    MasterclassAvailabilityRow
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MasterclassAvailabilitiesTable,
                    MasterclassAvailabilityRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MasterclassAvailabilitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MasterclassAvailabilitiesTable,
      MasterclassAvailabilityRow,
      $$MasterclassAvailabilitiesTableFilterComposer,
      $$MasterclassAvailabilitiesTableOrderingComposer,
      $$MasterclassAvailabilitiesTableAnnotationComposer,
      $$MasterclassAvailabilitiesTableCreateCompanionBuilder,
      $$MasterclassAvailabilitiesTableUpdateCompanionBuilder,
      (
        MasterclassAvailabilityRow,
        BaseReferences<
          _$AppDatabase,
          $MasterclassAvailabilitiesTable,
          MasterclassAvailabilityRow
        >,
      ),
      MasterclassAvailabilityRow,
      PrefetchHooks Function()
    >;
typedef $$AgendaItemsTableCreateCompanionBuilder =
    AgendaItemsCompanion Function({
      required String sessionId,
      required String kind,
      Value<bool> pending,
      Value<int?> waitlistPosition,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$AgendaItemsTableUpdateCompanionBuilder =
    AgendaItemsCompanion Function({
      Value<String> sessionId,
      Value<String> kind,
      Value<bool> pending,
      Value<int?> waitlistPosition,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$AgendaItemsTableFilterComposer
    extends Composer<_$AppDatabase, $AgendaItemsTable> {
  $$AgendaItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waitlistPosition => $composableBuilder(
    column: $table.waitlistPosition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AgendaItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $AgendaItemsTable> {
  $$AgendaItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waitlistPosition => $composableBuilder(
    column: $table.waitlistPosition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AgendaItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AgendaItemsTable> {
  $$AgendaItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<bool> get pending =>
      $composableBuilder(column: $table.pending, builder: (column) => column);

  GeneratedColumn<int> get waitlistPosition => $composableBuilder(
    column: $table.waitlistPosition,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AgendaItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AgendaItemsTable,
          AgendaItemRow,
          $$AgendaItemsTableFilterComposer,
          $$AgendaItemsTableOrderingComposer,
          $$AgendaItemsTableAnnotationComposer,
          $$AgendaItemsTableCreateCompanionBuilder,
          $$AgendaItemsTableUpdateCompanionBuilder,
          (
            AgendaItemRow,
            BaseReferences<_$AppDatabase, $AgendaItemsTable, AgendaItemRow>,
          ),
          AgendaItemRow,
          PrefetchHooks Function()
        > {
  $$AgendaItemsTableTableManager(_$AppDatabase db, $AgendaItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AgendaItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AgendaItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AgendaItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> sessionId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<int?> waitlistPosition = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AgendaItemsCompanion(
                sessionId: sessionId,
                kind: kind,
                pending: pending,
                waitlistPosition: waitlistPosition,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sessionId,
                required String kind,
                Value<bool> pending = const Value.absent(),
                Value<int?> waitlistPosition = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => AgendaItemsCompanion.insert(
                sessionId: sessionId,
                kind: kind,
                pending: pending,
                waitlistPosition: waitlistPosition,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AgendaItemsTable, AgendaItemRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AgendaItemsTable,
                    AgendaItemRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AgendaItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AgendaItemsTable,
      AgendaItemRow,
      $$AgendaItemsTableFilterComposer,
      $$AgendaItemsTableOrderingComposer,
      $$AgendaItemsTableAnnotationComposer,
      $$AgendaItemsTableCreateCompanionBuilder,
      $$AgendaItemsTableUpdateCompanionBuilder,
      (
        AgendaItemRow,
        BaseReferences<_$AppDatabase, $AgendaItemsTable, AgendaItemRow>,
      ),
      AgendaItemRow,
      PrefetchHooks Function()
    >;
typedef $$AttendeesTableCreateCompanionBuilder = AttendeesCompanion Function({
  required String id,
  required String name,
  required String role,
  required String groupId,
  required String colorHex,
  Value<String> interestsJson,
  Value<String> speakerIdsJson,
  Value<String> busyJson,
  Value<String?> photoUrl,
  Value<String?> title,
  Value<String?> company,
  Value<String?> email,
  Value<int> rowid,
});
typedef $$AttendeesTableUpdateCompanionBuilder = AttendeesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> role,
  Value<String> groupId,
  Value<String> colorHex,
  Value<String> interestsJson,
  Value<String> speakerIdsJson,
  Value<String> busyJson,
  Value<String?> photoUrl,
  Value<String?> title,
  Value<String?> company,
  Value<String?> email,
  Value<int> rowid,
});

class $$AttendeesTableFilterComposer
    extends Composer<_$AppDatabase, $AttendeesTable> {
  $$AttendeesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get interestsJson => $composableBuilder(
    column: $table.interestsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speakerIdsJson => $composableBuilder(
    column: $table.speakerIdsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get busyJson => $composableBuilder(
    column: $table.busyJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoUrl => $composableBuilder(
    column: $table.photoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get company => $composableBuilder(
    column: $table.company,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AttendeesTableOrderingComposer
    extends Composer<_$AppDatabase, $AttendeesTable> {
  $$AttendeesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get interestsJson => $composableBuilder(
    column: $table.interestsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speakerIdsJson => $composableBuilder(
    column: $table.speakerIdsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get busyJson => $composableBuilder(
    column: $table.busyJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoUrl => $composableBuilder(
    column: $table.photoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get company => $composableBuilder(
    column: $table.company,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AttendeesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttendeesTable> {
  $$AttendeesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<String> get interestsJson => $composableBuilder(
    column: $table.interestsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get speakerIdsJson => $composableBuilder(
    column: $table.speakerIdsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get busyJson =>
      $composableBuilder(column: $table.busyJson, builder: (column) => column);

  GeneratedColumn<String> get photoUrl =>
      $composableBuilder(column: $table.photoUrl, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get company =>
      $composableBuilder(column: $table.company, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);
}

class $$AttendeesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttendeesTable,
          AttendeeRow,
          $$AttendeesTableFilterComposer,
          $$AttendeesTableOrderingComposer,
          $$AttendeesTableAnnotationComposer,
          $$AttendeesTableCreateCompanionBuilder,
          $$AttendeesTableUpdateCompanionBuilder,
          (
            AttendeeRow,
            BaseReferences<_$AppDatabase, $AttendeesTable, AttendeeRow>,
          ),
          AttendeeRow,
          PrefetchHooks Function()
        > {
  $$AttendeesTableTableManager(_$AppDatabase db, $AttendeesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttendeesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttendeesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttendeesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<String> interestsJson = const Value.absent(),
                Value<String> speakerIdsJson = const Value.absent(),
                Value<String> busyJson = const Value.absent(),
                Value<String?> photoUrl = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> company = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttendeesCompanion(
                id: id,
                name: name,
                role: role,
                groupId: groupId,
                colorHex: colorHex,
                interestsJson: interestsJson,
                speakerIdsJson: speakerIdsJson,
                busyJson: busyJson,
                photoUrl: photoUrl,
                title: title,
                company: company,
                email: email,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String role,
                required String groupId,
                required String colorHex,
                Value<String> interestsJson = const Value.absent(),
                Value<String> speakerIdsJson = const Value.absent(),
                Value<String> busyJson = const Value.absent(),
                Value<String?> photoUrl = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> company = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttendeesCompanion.insert(
                id: id,
                name: name,
                role: role,
                groupId: groupId,
                colorHex: colorHex,
                interestsJson: interestsJson,
                speakerIdsJson: speakerIdsJson,
                busyJson: busyJson,
                photoUrl: photoUrl,
                title: title,
                company: company,
                email: email,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AttendeesTable, AttendeeRow>(table),
                  BaseReferences<_$AppDatabase, $AttendeesTable, AttendeeRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AttendeesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttendeesTable,
      AttendeeRow,
      $$AttendeesTableFilterComposer,
      $$AttendeesTableOrderingComposer,
      $$AttendeesTableAnnotationComposer,
      $$AttendeesTableCreateCompanionBuilder,
      $$AttendeesTableUpdateCompanionBuilder,
      (
        AttendeeRow,
        BaseReferences<_$AppDatabase, $AttendeesTable, AttendeeRow>,
      ),
      AttendeeRow,
      PrefetchHooks Function()
    >;
typedef $$RecommendationsTableCreateCompanionBuilder =
    RecommendationsCompanion Function({
      required String personId,
      Value<String> reasonJson,
      Value<int> score,
      required int rank,
      Value<int> rowid,
    });
typedef $$RecommendationsTableUpdateCompanionBuilder =
    RecommendationsCompanion Function({
      Value<String> personId,
      Value<String> reasonJson,
      Value<int> score,
      Value<int> rank,
      Value<int> rowid,
    });

class $$RecommendationsTableFilterComposer
    extends Composer<_$AppDatabase, $RecommendationsTable> {
  $$RecommendationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reasonJson => $composableBuilder(
    column: $table.reasonJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rank => $composableBuilder(
    column: $table.rank,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RecommendationsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecommendationsTable> {
  $$RecommendationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reasonJson => $composableBuilder(
    column: $table.reasonJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rank => $composableBuilder(
    column: $table.rank,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecommendationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecommendationsTable> {
  $$RecommendationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get personId =>
      $composableBuilder(column: $table.personId, builder: (column) => column);

  GeneratedColumn<String> get reasonJson => $composableBuilder(
    column: $table.reasonJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<int> get rank =>
      $composableBuilder(column: $table.rank, builder: (column) => column);
}

class $$RecommendationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecommendationsTable,
          RecommendationRow,
          $$RecommendationsTableFilterComposer,
          $$RecommendationsTableOrderingComposer,
          $$RecommendationsTableAnnotationComposer,
          $$RecommendationsTableCreateCompanionBuilder,
          $$RecommendationsTableUpdateCompanionBuilder,
          (
            RecommendationRow,
            BaseReferences<
              _$AppDatabase,
              $RecommendationsTable,
              RecommendationRow
            >,
          ),
          RecommendationRow,
          PrefetchHooks Function()
        > {
  $$RecommendationsTableTableManager(
    _$AppDatabase db,
    $RecommendationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecommendationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecommendationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecommendationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> personId = const Value.absent(),
                Value<String> reasonJson = const Value.absent(),
                Value<int> score = const Value.absent(),
                Value<int> rank = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecommendationsCompanion(
                personId: personId,
                reasonJson: reasonJson,
                score: score,
                rank: rank,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String personId,
                Value<String> reasonJson = const Value.absent(),
                Value<int> score = const Value.absent(),
                required int rank,
                Value<int> rowid = const Value.absent(),
              }) => RecommendationsCompanion.insert(
                personId: personId,
                reasonJson: reasonJson,
                score: score,
                rank: rank,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecommendationsTable, RecommendationRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $RecommendationsTable,
                    RecommendationRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RecommendationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecommendationsTable,
      RecommendationRow,
      $$RecommendationsTableFilterComposer,
      $$RecommendationsTableOrderingComposer,
      $$RecommendationsTableAnnotationComposer,
      $$RecommendationsTableCreateCompanionBuilder,
      $$RecommendationsTableUpdateCompanionBuilder,
      (
        RecommendationRow,
        BaseReferences<_$AppDatabase, $RecommendationsTable, RecommendationRow>,
      ),
      RecommendationRow,
      PrefetchHooks Function()
    >;
typedef $$MeetingsTableCreateCompanionBuilder = MeetingsCompanion Function({
  required String id,
  required String personId,
  required String direction,
  required String status,
  required int startMin,
  required String location,
  Value<String?> locationId,
  Value<String> note,
  Value<int?> tableNo,
  Value<int> durationMin,
  Value<int> unreadCount,
  Value<bool> pending,
  Value<DateTime?> updatedAt,
  Value<int> rowid,
});
typedef $$MeetingsTableUpdateCompanionBuilder = MeetingsCompanion Function({
  Value<String> id,
  Value<String> personId,
  Value<String> direction,
  Value<String> status,
  Value<int> startMin,
  Value<String> location,
  Value<String?> locationId,
  Value<String> note,
  Value<int?> tableNo,
  Value<int> durationMin,
  Value<int> unreadCount,
  Value<bool> pending,
  Value<DateTime?> updatedAt,
  Value<int> rowid,
});

class $$MeetingsTableFilterComposer
    extends Composer<_$AppDatabase, $MeetingsTable> {
  $$MeetingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMin => $composableBuilder(
    column: $table.startMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locationId => $composableBuilder(
    column: $table.locationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tableNo => $composableBuilder(
    column: $table.tableNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMin => $composableBuilder(
    column: $table.durationMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unreadCount => $composableBuilder(
    column: $table.unreadCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MeetingsTableOrderingComposer
    extends Composer<_$AppDatabase, $MeetingsTable> {
  $$MeetingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direction => $composableBuilder(
    column: $table.direction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMin => $composableBuilder(
    column: $table.startMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locationId => $composableBuilder(
    column: $table.locationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tableNo => $composableBuilder(
    column: $table.tableNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMin => $composableBuilder(
    column: $table.durationMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unreadCount => $composableBuilder(
    column: $table.unreadCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MeetingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MeetingsTable> {
  $$MeetingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get personId =>
      $composableBuilder(column: $table.personId, builder: (column) => column);

  GeneratedColumn<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get startMin =>
      $composableBuilder(column: $table.startMin, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<String> get locationId => $composableBuilder(
    column: $table.locationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get tableNo =>
      $composableBuilder(column: $table.tableNo, builder: (column) => column);

  GeneratedColumn<int> get durationMin => $composableBuilder(
    column: $table.durationMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unreadCount => $composableBuilder(
    column: $table.unreadCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pending =>
      $composableBuilder(column: $table.pending, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MeetingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MeetingsTable,
          MeetingRow,
          $$MeetingsTableFilterComposer,
          $$MeetingsTableOrderingComposer,
          $$MeetingsTableAnnotationComposer,
          $$MeetingsTableCreateCompanionBuilder,
          $$MeetingsTableUpdateCompanionBuilder,
          (
            MeetingRow,
            BaseReferences<_$AppDatabase, $MeetingsTable, MeetingRow>,
          ),
          MeetingRow,
          PrefetchHooks Function()
        > {
  $$MeetingsTableTableManager(_$AppDatabase db, $MeetingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MeetingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MeetingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MeetingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> personId = const Value.absent(),
                Value<String> direction = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> startMin = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<String?> locationId = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int?> tableNo = const Value.absent(),
                Value<int> durationMin = const Value.absent(),
                Value<int> unreadCount = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeetingsCompanion(
                id: id,
                personId: personId,
                direction: direction,
                status: status,
                startMin: startMin,
                location: location,
                locationId: locationId,
                note: note,
                tableNo: tableNo,
                durationMin: durationMin,
                unreadCount: unreadCount,
                pending: pending,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String personId,
                required String direction,
                required String status,
                required int startMin,
                required String location,
                Value<String?> locationId = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int?> tableNo = const Value.absent(),
                Value<int> durationMin = const Value.absent(),
                Value<int> unreadCount = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeetingsCompanion.insert(
                id: id,
                personId: personId,
                direction: direction,
                status: status,
                startMin: startMin,
                location: location,
                locationId: locationId,
                note: note,
                tableNo: tableNo,
                durationMin: durationMin,
                unreadCount: unreadCount,
                pending: pending,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MeetingsTable, MeetingRow>(table),
                  BaseReferences<_$AppDatabase, $MeetingsTable, MeetingRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MeetingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MeetingsTable,
      MeetingRow,
      $$MeetingsTableFilterComposer,
      $$MeetingsTableOrderingComposer,
      $$MeetingsTableAnnotationComposer,
      $$MeetingsTableCreateCompanionBuilder,
      $$MeetingsTableUpdateCompanionBuilder,
      (MeetingRow, BaseReferences<_$AppDatabase, $MeetingsTable, MeetingRow>),
      MeetingRow,
      PrefetchHooks Function()
    >;
typedef $$ChatMessagesTableCreateCompanionBuilder =
    ChatMessagesCompanion Function({
      required String id,
      required String meetingId,
      required bool fromMe,
      Value<String> kind,
      required String body,
      required DateTime sentAt,
      Value<DateTime?> readAt,
      Value<bool> pending,
      Value<int> rowid,
    });
typedef $$ChatMessagesTableUpdateCompanionBuilder =
    ChatMessagesCompanion Function({
      Value<String> id,
      Value<String> meetingId,
      Value<bool> fromMe,
      Value<String> kind,
      Value<String> body,
      Value<DateTime> sentAt,
      Value<DateTime?> readAt,
      Value<bool> pending,
      Value<int> rowid,
    });

class $$ChatMessagesTableFilterComposer
    extends Composer<_$AppDatabase, $ChatMessagesTable> {
  $$ChatMessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meetingId => $composableBuilder(
    column: $table.meetingId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get fromMe => $composableBuilder(
    column: $table.fromMe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sentAt => $composableBuilder(
    column: $table.sentAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChatMessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $ChatMessagesTable> {
  $$ChatMessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meetingId => $composableBuilder(
    column: $table.meetingId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get fromMe => $composableBuilder(
    column: $table.fromMe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sentAt => $composableBuilder(
    column: $table.sentAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChatMessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChatMessagesTable> {
  $$ChatMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get meetingId =>
      $composableBuilder(column: $table.meetingId, builder: (column) => column);

  GeneratedColumn<bool> get fromMe =>
      $composableBuilder(column: $table.fromMe, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<DateTime> get sentAt =>
      $composableBuilder(column: $table.sentAt, builder: (column) => column);

  GeneratedColumn<DateTime> get readAt =>
      $composableBuilder(column: $table.readAt, builder: (column) => column);

  GeneratedColumn<bool> get pending =>
      $composableBuilder(column: $table.pending, builder: (column) => column);
}

class $$ChatMessagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChatMessagesTable,
          ChatMessageRow,
          $$ChatMessagesTableFilterComposer,
          $$ChatMessagesTableOrderingComposer,
          $$ChatMessagesTableAnnotationComposer,
          $$ChatMessagesTableCreateCompanionBuilder,
          $$ChatMessagesTableUpdateCompanionBuilder,
          (
            ChatMessageRow,
            BaseReferences<_$AppDatabase, $ChatMessagesTable, ChatMessageRow>,
          ),
          ChatMessageRow,
          PrefetchHooks Function()
        > {
  $$ChatMessagesTableTableManager(_$AppDatabase db, $ChatMessagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatMessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatMessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> meetingId = const Value.absent(),
                Value<bool> fromMe = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<DateTime> sentAt = const Value.absent(),
                Value<DateTime?> readAt = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatMessagesCompanion(
                id: id,
                meetingId: meetingId,
                fromMe: fromMe,
                kind: kind,
                body: body,
                sentAt: sentAt,
                readAt: readAt,
                pending: pending,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String meetingId,
                required bool fromMe,
                Value<String> kind = const Value.absent(),
                required String body,
                required DateTime sentAt,
                Value<DateTime?> readAt = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChatMessagesCompanion.insert(
                id: id,
                meetingId: meetingId,
                fromMe: fromMe,
                kind: kind,
                body: body,
                sentAt: sentAt,
                readAt: readAt,
                pending: pending,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChatMessagesTable, ChatMessageRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ChatMessagesTable,
                    ChatMessageRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChatMessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChatMessagesTable,
      ChatMessageRow,
      $$ChatMessagesTableFilterComposer,
      $$ChatMessagesTableOrderingComposer,
      $$ChatMessagesTableAnnotationComposer,
      $$ChatMessagesTableCreateCompanionBuilder,
      $$ChatMessagesTableUpdateCompanionBuilder,
      (
        ChatMessageRow,
        BaseReferences<_$AppDatabase, $ChatMessagesTable, ChatMessageRow>,
      ),
      ChatMessageRow,
      PrefetchHooks Function()
    >;
typedef $$InboxItemsTableCreateCompanionBuilder = InboxItemsCompanion Function({
  required String id,
  required String kind,
  required String title,
  required String body,
  required String atLabel,
  required DateTime createdAt,
  Value<bool> read,
  Value<String?> sessionId,
  Value<String?> personId,
  Value<String?> sponsor,
  Value<String?> deepLink,
  Value<String?> pushId,
  Value<int> rowid,
});
typedef $$InboxItemsTableUpdateCompanionBuilder = InboxItemsCompanion Function({
  Value<String> id,
  Value<String> kind,
  Value<String> title,
  Value<String> body,
  Value<String> atLabel,
  Value<DateTime> createdAt,
  Value<bool> read,
  Value<String?> sessionId,
  Value<String?> personId,
  Value<String?> sponsor,
  Value<String?> deepLink,
  Value<String?> pushId,
  Value<int> rowid,
});

class $$InboxItemsTableFilterComposer
    extends Composer<_$AppDatabase, $InboxItemsTable> {
  $$InboxItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get atLabel => $composableBuilder(
    column: $table.atLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get read => $composableBuilder(
    column: $table.read,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sponsor => $composableBuilder(
    column: $table.sponsor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deepLink => $composableBuilder(
    column: $table.deepLink,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pushId => $composableBuilder(
    column: $table.pushId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InboxItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $InboxItemsTable> {
  $$InboxItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get atLabel => $composableBuilder(
    column: $table.atLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get read => $composableBuilder(
    column: $table.read,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sponsor => $composableBuilder(
    column: $table.sponsor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deepLink => $composableBuilder(
    column: $table.deepLink,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pushId => $composableBuilder(
    column: $table.pushId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InboxItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InboxItemsTable> {
  $$InboxItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get atLabel =>
      $composableBuilder(column: $table.atLabel, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get read =>
      $composableBuilder(column: $table.read, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get personId =>
      $composableBuilder(column: $table.personId, builder: (column) => column);

  GeneratedColumn<String> get sponsor =>
      $composableBuilder(column: $table.sponsor, builder: (column) => column);

  GeneratedColumn<String> get deepLink =>
      $composableBuilder(column: $table.deepLink, builder: (column) => column);

  GeneratedColumn<String> get pushId =>
      $composableBuilder(column: $table.pushId, builder: (column) => column);
}

class $$InboxItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InboxItemsTable,
          InboxItemRow,
          $$InboxItemsTableFilterComposer,
          $$InboxItemsTableOrderingComposer,
          $$InboxItemsTableAnnotationComposer,
          $$InboxItemsTableCreateCompanionBuilder,
          $$InboxItemsTableUpdateCompanionBuilder,
          (
            InboxItemRow,
            BaseReferences<_$AppDatabase, $InboxItemsTable, InboxItemRow>,
          ),
          InboxItemRow,
          PrefetchHooks Function()
        > {
  $$InboxItemsTableTableManager(_$AppDatabase db, $InboxItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InboxItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InboxItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InboxItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> atLabel = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> read = const Value.absent(),
                Value<String?> sessionId = const Value.absent(),
                Value<String?> personId = const Value.absent(),
                Value<String?> sponsor = const Value.absent(),
                Value<String?> deepLink = const Value.absent(),
                Value<String?> pushId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InboxItemsCompanion(
                id: id,
                kind: kind,
                title: title,
                body: body,
                atLabel: atLabel,
                createdAt: createdAt,
                read: read,
                sessionId: sessionId,
                personId: personId,
                sponsor: sponsor,
                deepLink: deepLink,
                pushId: pushId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kind,
                required String title,
                required String body,
                required String atLabel,
                required DateTime createdAt,
                Value<bool> read = const Value.absent(),
                Value<String?> sessionId = const Value.absent(),
                Value<String?> personId = const Value.absent(),
                Value<String?> sponsor = const Value.absent(),
                Value<String?> deepLink = const Value.absent(),
                Value<String?> pushId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InboxItemsCompanion.insert(
                id: id,
                kind: kind,
                title: title,
                body: body,
                atLabel: atLabel,
                createdAt: createdAt,
                read: read,
                sessionId: sessionId,
                personId: personId,
                sponsor: sponsor,
                deepLink: deepLink,
                pushId: pushId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InboxItemsTable, InboxItemRow>(table),
                  BaseReferences<_$AppDatabase, $InboxItemsTable, InboxItemRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InboxItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InboxItemsTable,
      InboxItemRow,
      $$InboxItemsTableFilterComposer,
      $$InboxItemsTableOrderingComposer,
      $$InboxItemsTableAnnotationComposer,
      $$InboxItemsTableCreateCompanionBuilder,
      $$InboxItemsTableUpdateCompanionBuilder,
      (
        InboxItemRow,
        BaseReferences<_$AppDatabase, $InboxItemsTable, InboxItemRow>,
      ),
      InboxItemRow,
      PrefetchHooks Function()
    >;
typedef $$RatingsTableCreateCompanionBuilder = RatingsCompanion Function({
  required String sessionId,
  required int stars,
  Value<String> tagsJson,
  Value<String> feedback,
  Value<bool> anonymous,
  Value<bool> pending,
  Value<int> rowid,
});
typedef $$RatingsTableUpdateCompanionBuilder = RatingsCompanion Function({
  Value<String> sessionId,
  Value<int> stars,
  Value<String> tagsJson,
  Value<String> feedback,
  Value<bool> anonymous,
  Value<bool> pending,
  Value<int> rowid,
});

class $$RatingsTableFilterComposer
    extends Composer<_$AppDatabase, $RatingsTable> {
  $$RatingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stars => $composableBuilder(
    column: $table.stars,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get feedback => $composableBuilder(
    column: $table.feedback,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get anonymous => $composableBuilder(
    column: $table.anonymous,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RatingsTableOrderingComposer
    extends Composer<_$AppDatabase, $RatingsTable> {
  $$RatingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stars => $composableBuilder(
    column: $table.stars,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feedback => $composableBuilder(
    column: $table.feedback,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get anonymous => $composableBuilder(
    column: $table.anonymous,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RatingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RatingsTable> {
  $$RatingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<int> get stars =>
      $composableBuilder(column: $table.stars, builder: (column) => column);

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<String> get feedback =>
      $composableBuilder(column: $table.feedback, builder: (column) => column);

  GeneratedColumn<bool> get anonymous =>
      $composableBuilder(column: $table.anonymous, builder: (column) => column);

  GeneratedColumn<bool> get pending =>
      $composableBuilder(column: $table.pending, builder: (column) => column);
}

class $$RatingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RatingsTable,
          RatingRow,
          $$RatingsTableFilterComposer,
          $$RatingsTableOrderingComposer,
          $$RatingsTableAnnotationComposer,
          $$RatingsTableCreateCompanionBuilder,
          $$RatingsTableUpdateCompanionBuilder,
          (RatingRow, BaseReferences<_$AppDatabase, $RatingsTable, RatingRow>),
          RatingRow,
          PrefetchHooks Function()
        > {
  $$RatingsTableTableManager(_$AppDatabase db, $RatingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RatingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RatingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RatingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> sessionId = const Value.absent(),
                Value<int> stars = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<String> feedback = const Value.absent(),
                Value<bool> anonymous = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RatingsCompanion(
                sessionId: sessionId,
                stars: stars,
                tagsJson: tagsJson,
                feedback: feedback,
                anonymous: anonymous,
                pending: pending,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sessionId,
                required int stars,
                Value<String> tagsJson = const Value.absent(),
                Value<String> feedback = const Value.absent(),
                Value<bool> anonymous = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RatingsCompanion.insert(
                sessionId: sessionId,
                stars: stars,
                tagsJson: tagsJson,
                feedback: feedback,
                anonymous: anonymous,
                pending: pending,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RatingsTable, RatingRow>(table),
                  BaseReferences<_$AppDatabase, $RatingsTable, RatingRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RatingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RatingsTable,
      RatingRow,
      $$RatingsTableFilterComposer,
      $$RatingsTableOrderingComposer,
      $$RatingsTableAnnotationComposer,
      $$RatingsTableCreateCompanionBuilder,
      $$RatingsTableUpdateCompanionBuilder,
      (RatingRow, BaseReferences<_$AppDatabase, $RatingsTable, RatingRow>),
      RatingRow,
      PrefetchHooks Function()
    >;
typedef $$ContactsTableCreateCompanionBuilder = ContactsCompanion Function({
  required String personId,
  required DateTime metAt,
  Value<String> source,
  Value<String?> note,
  Value<bool> pending,
  Value<int> rowid,
});
typedef $$ContactsTableUpdateCompanionBuilder = ContactsCompanion Function({
  Value<String> personId,
  Value<DateTime> metAt,
  Value<String> source,
  Value<String?> note,
  Value<bool> pending,
  Value<int> rowid,
});

class $$ContactsTableFilterComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get metAt => $composableBuilder(
    column: $table.metAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ContactsTableOrderingComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get metAt => $composableBuilder(
    column: $table.metAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContactsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContactsTable> {
  $$ContactsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get personId =>
      $composableBuilder(column: $table.personId, builder: (column) => column);

  GeneratedColumn<DateTime> get metAt =>
      $composableBuilder(column: $table.metAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get pending =>
      $composableBuilder(column: $table.pending, builder: (column) => column);
}

class $$ContactsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContactsTable,
          ContactRow,
          $$ContactsTableFilterComposer,
          $$ContactsTableOrderingComposer,
          $$ContactsTableAnnotationComposer,
          $$ContactsTableCreateCompanionBuilder,
          $$ContactsTableUpdateCompanionBuilder,
          (
            ContactRow,
            BaseReferences<_$AppDatabase, $ContactsTable, ContactRow>,
          ),
          ContactRow,
          PrefetchHooks Function()
        > {
  $$ContactsTableTableManager(_$AppDatabase db, $ContactsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContactsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContactsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContactsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> personId = const Value.absent(),
                Value<DateTime> metAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContactsCompanion(
                personId: personId,
                metAt: metAt,
                source: source,
                note: note,
                pending: pending,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String personId,
                required DateTime metAt,
                Value<String> source = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContactsCompanion.insert(
                personId: personId,
                metAt: metAt,
                source: source,
                note: note,
                pending: pending,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContactsTable, ContactRow>(table),
                  BaseReferences<_$AppDatabase, $ContactsTable, ContactRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ContactsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContactsTable,
      ContactRow,
      $$ContactsTableFilterComposer,
      $$ContactsTableOrderingComposer,
      $$ContactsTableAnnotationComposer,
      $$ContactsTableCreateCompanionBuilder,
      $$ContactsTableUpdateCompanionBuilder,
      (ContactRow, BaseReferences<_$AppDatabase, $ContactsTable, ContactRow>),
      ContactRow,
      PrefetchHooks Function()
    >;
typedef $$LeadsTableCreateCompanionBuilder = LeadsCompanion Function({
  required String id,
  required String json,
  required DateTime scannedAt,
  Value<bool> pending,
  Value<int> rowid,
});
typedef $$LeadsTableUpdateCompanionBuilder = LeadsCompanion Function({
  Value<String> id,
  Value<String> json,
  Value<DateTime> scannedAt,
  Value<bool> pending,
  Value<int> rowid,
});

class $$LeadsTableFilterComposer extends Composer<_$AppDatabase, $LeadsTable> {
  $$LeadsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scannedAt => $composableBuilder(
    column: $table.scannedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LeadsTableOrderingComposer
    extends Composer<_$AppDatabase, $LeadsTable> {
  $$LeadsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scannedAt => $composableBuilder(
    column: $table.scannedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pending => $composableBuilder(
    column: $table.pending,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LeadsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LeadsTable> {
  $$LeadsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get json =>
      $composableBuilder(column: $table.json, builder: (column) => column);

  GeneratedColumn<DateTime> get scannedAt =>
      $composableBuilder(column: $table.scannedAt, builder: (column) => column);

  GeneratedColumn<bool> get pending =>
      $composableBuilder(column: $table.pending, builder: (column) => column);
}

class $$LeadsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LeadsTable,
          LeadRow,
          $$LeadsTableFilterComposer,
          $$LeadsTableOrderingComposer,
          $$LeadsTableAnnotationComposer,
          $$LeadsTableCreateCompanionBuilder,
          $$LeadsTableUpdateCompanionBuilder,
          (LeadRow, BaseReferences<_$AppDatabase, $LeadsTable, LeadRow>),
          LeadRow,
          PrefetchHooks Function()
        > {
  $$LeadsTableTableManager(_$AppDatabase db, $LeadsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LeadsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LeadsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LeadsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> json = const Value.absent(),
                Value<DateTime> scannedAt = const Value.absent(),
                Value<bool> pending = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LeadsCompanion(
                id: id,
                json: json,
                scannedAt: scannedAt,
                pending: pending,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String json,
                required DateTime scannedAt,
                Value<bool> pending = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LeadsCompanion.insert(
                id: id,
                json: json,
                scannedAt: scannedAt,
                pending: pending,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LeadsTable, LeadRow>(table),
                  BaseReferences<_$AppDatabase, $LeadsTable, LeadRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LeadsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LeadsTable,
      LeadRow,
      $$LeadsTableFilterComposer,
      $$LeadsTableOrderingComposer,
      $$LeadsTableAnnotationComposer,
      $$LeadsTableCreateCompanionBuilder,
      $$LeadsTableUpdateCompanionBuilder,
      (LeadRow, BaseReferences<_$AppDatabase, $LeadsTable, LeadRow>),
      LeadRow,
      PrefetchHooks Function()
    >;
typedef $$ContentDocsTableCreateCompanionBuilder =
    ContentDocsCompanion Function({
      required String key,
      required String json,
      Value<String?> etag,
      Value<int> version,
      Value<DateTime?> updatedAt,
      Value<int> rowid,
    });
typedef $$ContentDocsTableUpdateCompanionBuilder =
    ContentDocsCompanion Function({
      Value<String> key,
      Value<String> json,
      Value<String?> etag,
      Value<int> version,
      Value<DateTime?> updatedAt,
      Value<int> rowid,
    });

class $$ContentDocsTableFilterComposer
    extends Composer<_$AppDatabase, $ContentDocsTable> {
  $$ContentDocsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get etag => $composableBuilder(
    column: $table.etag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ContentDocsTableOrderingComposer
    extends Composer<_$AppDatabase, $ContentDocsTable> {
  $$ContentDocsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get etag => $composableBuilder(
    column: $table.etag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContentDocsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContentDocsTable> {
  $$ContentDocsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get json =>
      $composableBuilder(column: $table.json, builder: (column) => column);

  GeneratedColumn<String> get etag =>
      $composableBuilder(column: $table.etag, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ContentDocsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContentDocsTable,
          ContentDocRow,
          $$ContentDocsTableFilterComposer,
          $$ContentDocsTableOrderingComposer,
          $$ContentDocsTableAnnotationComposer,
          $$ContentDocsTableCreateCompanionBuilder,
          $$ContentDocsTableUpdateCompanionBuilder,
          (
            ContentDocRow,
            BaseReferences<_$AppDatabase, $ContentDocsTable, ContentDocRow>,
          ),
          ContentDocRow,
          PrefetchHooks Function()
        > {
  $$ContentDocsTableTableManager(_$AppDatabase db, $ContentDocsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContentDocsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContentDocsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContentDocsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> json = const Value.absent(),
                Value<String?> etag = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContentDocsCompanion(
                key: key,
                json: json,
                etag: etag,
                version: version,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String json,
                Value<String?> etag = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContentDocsCompanion.insert(
                key: key,
                json: json,
                etag: etag,
                version: version,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContentDocsTable, ContentDocRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ContentDocsTable,
                    ContentDocRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ContentDocsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContentDocsTable,
      ContentDocRow,
      $$ContentDocsTableFilterComposer,
      $$ContentDocsTableOrderingComposer,
      $$ContentDocsTableAnnotationComposer,
      $$ContentDocsTableCreateCompanionBuilder,
      $$ContentDocsTableUpdateCompanionBuilder,
      (
        ContentDocRow,
        BaseReferences<_$AppDatabase, $ContentDocsTable, ContentDocRow>,
      ),
      ContentDocRow,
      PrefetchHooks Function()
    >;
typedef $$KvTableCreateCompanionBuilder = KvCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$KvTableUpdateCompanionBuilder = KvCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$KvTableFilterComposer extends Composer<_$AppDatabase, $KvTable> {
  $$KvTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$KvTableOrderingComposer extends Composer<_$AppDatabase, $KvTable> {
  $$KvTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KvTableAnnotationComposer extends Composer<_$AppDatabase, $KvTable> {
  $$KvTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$KvTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KvTable,
          KvRow,
          $$KvTableFilterComposer,
          $$KvTableOrderingComposer,
          $$KvTableAnnotationComposer,
          $$KvTableCreateCompanionBuilder,
          $$KvTableUpdateCompanionBuilder,
          (KvRow, BaseReferences<_$AppDatabase, $KvTable, KvRow>),
          KvRow,
          PrefetchHooks Function()
        > {
  $$KvTableTableManager(_$AppDatabase db, $KvTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KvTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KvTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KvTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => KvCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => KvCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KvTable, KvRow>(table),
                  BaseReferences<_$AppDatabase, $KvTable, KvRow>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$KvTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KvTable,
      KvRow,
      $$KvTableFilterComposer,
      $$KvTableOrderingComposer,
      $$KvTableAnnotationComposer,
      $$KvTableCreateCompanionBuilder,
      $$KvTableUpdateCompanionBuilder,
      (KvRow, BaseReferences<_$AppDatabase, $KvTable, KvRow>),
      KvRow,
      PrefetchHooks Function()
    >;
typedef $$OutboxTableCreateCompanionBuilder = OutboxCompanion Function({
  required String id,
  required DateTime createdAt,
  required String method,
  required String path,
  Value<String?> bodyJson,
  Value<String?> tag,
  Value<int> priority,
  Value<int> attempts,
  required DateTime nextAttemptAt,
  Value<String> status,
  Value<String?> lastError,
  Value<int> rowid,
});
typedef $$OutboxTableUpdateCompanionBuilder = OutboxCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<String> method,
  Value<String> path,
  Value<String?> bodyJson,
  Value<String?> tag,
  Value<int> priority,
  Value<int> attempts,
  Value<DateTime> nextAttemptAt,
  Value<String> status,
  Value<String?> lastError,
  Value<int> rowid,
});

class $$OutboxTableFilterComposer
    extends Composer<_$AppDatabase, $OutboxTable> {
  $$OutboxTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bodyJson => $composableBuilder(
    column: $table.bodyJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutboxTableOrderingComposer
    extends Composer<_$AppDatabase, $OutboxTable> {
  $$OutboxTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bodyJson => $composableBuilder(
    column: $table.bodyJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutboxTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutboxTable> {
  $$OutboxTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<String> get bodyJson =>
      $composableBuilder(column: $table.bodyJson, builder: (column) => column);

  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);
}

class $$OutboxTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutboxTable,
          OutboxRow,
          $$OutboxTableFilterComposer,
          $$OutboxTableOrderingComposer,
          $$OutboxTableAnnotationComposer,
          $$OutboxTableCreateCompanionBuilder,
          $$OutboxTableUpdateCompanionBuilder,
          (OutboxRow, BaseReferences<_$AppDatabase, $OutboxTable, OutboxRow>),
          OutboxRow,
          PrefetchHooks Function()
        > {
  $$OutboxTableTableManager(_$AppDatabase db, $OutboxTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutboxTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutboxTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutboxTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<String?> bodyJson = const Value.absent(),
                Value<String?> tag = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<DateTime> nextAttemptAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxCompanion(
                id: id,
                createdAt: createdAt,
                method: method,
                path: path,
                bodyJson: bodyJson,
                tag: tag,
                priority: priority,
                attempts: attempts,
                nextAttemptAt: nextAttemptAt,
                status: status,
                lastError: lastError,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required String method,
                required String path,
                Value<String?> bodyJson = const Value.absent(),
                Value<String?> tag = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                required DateTime nextAttemptAt,
                Value<String> status = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxCompanion.insert(
                id: id,
                createdAt: createdAt,
                method: method,
                path: path,
                bodyJson: bodyJson,
                tag: tag,
                priority: priority,
                attempts: attempts,
                nextAttemptAt: nextAttemptAt,
                status: status,
                lastError: lastError,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OutboxTable, OutboxRow>(table),
                  BaseReferences<_$AppDatabase, $OutboxTable, OutboxRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutboxTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutboxTable,
      OutboxRow,
      $$OutboxTableFilterComposer,
      $$OutboxTableOrderingComposer,
      $$OutboxTableAnnotationComposer,
      $$OutboxTableCreateCompanionBuilder,
      $$OutboxTableUpdateCompanionBuilder,
      (OutboxRow, BaseReferences<_$AppDatabase, $OutboxTable, OutboxRow>),
      OutboxRow,
      PrefetchHooks Function()
    >;
typedef $$SyncStateTableCreateCompanionBuilder = SyncStateCompanion Function({
  required String collection,
  Value<String?> etag,
  Value<DateTime?> updatedSince,
  Value<DateTime?> lastSyncedAt,
  Value<int> version,
  Value<int> rowid,
});
typedef $$SyncStateTableUpdateCompanionBuilder = SyncStateCompanion Function({
  Value<String> collection,
  Value<String?> etag,
  Value<DateTime?> updatedSince,
  Value<DateTime?> lastSyncedAt,
  Value<int> version,
  Value<int> rowid,
});

class $$SyncStateTableFilterComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get collection => $composableBuilder(
    column: $table.collection,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get etag => $composableBuilder(
    column: $table.etag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedSince => $composableBuilder(
    column: $table.updatedSince,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncStateTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get collection => $composableBuilder(
    column: $table.collection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get etag => $composableBuilder(
    column: $table.etag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedSince => $composableBuilder(
    column: $table.updatedSince,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get collection => $composableBuilder(
    column: $table.collection,
    builder: (column) => column,
  );

  GeneratedColumn<String> get etag =>
      $composableBuilder(column: $table.etag, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedSince => $composableBuilder(
    column: $table.updatedSince,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);
}

class $$SyncStateTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncStateTable,
          SyncStateData,
          $$SyncStateTableFilterComposer,
          $$SyncStateTableOrderingComposer,
          $$SyncStateTableAnnotationComposer,
          $$SyncStateTableCreateCompanionBuilder,
          $$SyncStateTableUpdateCompanionBuilder,
          (
            SyncStateData,
            BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateData>,
          ),
          SyncStateData,
          PrefetchHooks Function()
        > {
  $$SyncStateTableTableManager(_$AppDatabase db, $SyncStateTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> collection = const Value.absent(),
                Value<String?> etag = const Value.absent(),
                Value<DateTime?> updatedSince = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStateCompanion(
                collection: collection,
                etag: etag,
                updatedSince: updatedSince,
                lastSyncedAt: lastSyncedAt,
                version: version,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String collection,
                Value<String?> etag = const Value.absent(),
                Value<DateTime?> updatedSince = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStateCompanion.insert(
                collection: collection,
                etag: etag,
                updatedSince: updatedSince,
                lastSyncedAt: lastSyncedAt,
                version: version,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncStateTable, SyncStateData>(table),
                  BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncStateTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncStateTable,
      SyncStateData,
      $$SyncStateTableFilterComposer,
      $$SyncStateTableOrderingComposer,
      $$SyncStateTableAnnotationComposer,
      $$SyncStateTableCreateCompanionBuilder,
      $$SyncStateTableUpdateCompanionBuilder,
      (
        SyncStateData,
        BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateData>,
      ),
      SyncStateData,
      PrefetchHooks Function()
    >;
typedef $$AnalyticsEventsTableCreateCompanionBuilder =
    AnalyticsEventsCompanion Function({
      Value<int> id,
      required String kind,
      Value<String?> refId,
      Value<int> n,
      Value<DateTime?> minute,
      Value<String?> metaJson,
      required DateTime occurredAt,
    });
typedef $$AnalyticsEventsTableUpdateCompanionBuilder =
    AnalyticsEventsCompanion Function({
      Value<int> id,
      Value<String> kind,
      Value<String?> refId,
      Value<int> n,
      Value<DateTime?> minute,
      Value<String?> metaJson,
      Value<DateTime> occurredAt,
    });

class $$AnalyticsEventsTableFilterComposer
    extends Composer<_$AppDatabase, $AnalyticsEventsTable> {
  $$AnalyticsEventsTableFilterComposer({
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

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get n => $composableBuilder(
    column: $table.n,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metaJson => $composableBuilder(
    column: $table.metaJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AnalyticsEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $AnalyticsEventsTable> {
  $$AnalyticsEventsTableOrderingComposer({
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

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get n => $composableBuilder(
    column: $table.n,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metaJson => $composableBuilder(
    column: $table.metaJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AnalyticsEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnalyticsEventsTable> {
  $$AnalyticsEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get refId =>
      $composableBuilder(column: $table.refId, builder: (column) => column);

  GeneratedColumn<int> get n =>
      $composableBuilder(column: $table.n, builder: (column) => column);

  GeneratedColumn<DateTime> get minute =>
      $composableBuilder(column: $table.minute, builder: (column) => column);

  GeneratedColumn<String> get metaJson =>
      $composableBuilder(column: $table.metaJson, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );
}

class $$AnalyticsEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnalyticsEventsTable,
          AnalyticsEventRow,
          $$AnalyticsEventsTableFilterComposer,
          $$AnalyticsEventsTableOrderingComposer,
          $$AnalyticsEventsTableAnnotationComposer,
          $$AnalyticsEventsTableCreateCompanionBuilder,
          $$AnalyticsEventsTableUpdateCompanionBuilder,
          (
            AnalyticsEventRow,
            BaseReferences<
              _$AppDatabase,
              $AnalyticsEventsTable,
              AnalyticsEventRow
            >,
          ),
          AnalyticsEventRow,
          PrefetchHooks Function()
        > {
  $$AnalyticsEventsTableTableManager(
    _$AppDatabase db,
    $AnalyticsEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnalyticsEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnalyticsEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnalyticsEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> refId = const Value.absent(),
                Value<int> n = const Value.absent(),
                Value<DateTime?> minute = const Value.absent(),
                Value<String?> metaJson = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
              }) => AnalyticsEventsCompanion(
                id: id,
                kind: kind,
                refId: refId,
                n: n,
                minute: minute,
                metaJson: metaJson,
                occurredAt: occurredAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String kind,
                Value<String?> refId = const Value.absent(),
                Value<int> n = const Value.absent(),
                Value<DateTime?> minute = const Value.absent(),
                Value<String?> metaJson = const Value.absent(),
                required DateTime occurredAt,
              }) => AnalyticsEventsCompanion.insert(
                id: id,
                kind: kind,
                refId: refId,
                n: n,
                minute: minute,
                metaJson: metaJson,
                occurredAt: occurredAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AnalyticsEventsTable, AnalyticsEventRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AnalyticsEventsTable,
                    AnalyticsEventRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AnalyticsEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnalyticsEventsTable,
      AnalyticsEventRow,
      $$AnalyticsEventsTableFilterComposer,
      $$AnalyticsEventsTableOrderingComposer,
      $$AnalyticsEventsTableAnnotationComposer,
      $$AnalyticsEventsTableCreateCompanionBuilder,
      $$AnalyticsEventsTableUpdateCompanionBuilder,
      (
        AnalyticsEventRow,
        BaseReferences<_$AppDatabase, $AnalyticsEventsTable, AnalyticsEventRow>,
      ),
      AnalyticsEventRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$SpeakersTableTableManager get speakers =>
      $$SpeakersTableTableManager(_db, _db.speakers);
  $$TracksTableTableManager get tracks =>
      $$TracksTableTableManager(_db, _db.tracks);
  $$StagesTableTableManager get stages =>
      $$StagesTableTableManager(_db, _db.stages);
  $$RoomsTableTableManager get rooms =>
      $$RoomsTableTableManager(_db, _db.rooms);
  $$MasterclassAvailabilitiesTableTableManager get masterclassAvailabilities =>
      $$MasterclassAvailabilitiesTableTableManager(
        _db,
        _db.masterclassAvailabilities,
      );
  $$AgendaItemsTableTableManager get agendaItems =>
      $$AgendaItemsTableTableManager(_db, _db.agendaItems);
  $$AttendeesTableTableManager get attendees =>
      $$AttendeesTableTableManager(_db, _db.attendees);
  $$RecommendationsTableTableManager get recommendations =>
      $$RecommendationsTableTableManager(_db, _db.recommendations);
  $$MeetingsTableTableManager get meetings =>
      $$MeetingsTableTableManager(_db, _db.meetings);
  $$ChatMessagesTableTableManager get chatMessages =>
      $$ChatMessagesTableTableManager(_db, _db.chatMessages);
  $$InboxItemsTableTableManager get inboxItems =>
      $$InboxItemsTableTableManager(_db, _db.inboxItems);
  $$RatingsTableTableManager get ratings =>
      $$RatingsTableTableManager(_db, _db.ratings);
  $$ContactsTableTableManager get contacts =>
      $$ContactsTableTableManager(_db, _db.contacts);
  $$LeadsTableTableManager get leads =>
      $$LeadsTableTableManager(_db, _db.leads);
  $$ContentDocsTableTableManager get contentDocs =>
      $$ContentDocsTableTableManager(_db, _db.contentDocs);
  $$KvTableTableManager get kv => $$KvTableTableManager(_db, _db.kv);
  $$OutboxTableTableManager get outbox =>
      $$OutboxTableTableManager(_db, _db.outbox);
  $$SyncStateTableTableManager get syncState =>
      $$SyncStateTableTableManager(_db, _db.syncState);
  $$AnalyticsEventsTableTableManager get analyticsEvents =>
      $$AnalyticsEventsTableTableManager(_db, _db.analyticsEvents);
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appDatabase)
final appDatabaseProvider = AppDatabaseProvider._();

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'59cce38d45eeaba199eddd097d8e149d66f9f3e1';
