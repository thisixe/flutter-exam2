// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medication_database.dart';

// ignore_for_file: type=lint
class $MedicationEntriesTable extends MedicationEntries
    with TableInfo<$MedicationEntriesTable, MedicationEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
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
  static const VerificationMeta _dosageMeta = const VerificationMeta('dosage');
  @override
  late final GeneratedColumn<String> dosage = GeneratedColumn<String>(
    'dosage',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
    'frequency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instructionsMeta = const VerificationMeta(
    'instructions',
  );
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
    'instructions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _warningsMeta = const VerificationMeta(
    'warnings',
  );
  @override
  late final GeneratedColumn<String> warnings = GeneratedColumn<String>(
    'warnings',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _scannedDateMeta = const VerificationMeta(
    'scannedDate',
  );
  @override
  late final GeneratedColumn<DateTime> scannedDate = GeneratedColumn<DateTime>(
    'scanned_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hasAllergyMeta = const VerificationMeta(
    'hasAllergy',
  );
  @override
  late final GeneratedColumn<bool> hasAllergy = GeneratedColumn<bool>(
    'has_allergy',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_allergy" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _allergyReasonMeta = const VerificationMeta(
    'allergyReason',
  );
  @override
  late final GeneratedColumn<String> allergyReason = GeneratedColumn<String>(
    'allergy_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ocrTextMeta = const VerificationMeta(
    'ocrText',
  );
  @override
  late final GeneratedColumn<String> ocrText = GeneratedColumn<String>(
    'ocr_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _aiAnalysisMeta = const VerificationMeta(
    'aiAnalysis',
  );
  @override
  late final GeneratedColumn<String> aiAnalysis = GeneratedColumn<String>(
    'ai_analysis',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    name,
    dosage,
    frequency,
    instructions,
    warnings,
    scannedDate,
    hasAllergy,
    allergyReason,
    ocrText,
    aiAnalysis,
    imagePath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medication_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicationEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('dosage')) {
      context.handle(
        _dosageMeta,
        dosage.isAcceptableOrUnknown(data['dosage']!, _dosageMeta),
      );
    } else if (isInserting) {
      context.missing(_dosageMeta);
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    } else if (isInserting) {
      context.missing(_frequencyMeta);
    }
    if (data.containsKey('instructions')) {
      context.handle(
        _instructionsMeta,
        instructions.isAcceptableOrUnknown(
          data['instructions']!,
          _instructionsMeta,
        ),
      );
    }
    if (data.containsKey('warnings')) {
      context.handle(
        _warningsMeta,
        warnings.isAcceptableOrUnknown(data['warnings']!, _warningsMeta),
      );
    }
    if (data.containsKey('scanned_date')) {
      context.handle(
        _scannedDateMeta,
        scannedDate.isAcceptableOrUnknown(
          data['scanned_date']!,
          _scannedDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scannedDateMeta);
    }
    if (data.containsKey('has_allergy')) {
      context.handle(
        _hasAllergyMeta,
        hasAllergy.isAcceptableOrUnknown(data['has_allergy']!, _hasAllergyMeta),
      );
    }
    if (data.containsKey('allergy_reason')) {
      context.handle(
        _allergyReasonMeta,
        allergyReason.isAcceptableOrUnknown(
          data['allergy_reason']!,
          _allergyReasonMeta,
        ),
      );
    }
    if (data.containsKey('ocr_text')) {
      context.handle(
        _ocrTextMeta,
        ocrText.isAcceptableOrUnknown(data['ocr_text']!, _ocrTextMeta),
      );
    }
    if (data.containsKey('ai_analysis')) {
      context.handle(
        _aiAnalysisMeta,
        aiAnalysis.isAcceptableOrUnknown(data['ai_analysis']!, _aiAnalysisMeta),
      );
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicationEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicationEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      dosage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dosage'],
      )!,
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency'],
      )!,
      instructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instructions'],
      )!,
      warnings: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}warnings'],
      )!,
      scannedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scanned_date'],
      )!,
      hasAllergy: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_allergy'],
      )!,
      allergyReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergy_reason'],
      ),
      ocrText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ocr_text'],
      ),
      aiAnalysis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ai_analysis'],
      ),
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
    );
  }

  @override
  $MedicationEntriesTable createAlias(String alias) {
    return $MedicationEntriesTable(attachedDatabase, alias);
  }
}

class MedicationEntry extends DataClass implements Insertable<MedicationEntry> {
  final int id;
  final String userId;
  final String name;
  final String dosage;
  final String frequency;
  final String instructions;
  final String warnings;
  final DateTime scannedDate;
  final bool hasAllergy;
  final String? allergyReason;
  final String? ocrText;
  final String? aiAnalysis;
  final String? imagePath;
  const MedicationEntry({
    required this.id,
    required this.userId,
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.instructions,
    required this.warnings,
    required this.scannedDate,
    required this.hasAllergy,
    this.allergyReason,
    this.ocrText,
    this.aiAnalysis,
    this.imagePath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['user_id'] = Variable<String>(userId);
    map['name'] = Variable<String>(name);
    map['dosage'] = Variable<String>(dosage);
    map['frequency'] = Variable<String>(frequency);
    map['instructions'] = Variable<String>(instructions);
    map['warnings'] = Variable<String>(warnings);
    map['scanned_date'] = Variable<DateTime>(scannedDate);
    map['has_allergy'] = Variable<bool>(hasAllergy);
    if (!nullToAbsent || allergyReason != null) {
      map['allergy_reason'] = Variable<String>(allergyReason);
    }
    if (!nullToAbsent || ocrText != null) {
      map['ocr_text'] = Variable<String>(ocrText);
    }
    if (!nullToAbsent || aiAnalysis != null) {
      map['ai_analysis'] = Variable<String>(aiAnalysis);
    }
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    return map;
  }

  MedicationEntriesCompanion toCompanion(bool nullToAbsent) {
    return MedicationEntriesCompanion(
      id: Value(id),
      userId: Value(userId),
      name: Value(name),
      dosage: Value(dosage),
      frequency: Value(frequency),
      instructions: Value(instructions),
      warnings: Value(warnings),
      scannedDate: Value(scannedDate),
      hasAllergy: Value(hasAllergy),
      allergyReason: allergyReason == null && nullToAbsent
          ? const Value.absent()
          : Value(allergyReason),
      ocrText: ocrText == null && nullToAbsent
          ? const Value.absent()
          : Value(ocrText),
      aiAnalysis: aiAnalysis == null && nullToAbsent
          ? const Value.absent()
          : Value(aiAnalysis),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
    );
  }

  factory MedicationEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicationEntry(
      id: serializer.fromJson<int>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      name: serializer.fromJson<String>(json['name']),
      dosage: serializer.fromJson<String>(json['dosage']),
      frequency: serializer.fromJson<String>(json['frequency']),
      instructions: serializer.fromJson<String>(json['instructions']),
      warnings: serializer.fromJson<String>(json['warnings']),
      scannedDate: serializer.fromJson<DateTime>(json['scannedDate']),
      hasAllergy: serializer.fromJson<bool>(json['hasAllergy']),
      allergyReason: serializer.fromJson<String?>(json['allergyReason']),
      ocrText: serializer.fromJson<String?>(json['ocrText']),
      aiAnalysis: serializer.fromJson<String?>(json['aiAnalysis']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'userId': serializer.toJson<String>(userId),
      'name': serializer.toJson<String>(name),
      'dosage': serializer.toJson<String>(dosage),
      'frequency': serializer.toJson<String>(frequency),
      'instructions': serializer.toJson<String>(instructions),
      'warnings': serializer.toJson<String>(warnings),
      'scannedDate': serializer.toJson<DateTime>(scannedDate),
      'hasAllergy': serializer.toJson<bool>(hasAllergy),
      'allergyReason': serializer.toJson<String?>(allergyReason),
      'ocrText': serializer.toJson<String?>(ocrText),
      'aiAnalysis': serializer.toJson<String?>(aiAnalysis),
      'imagePath': serializer.toJson<String?>(imagePath),
    };
  }

  MedicationEntry copyWith({
    int? id,
    String? userId,
    String? name,
    String? dosage,
    String? frequency,
    String? instructions,
    String? warnings,
    DateTime? scannedDate,
    bool? hasAllergy,
    Value<String?> allergyReason = const Value.absent(),
    Value<String?> ocrText = const Value.absent(),
    Value<String?> aiAnalysis = const Value.absent(),
    Value<String?> imagePath = const Value.absent(),
  }) => MedicationEntry(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    name: name ?? this.name,
    dosage: dosage ?? this.dosage,
    frequency: frequency ?? this.frequency,
    instructions: instructions ?? this.instructions,
    warnings: warnings ?? this.warnings,
    scannedDate: scannedDate ?? this.scannedDate,
    hasAllergy: hasAllergy ?? this.hasAllergy,
    allergyReason: allergyReason.present
        ? allergyReason.value
        : this.allergyReason,
    ocrText: ocrText.present ? ocrText.value : this.ocrText,
    aiAnalysis: aiAnalysis.present ? aiAnalysis.value : this.aiAnalysis,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
  );
  MedicationEntry copyWithCompanion(MedicationEntriesCompanion data) {
    return MedicationEntry(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      name: data.name.present ? data.name.value : this.name,
      dosage: data.dosage.present ? data.dosage.value : this.dosage,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
      warnings: data.warnings.present ? data.warnings.value : this.warnings,
      scannedDate: data.scannedDate.present
          ? data.scannedDate.value
          : this.scannedDate,
      hasAllergy: data.hasAllergy.present
          ? data.hasAllergy.value
          : this.hasAllergy,
      allergyReason: data.allergyReason.present
          ? data.allergyReason.value
          : this.allergyReason,
      ocrText: data.ocrText.present ? data.ocrText.value : this.ocrText,
      aiAnalysis: data.aiAnalysis.present
          ? data.aiAnalysis.value
          : this.aiAnalysis,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicationEntry(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('dosage: $dosage, ')
          ..write('frequency: $frequency, ')
          ..write('instructions: $instructions, ')
          ..write('warnings: $warnings, ')
          ..write('scannedDate: $scannedDate, ')
          ..write('hasAllergy: $hasAllergy, ')
          ..write('allergyReason: $allergyReason, ')
          ..write('ocrText: $ocrText, ')
          ..write('aiAnalysis: $aiAnalysis, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    name,
    dosage,
    frequency,
    instructions,
    warnings,
    scannedDate,
    hasAllergy,
    allergyReason,
    ocrText,
    aiAnalysis,
    imagePath,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicationEntry &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.name == this.name &&
          other.dosage == this.dosage &&
          other.frequency == this.frequency &&
          other.instructions == this.instructions &&
          other.warnings == this.warnings &&
          other.scannedDate == this.scannedDate &&
          other.hasAllergy == this.hasAllergy &&
          other.allergyReason == this.allergyReason &&
          other.ocrText == this.ocrText &&
          other.aiAnalysis == this.aiAnalysis &&
          other.imagePath == this.imagePath);
}

class MedicationEntriesCompanion extends UpdateCompanion<MedicationEntry> {
  final Value<int> id;
  final Value<String> userId;
  final Value<String> name;
  final Value<String> dosage;
  final Value<String> frequency;
  final Value<String> instructions;
  final Value<String> warnings;
  final Value<DateTime> scannedDate;
  final Value<bool> hasAllergy;
  final Value<String?> allergyReason;
  final Value<String?> ocrText;
  final Value<String?> aiAnalysis;
  final Value<String?> imagePath;
  const MedicationEntriesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.name = const Value.absent(),
    this.dosage = const Value.absent(),
    this.frequency = const Value.absent(),
    this.instructions = const Value.absent(),
    this.warnings = const Value.absent(),
    this.scannedDate = const Value.absent(),
    this.hasAllergy = const Value.absent(),
    this.allergyReason = const Value.absent(),
    this.ocrText = const Value.absent(),
    this.aiAnalysis = const Value.absent(),
    this.imagePath = const Value.absent(),
  });
  MedicationEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String userId,
    required String name,
    required String dosage,
    required String frequency,
    this.instructions = const Value.absent(),
    this.warnings = const Value.absent(),
    required DateTime scannedDate,
    this.hasAllergy = const Value.absent(),
    this.allergyReason = const Value.absent(),
    this.ocrText = const Value.absent(),
    this.aiAnalysis = const Value.absent(),
    this.imagePath = const Value.absent(),
  }) : userId = Value(userId),
       name = Value(name),
       dosage = Value(dosage),
       frequency = Value(frequency),
       scannedDate = Value(scannedDate);
  static Insertable<MedicationEntry> custom({
    Expression<int>? id,
    Expression<String>? userId,
    Expression<String>? name,
    Expression<String>? dosage,
    Expression<String>? frequency,
    Expression<String>? instructions,
    Expression<String>? warnings,
    Expression<DateTime>? scannedDate,
    Expression<bool>? hasAllergy,
    Expression<String>? allergyReason,
    Expression<String>? ocrText,
    Expression<String>? aiAnalysis,
    Expression<String>? imagePath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (name != null) 'name': name,
      if (dosage != null) 'dosage': dosage,
      if (frequency != null) 'frequency': frequency,
      if (instructions != null) 'instructions': instructions,
      if (warnings != null) 'warnings': warnings,
      if (scannedDate != null) 'scanned_date': scannedDate,
      if (hasAllergy != null) 'has_allergy': hasAllergy,
      if (allergyReason != null) 'allergy_reason': allergyReason,
      if (ocrText != null) 'ocr_text': ocrText,
      if (aiAnalysis != null) 'ai_analysis': aiAnalysis,
      if (imagePath != null) 'image_path': imagePath,
    });
  }

  MedicationEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? userId,
    Value<String>? name,
    Value<String>? dosage,
    Value<String>? frequency,
    Value<String>? instructions,
    Value<String>? warnings,
    Value<DateTime>? scannedDate,
    Value<bool>? hasAllergy,
    Value<String?>? allergyReason,
    Value<String?>? ocrText,
    Value<String?>? aiAnalysis,
    Value<String?>? imagePath,
  }) {
    return MedicationEntriesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      dosage: dosage ?? this.dosage,
      frequency: frequency ?? this.frequency,
      instructions: instructions ?? this.instructions,
      warnings: warnings ?? this.warnings,
      scannedDate: scannedDate ?? this.scannedDate,
      hasAllergy: hasAllergy ?? this.hasAllergy,
      allergyReason: allergyReason ?? this.allergyReason,
      ocrText: ocrText ?? this.ocrText,
      aiAnalysis: aiAnalysis ?? this.aiAnalysis,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (dosage.present) {
      map['dosage'] = Variable<String>(dosage.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (warnings.present) {
      map['warnings'] = Variable<String>(warnings.value);
    }
    if (scannedDate.present) {
      map['scanned_date'] = Variable<DateTime>(scannedDate.value);
    }
    if (hasAllergy.present) {
      map['has_allergy'] = Variable<bool>(hasAllergy.value);
    }
    if (allergyReason.present) {
      map['allergy_reason'] = Variable<String>(allergyReason.value);
    }
    if (ocrText.present) {
      map['ocr_text'] = Variable<String>(ocrText.value);
    }
    if (aiAnalysis.present) {
      map['ai_analysis'] = Variable<String>(aiAnalysis.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationEntriesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('dosage: $dosage, ')
          ..write('frequency: $frequency, ')
          ..write('instructions: $instructions, ')
          ..write('warnings: $warnings, ')
          ..write('scannedDate: $scannedDate, ')
          ..write('hasAllergy: $hasAllergy, ')
          ..write('allergyReason: $allergyReason, ')
          ..write('ocrText: $ocrText, ')
          ..write('aiAnalysis: $aiAnalysis, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }
}

abstract class _$MedicationDatabase extends GeneratedDatabase {
  _$MedicationDatabase(QueryExecutor e) : super(e);
  $MedicationDatabaseManager get managers => $MedicationDatabaseManager(this);
  late final $MedicationEntriesTable medicationEntries =
      $MedicationEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [medicationEntries];
}

typedef $$MedicationEntriesTableCreateCompanionBuilder =
    MedicationEntriesCompanion Function({
      Value<int> id,
      required String userId,
      required String name,
      required String dosage,
      required String frequency,
      Value<String> instructions,
      Value<String> warnings,
      required DateTime scannedDate,
      Value<bool> hasAllergy,
      Value<String?> allergyReason,
      Value<String?> ocrText,
      Value<String?> aiAnalysis,
      Value<String?> imagePath,
    });
typedef $$MedicationEntriesTableUpdateCompanionBuilder =
    MedicationEntriesCompanion Function({
      Value<int> id,
      Value<String> userId,
      Value<String> name,
      Value<String> dosage,
      Value<String> frequency,
      Value<String> instructions,
      Value<String> warnings,
      Value<DateTime> scannedDate,
      Value<bool> hasAllergy,
      Value<String?> allergyReason,
      Value<String?> ocrText,
      Value<String?> aiAnalysis,
      Value<String?> imagePath,
    });

class $$MedicationEntriesTableFilterComposer
    extends Composer<_$MedicationDatabase, $MedicationEntriesTable> {
  $$MedicationEntriesTableFilterComposer({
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

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dosage => $composableBuilder(
    column: $table.dosage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get warnings => $composableBuilder(
    column: $table.warnings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scannedDate => $composableBuilder(
    column: $table.scannedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasAllergy => $composableBuilder(
    column: $table.hasAllergy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergyReason => $composableBuilder(
    column: $table.allergyReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ocrText => $composableBuilder(
    column: $table.ocrText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aiAnalysis => $composableBuilder(
    column: $table.aiAnalysis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MedicationEntriesTableOrderingComposer
    extends Composer<_$MedicationDatabase, $MedicationEntriesTable> {
  $$MedicationEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dosage => $composableBuilder(
    column: $table.dosage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get warnings => $composableBuilder(
    column: $table.warnings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scannedDate => $composableBuilder(
    column: $table.scannedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasAllergy => $composableBuilder(
    column: $table.hasAllergy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergyReason => $composableBuilder(
    column: $table.allergyReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ocrText => $composableBuilder(
    column: $table.ocrText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aiAnalysis => $composableBuilder(
    column: $table.aiAnalysis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedicationEntriesTableAnnotationComposer
    extends Composer<_$MedicationDatabase, $MedicationEntriesTable> {
  $$MedicationEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get dosage =>
      $composableBuilder(column: $table.dosage, builder: (column) => column);

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get warnings =>
      $composableBuilder(column: $table.warnings, builder: (column) => column);

  GeneratedColumn<DateTime> get scannedDate => $composableBuilder(
    column: $table.scannedDate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasAllergy => $composableBuilder(
    column: $table.hasAllergy,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allergyReason => $composableBuilder(
    column: $table.allergyReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ocrText =>
      $composableBuilder(column: $table.ocrText, builder: (column) => column);

  GeneratedColumn<String> get aiAnalysis => $composableBuilder(
    column: $table.aiAnalysis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);
}

class $$MedicationEntriesTableTableManager
    extends
        RootTableManager<
          _$MedicationDatabase,
          $MedicationEntriesTable,
          MedicationEntry,
          $$MedicationEntriesTableFilterComposer,
          $$MedicationEntriesTableOrderingComposer,
          $$MedicationEntriesTableAnnotationComposer,
          $$MedicationEntriesTableCreateCompanionBuilder,
          $$MedicationEntriesTableUpdateCompanionBuilder,
          (
            MedicationEntry,
            BaseReferences<
              _$MedicationDatabase,
              $MedicationEntriesTable,
              MedicationEntry
            >,
          ),
          MedicationEntry,
          PrefetchHooks Function()
        > {
  $$MedicationEntriesTableTableManager(
    _$MedicationDatabase db,
    $MedicationEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicationEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicationEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> dosage = const Value.absent(),
                Value<String> frequency = const Value.absent(),
                Value<String> instructions = const Value.absent(),
                Value<String> warnings = const Value.absent(),
                Value<DateTime> scannedDate = const Value.absent(),
                Value<bool> hasAllergy = const Value.absent(),
                Value<String?> allergyReason = const Value.absent(),
                Value<String?> ocrText = const Value.absent(),
                Value<String?> aiAnalysis = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
              }) => MedicationEntriesCompanion(
                id: id,
                userId: userId,
                name: name,
                dosage: dosage,
                frequency: frequency,
                instructions: instructions,
                warnings: warnings,
                scannedDate: scannedDate,
                hasAllergy: hasAllergy,
                allergyReason: allergyReason,
                ocrText: ocrText,
                aiAnalysis: aiAnalysis,
                imagePath: imagePath,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String userId,
                required String name,
                required String dosage,
                required String frequency,
                Value<String> instructions = const Value.absent(),
                Value<String> warnings = const Value.absent(),
                required DateTime scannedDate,
                Value<bool> hasAllergy = const Value.absent(),
                Value<String?> allergyReason = const Value.absent(),
                Value<String?> ocrText = const Value.absent(),
                Value<String?> aiAnalysis = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
              }) => MedicationEntriesCompanion.insert(
                id: id,
                userId: userId,
                name: name,
                dosage: dosage,
                frequency: frequency,
                instructions: instructions,
                warnings: warnings,
                scannedDate: scannedDate,
                hasAllergy: hasAllergy,
                allergyReason: allergyReason,
                ocrText: ocrText,
                aiAnalysis: aiAnalysis,
                imagePath: imagePath,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MedicationEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$MedicationDatabase,
      $MedicationEntriesTable,
      MedicationEntry,
      $$MedicationEntriesTableFilterComposer,
      $$MedicationEntriesTableOrderingComposer,
      $$MedicationEntriesTableAnnotationComposer,
      $$MedicationEntriesTableCreateCompanionBuilder,
      $$MedicationEntriesTableUpdateCompanionBuilder,
      (
        MedicationEntry,
        BaseReferences<
          _$MedicationDatabase,
          $MedicationEntriesTable,
          MedicationEntry
        >,
      ),
      MedicationEntry,
      PrefetchHooks Function()
    >;

class $MedicationDatabaseManager {
  final _$MedicationDatabase _db;
  $MedicationDatabaseManager(this._db);
  $$MedicationEntriesTableTableManager get medicationEntries =>
      $$MedicationEntriesTableTableManager(_db, _db.medicationEntries);
}
