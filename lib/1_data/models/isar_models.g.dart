// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'isar_models.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetIsarAppConfigCollection on Isar {
  IsarCollection<IsarAppConfig> get isarAppConfigs => this.collection();
}

const IsarAppConfigSchema = CollectionSchema(
  name: r'IsarAppConfig',
  id: -362992236799035442,
  properties: {
    r'gcpProjectId': PropertySchema(
      id: 0,
      name: r'gcpProjectId',
      type: IsarType.string,
    ),
    r'gcpRegion': PropertySchema(
      id: 1,
      name: r'gcpRegion',
      type: IsarType.string,
    ),
    r'lastAudioFormat': PropertySchema(
      id: 2,
      name: r'lastAudioFormat',
      type: IsarType.string,
    ),
    r'lastContext': PropertySchema(
      id: 3,
      name: r'lastContext',
      type: IsarType.string,
    ),
    r'lastGenreId': PropertySchema(
      id: 4,
      name: r'lastGenreId',
      type: IsarType.long,
    ),
    r'lastGlobalEmotion': PropertySchema(
      id: 5,
      name: r'lastGlobalEmotion',
      type: IsarType.string,
    ),
    r'lastIsManualMode': PropertySchema(
      id: 6,
      name: r'lastIsManualMode',
      type: IsarType.bool,
    ),
    r'lastLanguageId': PropertySchema(
      id: 7,
      name: r'lastLanguageId',
      type: IsarType.long,
    ),
    r'lastLessonType': PropertySchema(
      id: 8,
      name: r'lastLessonType',
      type: IsarType.string,
    ),
    r'lastLevelId': PropertySchema(
      id: 9,
      name: r'lastLevelId',
      type: IsarType.long,
    ),
    r'lastSpeakerCount': PropertySchema(
      id: 10,
      name: r'lastSpeakerCount',
      type: IsarType.long,
    ),
    r'lastSpeakerNames': PropertySchema(
      id: 11,
      name: r'lastSpeakerNames',
      type: IsarType.stringList,
    ),
    r'lastSpeakerVoices': PropertySchema(
      id: 12,
      name: r'lastSpeakerVoices',
      type: IsarType.stringList,
    ),
    r'lastWordCount': PropertySchema(
      id: 13,
      name: r'lastWordCount',
      type: IsarType.long,
    ),
    r'selectedLlmModel': PropertySchema(
      id: 14,
      name: r'selectedLlmModel',
      type: IsarType.string,
    ),
    r'selectedTtsModel': PropertySchema(
      id: 15,
      name: r'selectedTtsModel',
      type: IsarType.string,
    ),
    r'supabaseAnonKey': PropertySchema(
      id: 16,
      name: r'supabaseAnonKey',
      type: IsarType.string,
    ),
    r'supabaseUrl': PropertySchema(
      id: 17,
      name: r'supabaseUrl',
      type: IsarType.string,
    ),
    r'vertexAiCredentialsJson': PropertySchema(
      id: 18,
      name: r'vertexAiCredentialsJson',
      type: IsarType.string,
    )
  },
  estimateSize: _isarAppConfigEstimateSize,
  serialize: _isarAppConfigSerialize,
  deserialize: _isarAppConfigDeserialize,
  deserializeProp: _isarAppConfigDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _isarAppConfigGetId,
  getLinks: _isarAppConfigGetLinks,
  attach: _isarAppConfigAttach,
  version: '3.1.0+1',
);

int _isarAppConfigEstimateSize(
  IsarAppConfig object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.gcpProjectId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.gcpRegion;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.lastAudioFormat;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.lastContext;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.lastGlobalEmotion;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.lastLessonType;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final list = object.lastSpeakerNames;
    if (list != null) {
      bytesCount += 3 + list.length * 3;
      {
        for (var i = 0; i < list.length; i++) {
          final value = list[i];
          bytesCount += value.length * 3;
        }
      }
    }
  }
  {
    final list = object.lastSpeakerVoices;
    if (list != null) {
      bytesCount += 3 + list.length * 3;
      {
        for (var i = 0; i < list.length; i++) {
          final value = list[i];
          bytesCount += value.length * 3;
        }
      }
    }
  }
  {
    final value = object.selectedLlmModel;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.selectedTtsModel;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.supabaseAnonKey;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.supabaseUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.vertexAiCredentialsJson;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _isarAppConfigSerialize(
  IsarAppConfig object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.gcpProjectId);
  writer.writeString(offsets[1], object.gcpRegion);
  writer.writeString(offsets[2], object.lastAudioFormat);
  writer.writeString(offsets[3], object.lastContext);
  writer.writeLong(offsets[4], object.lastGenreId);
  writer.writeString(offsets[5], object.lastGlobalEmotion);
  writer.writeBool(offsets[6], object.lastIsManualMode);
  writer.writeLong(offsets[7], object.lastLanguageId);
  writer.writeString(offsets[8], object.lastLessonType);
  writer.writeLong(offsets[9], object.lastLevelId);
  writer.writeLong(offsets[10], object.lastSpeakerCount);
  writer.writeStringList(offsets[11], object.lastSpeakerNames);
  writer.writeStringList(offsets[12], object.lastSpeakerVoices);
  writer.writeLong(offsets[13], object.lastWordCount);
  writer.writeString(offsets[14], object.selectedLlmModel);
  writer.writeString(offsets[15], object.selectedTtsModel);
  writer.writeString(offsets[16], object.supabaseAnonKey);
  writer.writeString(offsets[17], object.supabaseUrl);
  writer.writeString(offsets[18], object.vertexAiCredentialsJson);
}

IsarAppConfig _isarAppConfigDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = IsarAppConfig();
  object.gcpProjectId = reader.readStringOrNull(offsets[0]);
  object.gcpRegion = reader.readStringOrNull(offsets[1]);
  object.id = id;
  object.lastAudioFormat = reader.readStringOrNull(offsets[2]);
  object.lastContext = reader.readStringOrNull(offsets[3]);
  object.lastGenreId = reader.readLongOrNull(offsets[4]);
  object.lastGlobalEmotion = reader.readStringOrNull(offsets[5]);
  object.lastIsManualMode = reader.readBoolOrNull(offsets[6]);
  object.lastLanguageId = reader.readLongOrNull(offsets[7]);
  object.lastLessonType = reader.readStringOrNull(offsets[8]);
  object.lastLevelId = reader.readLongOrNull(offsets[9]);
  object.lastSpeakerCount = reader.readLongOrNull(offsets[10]);
  object.lastSpeakerNames = reader.readStringList(offsets[11]);
  object.lastSpeakerVoices = reader.readStringList(offsets[12]);
  object.lastWordCount = reader.readLongOrNull(offsets[13]);
  object.selectedLlmModel = reader.readStringOrNull(offsets[14]);
  object.selectedTtsModel = reader.readStringOrNull(offsets[15]);
  object.supabaseAnonKey = reader.readStringOrNull(offsets[16]);
  object.supabaseUrl = reader.readStringOrNull(offsets[17]);
  object.vertexAiCredentialsJson = reader.readStringOrNull(offsets[18]);
  return object;
}

P _isarAppConfigDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readLongOrNull(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (reader.readBoolOrNull(offset)) as P;
    case 7:
      return (reader.readLongOrNull(offset)) as P;
    case 8:
      return (reader.readStringOrNull(offset)) as P;
    case 9:
      return (reader.readLongOrNull(offset)) as P;
    case 10:
      return (reader.readLongOrNull(offset)) as P;
    case 11:
      return (reader.readStringList(offset)) as P;
    case 12:
      return (reader.readStringList(offset)) as P;
    case 13:
      return (reader.readLongOrNull(offset)) as P;
    case 14:
      return (reader.readStringOrNull(offset)) as P;
    case 15:
      return (reader.readStringOrNull(offset)) as P;
    case 16:
      return (reader.readStringOrNull(offset)) as P;
    case 17:
      return (reader.readStringOrNull(offset)) as P;
    case 18:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _isarAppConfigGetId(IsarAppConfig object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _isarAppConfigGetLinks(IsarAppConfig object) {
  return [];
}

void _isarAppConfigAttach(
    IsarCollection<dynamic> col, Id id, IsarAppConfig object) {
  object.id = id;
}

extension IsarAppConfigQueryWhereSort
    on QueryBuilder<IsarAppConfig, IsarAppConfig, QWhere> {
  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension IsarAppConfigQueryWhere
    on QueryBuilder<IsarAppConfig, IsarAppConfig, QWhereClause> {
  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterWhereClause> idNotEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension IsarAppConfigQueryFilter
    on QueryBuilder<IsarAppConfig, IsarAppConfig, QFilterCondition> {
  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpProjectIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'gcpProjectId',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpProjectIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'gcpProjectId',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpProjectIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'gcpProjectId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpProjectIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'gcpProjectId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpProjectIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'gcpProjectId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpProjectIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'gcpProjectId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpProjectIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'gcpProjectId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpProjectIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'gcpProjectId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpProjectIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'gcpProjectId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpProjectIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'gcpProjectId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpProjectIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'gcpProjectId',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpProjectIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'gcpProjectId',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpRegionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'gcpRegion',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpRegionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'gcpRegion',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpRegionEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'gcpRegion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpRegionGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'gcpRegion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpRegionLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'gcpRegion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpRegionBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'gcpRegion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpRegionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'gcpRegion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpRegionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'gcpRegion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpRegionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'gcpRegion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpRegionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'gcpRegion',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpRegionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'gcpRegion',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      gcpRegionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'gcpRegion',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastAudioFormatIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastAudioFormat',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastAudioFormatIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastAudioFormat',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastAudioFormatEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastAudioFormat',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastAudioFormatGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastAudioFormat',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastAudioFormatLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastAudioFormat',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastAudioFormatBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastAudioFormat',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastAudioFormatStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'lastAudioFormat',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastAudioFormatEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'lastAudioFormat',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastAudioFormatContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'lastAudioFormat',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastAudioFormatMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'lastAudioFormat',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastAudioFormatIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastAudioFormat',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastAudioFormatIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'lastAudioFormat',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastContextIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastContext',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastContextIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastContext',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastContextEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastContext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastContextGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastContext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastContextLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastContext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastContextBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastContext',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastContextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'lastContext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastContextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'lastContext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastContextContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'lastContext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastContextMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'lastContext',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastContextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastContext',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastContextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'lastContext',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGenreIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastGenreId',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGenreIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastGenreId',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGenreIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastGenreId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGenreIdGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastGenreId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGenreIdLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastGenreId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGenreIdBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastGenreId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGlobalEmotionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastGlobalEmotion',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGlobalEmotionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastGlobalEmotion',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGlobalEmotionEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastGlobalEmotion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGlobalEmotionGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastGlobalEmotion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGlobalEmotionLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastGlobalEmotion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGlobalEmotionBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastGlobalEmotion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGlobalEmotionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'lastGlobalEmotion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGlobalEmotionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'lastGlobalEmotion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGlobalEmotionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'lastGlobalEmotion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGlobalEmotionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'lastGlobalEmotion',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGlobalEmotionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastGlobalEmotion',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastGlobalEmotionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'lastGlobalEmotion',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastIsManualModeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastIsManualMode',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastIsManualModeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastIsManualMode',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastIsManualModeEqualTo(bool? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastIsManualMode',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLanguageIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastLanguageId',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLanguageIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastLanguageId',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLanguageIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastLanguageId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLanguageIdGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastLanguageId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLanguageIdLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastLanguageId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLanguageIdBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastLanguageId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLessonTypeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastLessonType',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLessonTypeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastLessonType',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLessonTypeEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastLessonType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLessonTypeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastLessonType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLessonTypeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastLessonType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLessonTypeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastLessonType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLessonTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'lastLessonType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLessonTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'lastLessonType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLessonTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'lastLessonType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLessonTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'lastLessonType',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLessonTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastLessonType',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLessonTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'lastLessonType',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLevelIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastLevelId',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLevelIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastLevelId',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLevelIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastLevelId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLevelIdGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastLevelId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLevelIdLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastLevelId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastLevelIdBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastLevelId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerCountIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastSpeakerCount',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerCountIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastSpeakerCount',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerCountEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastSpeakerCount',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerCountGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastSpeakerCount',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerCountLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastSpeakerCount',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerCountBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastSpeakerCount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastSpeakerNames',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastSpeakerNames',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastSpeakerNames',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastSpeakerNames',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastSpeakerNames',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastSpeakerNames',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'lastSpeakerNames',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'lastSpeakerNames',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesElementContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'lastSpeakerNames',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'lastSpeakerNames',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastSpeakerNames',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'lastSpeakerNames',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'lastSpeakerNames',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'lastSpeakerNames',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'lastSpeakerNames',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'lastSpeakerNames',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'lastSpeakerNames',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerNamesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'lastSpeakerNames',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastSpeakerVoices',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastSpeakerVoices',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastSpeakerVoices',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastSpeakerVoices',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastSpeakerVoices',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastSpeakerVoices',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'lastSpeakerVoices',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'lastSpeakerVoices',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesElementContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'lastSpeakerVoices',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'lastSpeakerVoices',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastSpeakerVoices',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'lastSpeakerVoices',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'lastSpeakerVoices',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'lastSpeakerVoices',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'lastSpeakerVoices',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'lastSpeakerVoices',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'lastSpeakerVoices',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastSpeakerVoicesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'lastSpeakerVoices',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastWordCountIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lastWordCount',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastWordCountIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lastWordCount',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastWordCountEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastWordCount',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastWordCountGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastWordCount',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastWordCountLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastWordCount',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      lastWordCountBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastWordCount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedLlmModelIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'selectedLlmModel',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedLlmModelIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'selectedLlmModel',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedLlmModelEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'selectedLlmModel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedLlmModelGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'selectedLlmModel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedLlmModelLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'selectedLlmModel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedLlmModelBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'selectedLlmModel',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedLlmModelStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'selectedLlmModel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedLlmModelEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'selectedLlmModel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedLlmModelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'selectedLlmModel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedLlmModelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'selectedLlmModel',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedLlmModelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'selectedLlmModel',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedLlmModelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'selectedLlmModel',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedTtsModelIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'selectedTtsModel',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedTtsModelIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'selectedTtsModel',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedTtsModelEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'selectedTtsModel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedTtsModelGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'selectedTtsModel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedTtsModelLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'selectedTtsModel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedTtsModelBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'selectedTtsModel',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedTtsModelStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'selectedTtsModel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedTtsModelEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'selectedTtsModel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedTtsModelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'selectedTtsModel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedTtsModelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'selectedTtsModel',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedTtsModelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'selectedTtsModel',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      selectedTtsModelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'selectedTtsModel',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseAnonKeyIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'supabaseAnonKey',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseAnonKeyIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'supabaseAnonKey',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseAnonKeyEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'supabaseAnonKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseAnonKeyGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'supabaseAnonKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseAnonKeyLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'supabaseAnonKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseAnonKeyBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'supabaseAnonKey',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseAnonKeyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'supabaseAnonKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseAnonKeyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'supabaseAnonKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseAnonKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'supabaseAnonKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseAnonKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'supabaseAnonKey',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseAnonKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'supabaseAnonKey',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseAnonKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'supabaseAnonKey',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'supabaseUrl',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'supabaseUrl',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseUrlEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'supabaseUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'supabaseUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'supabaseUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'supabaseUrl',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseUrlStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'supabaseUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseUrlEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'supabaseUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseUrlContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'supabaseUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseUrlMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'supabaseUrl',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'supabaseUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      supabaseUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'supabaseUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      vertexAiCredentialsJsonIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'vertexAiCredentialsJson',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      vertexAiCredentialsJsonIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'vertexAiCredentialsJson',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      vertexAiCredentialsJsonEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'vertexAiCredentialsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      vertexAiCredentialsJsonGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'vertexAiCredentialsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      vertexAiCredentialsJsonLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'vertexAiCredentialsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      vertexAiCredentialsJsonBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'vertexAiCredentialsJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      vertexAiCredentialsJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'vertexAiCredentialsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      vertexAiCredentialsJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'vertexAiCredentialsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      vertexAiCredentialsJsonContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'vertexAiCredentialsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      vertexAiCredentialsJsonMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'vertexAiCredentialsJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      vertexAiCredentialsJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'vertexAiCredentialsJson',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterFilterCondition>
      vertexAiCredentialsJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'vertexAiCredentialsJson',
        value: '',
      ));
    });
  }
}

extension IsarAppConfigQueryObject
    on QueryBuilder<IsarAppConfig, IsarAppConfig, QFilterCondition> {}

extension IsarAppConfigQueryLinks
    on QueryBuilder<IsarAppConfig, IsarAppConfig, QFilterCondition> {}

extension IsarAppConfigQuerySortBy
    on QueryBuilder<IsarAppConfig, IsarAppConfig, QSortBy> {
  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByGcpProjectId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gcpProjectId', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByGcpProjectIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gcpProjectId', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy> sortByGcpRegion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gcpRegion', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByGcpRegionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gcpRegion', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastAudioFormat() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastAudioFormat', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastAudioFormatDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastAudioFormat', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy> sortByLastContext() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastContext', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastContextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastContext', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy> sortByLastGenreId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastGenreId', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastGenreIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastGenreId', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastGlobalEmotion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastGlobalEmotion', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastGlobalEmotionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastGlobalEmotion', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastIsManualMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastIsManualMode', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastIsManualModeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastIsManualMode', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastLanguageId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLanguageId', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastLanguageIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLanguageId', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastLessonType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLessonType', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastLessonTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLessonType', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy> sortByLastLevelId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLevelId', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastLevelIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLevelId', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastSpeakerCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSpeakerCount', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastSpeakerCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSpeakerCount', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastWordCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastWordCount', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByLastWordCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastWordCount', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortBySelectedLlmModel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'selectedLlmModel', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortBySelectedLlmModelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'selectedLlmModel', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortBySelectedTtsModel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'selectedTtsModel', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortBySelectedTtsModelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'selectedTtsModel', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortBySupabaseAnonKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supabaseAnonKey', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortBySupabaseAnonKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supabaseAnonKey', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy> sortBySupabaseUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supabaseUrl', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortBySupabaseUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supabaseUrl', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByVertexAiCredentialsJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vertexAiCredentialsJson', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      sortByVertexAiCredentialsJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vertexAiCredentialsJson', Sort.desc);
    });
  }
}

extension IsarAppConfigQuerySortThenBy
    on QueryBuilder<IsarAppConfig, IsarAppConfig, QSortThenBy> {
  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByGcpProjectId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gcpProjectId', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByGcpProjectIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gcpProjectId', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy> thenByGcpRegion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gcpRegion', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByGcpRegionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gcpRegion', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastAudioFormat() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastAudioFormat', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastAudioFormatDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastAudioFormat', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy> thenByLastContext() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastContext', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastContextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastContext', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy> thenByLastGenreId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastGenreId', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastGenreIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastGenreId', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastGlobalEmotion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastGlobalEmotion', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastGlobalEmotionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastGlobalEmotion', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastIsManualMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastIsManualMode', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastIsManualModeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastIsManualMode', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastLanguageId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLanguageId', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastLanguageIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLanguageId', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastLessonType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLessonType', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastLessonTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLessonType', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy> thenByLastLevelId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLevelId', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastLevelIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastLevelId', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastSpeakerCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSpeakerCount', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastSpeakerCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastSpeakerCount', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastWordCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastWordCount', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByLastWordCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastWordCount', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenBySelectedLlmModel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'selectedLlmModel', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenBySelectedLlmModelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'selectedLlmModel', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenBySelectedTtsModel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'selectedTtsModel', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenBySelectedTtsModelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'selectedTtsModel', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenBySupabaseAnonKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supabaseAnonKey', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenBySupabaseAnonKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supabaseAnonKey', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy> thenBySupabaseUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supabaseUrl', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenBySupabaseUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supabaseUrl', Sort.desc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByVertexAiCredentialsJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vertexAiCredentialsJson', Sort.asc);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QAfterSortBy>
      thenByVertexAiCredentialsJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vertexAiCredentialsJson', Sort.desc);
    });
  }
}

extension IsarAppConfigQueryWhereDistinct
    on QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct> {
  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct> distinctByGcpProjectId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'gcpProjectId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct> distinctByGcpRegion(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'gcpRegion', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctByLastAudioFormat({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastAudioFormat',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct> distinctByLastContext(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastContext', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctByLastGenreId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastGenreId');
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctByLastGlobalEmotion({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastGlobalEmotion',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctByLastIsManualMode() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastIsManualMode');
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctByLastLanguageId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastLanguageId');
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctByLastLessonType({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastLessonType',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctByLastLevelId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastLevelId');
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctByLastSpeakerCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastSpeakerCount');
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctByLastSpeakerNames() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastSpeakerNames');
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctByLastSpeakerVoices() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastSpeakerVoices');
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctByLastWordCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastWordCount');
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctBySelectedLlmModel({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'selectedLlmModel',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctBySelectedTtsModel({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'selectedTtsModel',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctBySupabaseAnonKey({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'supabaseAnonKey',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct> distinctBySupabaseUrl(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'supabaseUrl', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarAppConfig, IsarAppConfig, QDistinct>
      distinctByVertexAiCredentialsJson({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'vertexAiCredentialsJson',
          caseSensitive: caseSensitive);
    });
  }
}

extension IsarAppConfigQueryProperty
    on QueryBuilder<IsarAppConfig, IsarAppConfig, QQueryProperty> {
  QueryBuilder<IsarAppConfig, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<IsarAppConfig, String?, QQueryOperations>
      gcpProjectIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'gcpProjectId');
    });
  }

  QueryBuilder<IsarAppConfig, String?, QQueryOperations> gcpRegionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'gcpRegion');
    });
  }

  QueryBuilder<IsarAppConfig, String?, QQueryOperations>
      lastAudioFormatProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastAudioFormat');
    });
  }

  QueryBuilder<IsarAppConfig, String?, QQueryOperations> lastContextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastContext');
    });
  }

  QueryBuilder<IsarAppConfig, int?, QQueryOperations> lastGenreIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastGenreId');
    });
  }

  QueryBuilder<IsarAppConfig, String?, QQueryOperations>
      lastGlobalEmotionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastGlobalEmotion');
    });
  }

  QueryBuilder<IsarAppConfig, bool?, QQueryOperations>
      lastIsManualModeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastIsManualMode');
    });
  }

  QueryBuilder<IsarAppConfig, int?, QQueryOperations> lastLanguageIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastLanguageId');
    });
  }

  QueryBuilder<IsarAppConfig, String?, QQueryOperations>
      lastLessonTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastLessonType');
    });
  }

  QueryBuilder<IsarAppConfig, int?, QQueryOperations> lastLevelIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastLevelId');
    });
  }

  QueryBuilder<IsarAppConfig, int?, QQueryOperations>
      lastSpeakerCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastSpeakerCount');
    });
  }

  QueryBuilder<IsarAppConfig, List<String>?, QQueryOperations>
      lastSpeakerNamesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastSpeakerNames');
    });
  }

  QueryBuilder<IsarAppConfig, List<String>?, QQueryOperations>
      lastSpeakerVoicesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastSpeakerVoices');
    });
  }

  QueryBuilder<IsarAppConfig, int?, QQueryOperations> lastWordCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastWordCount');
    });
  }

  QueryBuilder<IsarAppConfig, String?, QQueryOperations>
      selectedLlmModelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'selectedLlmModel');
    });
  }

  QueryBuilder<IsarAppConfig, String?, QQueryOperations>
      selectedTtsModelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'selectedTtsModel');
    });
  }

  QueryBuilder<IsarAppConfig, String?, QQueryOperations>
      supabaseAnonKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'supabaseAnonKey');
    });
  }

  QueryBuilder<IsarAppConfig, String?, QQueryOperations> supabaseUrlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'supabaseUrl');
    });
  }

  QueryBuilder<IsarAppConfig, String?, QQueryOperations>
      vertexAiCredentialsJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'vertexAiCredentialsJson');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetIsarDraftCollection on Isar {
  IsarCollection<IsarDraft> get isarDrafts => this.collection();
}

const IsarDraftSchema = CollectionSchema(
  name: r'IsarDraft',
  id: -5869114840094888058,
  properties: {
    r'cachedTranslationsJson': PropertySchema(
      id: 0,
      name: r'cachedTranslationsJson',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'difficultyLevel': PropertySchema(
      id: 2,
      name: r'difficultyLevel',
      type: IsarType.string,
    ),
    r'error': PropertySchema(
      id: 3,
      name: r'error',
      type: IsarType.string,
    ),
    r'genre': PropertySchema(
      id: 4,
      name: r'genre',
      type: IsarType.string,
    ),
    r'lessonType': PropertySchema(
      id: 5,
      name: r'lessonType',
      type: IsarType.string,
    ),
    r'localWavPath': PropertySchema(
      id: 6,
      name: r'localWavPath',
      type: IsarType.string,
    ),
    r'scenarioContext': PropertySchema(
      id: 7,
      name: r'scenarioContext',
      type: IsarType.string,
    ),
    r'script': PropertySchema(
      id: 8,
      name: r'script',
      type: IsarType.objectList,
      target: r'IsarDialogueLine',
    ),
    r'speakerNames': PropertySchema(
      id: 9,
      name: r'speakerNames',
      type: IsarType.stringList,
    ),
    r'speakerVoices': PropertySchema(
      id: 10,
      name: r'speakerVoices',
      type: IsarType.stringList,
    ),
    r'srtContent': PropertySchema(
      id: 11,
      name: r'srtContent',
      type: IsarType.string,
    ),
    r'status': PropertySchema(
      id: 12,
      name: r'status',
      type: IsarType.string,
      enumMap: _IsarDraftstatusEnumValueMap,
    ),
    r'targetLanguage': PropertySchema(
      id: 13,
      name: r'targetLanguage',
      type: IsarType.string,
    ),
    r'targetLanguageCode': PropertySchema(
      id: 14,
      name: r'targetLanguageCode',
      type: IsarType.string,
    ),
    r'title': PropertySchema(
      id: 15,
      name: r'title',
      type: IsarType.string,
    ),
    r'uploadProgress': PropertySchema(
      id: 16,
      name: r'uploadProgress',
      type: IsarType.double,
    )
  },
  estimateSize: _isarDraftEstimateSize,
  serialize: _isarDraftSerialize,
  deserialize: _isarDraftDeserialize,
  deserializeProp: _isarDraftDeserializeProp,
  idName: r'id',
  indexes: {
    r'status': IndexSchema(
      id: -107785170620420283,
      name: r'status',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'status',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {r'IsarDialogueLine': IsarDialogueLineSchema},
  getId: _isarDraftGetId,
  getLinks: _isarDraftGetLinks,
  attach: _isarDraftAttach,
  version: '3.1.0+1',
);

int _isarDraftEstimateSize(
  IsarDraft object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.cachedTranslationsJson;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.difficultyLevel.length * 3;
  {
    final value = object.error;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.genre.length * 3;
  bytesCount += 3 + object.lessonType.length * 3;
  {
    final value = object.localWavPath;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.scenarioContext.length * 3;
  bytesCount += 3 + object.script.length * 3;
  {
    final offsets = allOffsets[IsarDialogueLine]!;
    for (var i = 0; i < object.script.length; i++) {
      final value = object.script[i];
      bytesCount +=
          IsarDialogueLineSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.speakerNames.length * 3;
  {
    for (var i = 0; i < object.speakerNames.length; i++) {
      final value = object.speakerNames[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.speakerVoices.length * 3;
  {
    for (var i = 0; i < object.speakerVoices.length; i++) {
      final value = object.speakerVoices[i];
      bytesCount += value.length * 3;
    }
  }
  {
    final value = object.srtContent;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.status.name.length * 3;
  bytesCount += 3 + object.targetLanguage.length * 3;
  bytesCount += 3 + object.targetLanguageCode.length * 3;
  bytesCount += 3 + object.title.length * 3;
  return bytesCount;
}

void _isarDraftSerialize(
  IsarDraft object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.cachedTranslationsJson);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeString(offsets[2], object.difficultyLevel);
  writer.writeString(offsets[3], object.error);
  writer.writeString(offsets[4], object.genre);
  writer.writeString(offsets[5], object.lessonType);
  writer.writeString(offsets[6], object.localWavPath);
  writer.writeString(offsets[7], object.scenarioContext);
  writer.writeObjectList<IsarDialogueLine>(
    offsets[8],
    allOffsets,
    IsarDialogueLineSchema.serialize,
    object.script,
  );
  writer.writeStringList(offsets[9], object.speakerNames);
  writer.writeStringList(offsets[10], object.speakerVoices);
  writer.writeString(offsets[11], object.srtContent);
  writer.writeString(offsets[12], object.status.name);
  writer.writeString(offsets[13], object.targetLanguage);
  writer.writeString(offsets[14], object.targetLanguageCode);
  writer.writeString(offsets[15], object.title);
  writer.writeDouble(offsets[16], object.uploadProgress);
}

IsarDraft _isarDraftDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = IsarDraft();
  object.cachedTranslationsJson = reader.readStringOrNull(offsets[0]);
  object.createdAt = reader.readDateTimeOrNull(offsets[1]);
  object.difficultyLevel = reader.readString(offsets[2]);
  object.error = reader.readStringOrNull(offsets[3]);
  object.genre = reader.readString(offsets[4]);
  object.id = id;
  object.lessonType = reader.readString(offsets[5]);
  object.localWavPath = reader.readStringOrNull(offsets[6]);
  object.scenarioContext = reader.readString(offsets[7]);
  object.script = reader.readObjectList<IsarDialogueLine>(
        offsets[8],
        IsarDialogueLineSchema.deserialize,
        allOffsets,
        IsarDialogueLine(),
      ) ??
      [];
  object.speakerNames = reader.readStringList(offsets[9]) ?? [];
  object.speakerVoices = reader.readStringList(offsets[10]) ?? [];
  object.srtContent = reader.readStringOrNull(offsets[11]);
  object.status =
      _IsarDraftstatusValueEnumMap[reader.readStringOrNull(offsets[12])] ??
          DraftStatus.all;
  object.targetLanguage = reader.readString(offsets[13]);
  object.targetLanguageCode = reader.readString(offsets[14]);
  object.title = reader.readString(offsets[15]);
  object.uploadProgress = reader.readDouble(offsets[16]);
  return object;
}

P _isarDraftDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readObjectList<IsarDialogueLine>(
            offset,
            IsarDialogueLineSchema.deserialize,
            allOffsets,
            IsarDialogueLine(),
          ) ??
          []) as P;
    case 9:
      return (reader.readStringList(offset) ?? []) as P;
    case 10:
      return (reader.readStringList(offset) ?? []) as P;
    case 11:
      return (reader.readStringOrNull(offset)) as P;
    case 12:
      return (_IsarDraftstatusValueEnumMap[reader.readStringOrNull(offset)] ??
          DraftStatus.all) as P;
    case 13:
      return (reader.readString(offset)) as P;
    case 14:
      return (reader.readString(offset)) as P;
    case 15:
      return (reader.readString(offset)) as P;
    case 16:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _IsarDraftstatusEnumValueMap = {
  r'all': r'all',
  r'draft': r'draft',
  r'audioGenerated': r'audioGenerated',
  r'uploading': r'uploading',
  r'uploaded': r'uploaded',
  r'failed': r'failed',
};
const _IsarDraftstatusValueEnumMap = {
  r'all': DraftStatus.all,
  r'draft': DraftStatus.draft,
  r'audioGenerated': DraftStatus.audioGenerated,
  r'uploading': DraftStatus.uploading,
  r'uploaded': DraftStatus.uploaded,
  r'failed': DraftStatus.failed,
};

Id _isarDraftGetId(IsarDraft object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _isarDraftGetLinks(IsarDraft object) {
  return [];
}

void _isarDraftAttach(IsarCollection<dynamic> col, Id id, IsarDraft object) {
  object.id = id;
}

extension IsarDraftQueryWhereSort
    on QueryBuilder<IsarDraft, IsarDraft, QWhere> {
  QueryBuilder<IsarDraft, IsarDraft, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension IsarDraftQueryWhere
    on QueryBuilder<IsarDraft, IsarDraft, QWhereClause> {
  QueryBuilder<IsarDraft, IsarDraft, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterWhereClause> statusEqualTo(
      DraftStatus status) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'status',
        value: [status],
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterWhereClause> statusNotEqualTo(
      DraftStatus status) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'status',
              lower: [],
              upper: [status],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'status',
              lower: [status],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'status',
              lower: [status],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'status',
              lower: [],
              upper: [status],
              includeUpper: false,
            ));
      }
    });
  }
}

extension IsarDraftQueryFilter
    on QueryBuilder<IsarDraft, IsarDraft, QFilterCondition> {
  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      cachedTranslationsJsonIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'cachedTranslationsJson',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      cachedTranslationsJsonIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'cachedTranslationsJson',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      cachedTranslationsJsonEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cachedTranslationsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      cachedTranslationsJsonGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cachedTranslationsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      cachedTranslationsJsonLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cachedTranslationsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      cachedTranslationsJsonBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cachedTranslationsJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      cachedTranslationsJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'cachedTranslationsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      cachedTranslationsJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'cachedTranslationsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      cachedTranslationsJsonContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'cachedTranslationsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      cachedTranslationsJsonMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'cachedTranslationsJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      cachedTranslationsJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cachedTranslationsJson',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      cachedTranslationsJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'cachedTranslationsJson',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> createdAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'createdAt',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      createdAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'createdAt',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> createdAtEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      createdAtGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> createdAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> createdAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      difficultyLevelEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'difficultyLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      difficultyLevelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'difficultyLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      difficultyLevelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'difficultyLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      difficultyLevelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'difficultyLevel',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      difficultyLevelStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'difficultyLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      difficultyLevelEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'difficultyLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      difficultyLevelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'difficultyLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      difficultyLevelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'difficultyLevel',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      difficultyLevelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'difficultyLevel',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      difficultyLevelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'difficultyLevel',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> errorIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'error',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> errorIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'error',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> errorEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'error',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> errorGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'error',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> errorLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'error',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> errorBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'error',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> errorStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'error',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> errorEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'error',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> errorContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'error',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> errorMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'error',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> errorIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'error',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> errorIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'error',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> genreEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'genre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> genreGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'genre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> genreLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'genre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> genreBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'genre',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> genreStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'genre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> genreEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'genre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> genreContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'genre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> genreMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'genre',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> genreIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'genre',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> genreIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'genre',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> lessonTypeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lessonType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      lessonTypeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lessonType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> lessonTypeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lessonType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> lessonTypeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lessonType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      lessonTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'lessonType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> lessonTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'lessonType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> lessonTypeContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'lessonType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> lessonTypeMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'lessonType',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      lessonTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lessonType',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      lessonTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'lessonType',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      localWavPathIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'localWavPath',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      localWavPathIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'localWavPath',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> localWavPathEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'localWavPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      localWavPathGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'localWavPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      localWavPathLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'localWavPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> localWavPathBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'localWavPath',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      localWavPathStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'localWavPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      localWavPathEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'localWavPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      localWavPathContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'localWavPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> localWavPathMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'localWavPath',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      localWavPathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'localWavPath',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      localWavPathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'localWavPath',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      scenarioContextEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'scenarioContext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      scenarioContextGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'scenarioContext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      scenarioContextLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'scenarioContext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      scenarioContextBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'scenarioContext',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      scenarioContextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'scenarioContext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      scenarioContextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'scenarioContext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      scenarioContextContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'scenarioContext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      scenarioContextMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'scenarioContext',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      scenarioContextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'scenarioContext',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      scenarioContextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'scenarioContext',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> scriptLengthEqualTo(
      int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'script',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> scriptIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'script',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> scriptIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'script',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      scriptLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'script',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      scriptLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'script',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> scriptLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'script',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'speakerNames',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'speakerNames',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'speakerNames',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'speakerNames',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'speakerNames',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'speakerNames',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'speakerNames',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'speakerNames',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'speakerNames',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'speakerNames',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'speakerNames',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'speakerNames',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'speakerNames',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'speakerNames',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'speakerNames',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerNamesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'speakerNames',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'speakerVoices',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'speakerVoices',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'speakerVoices',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'speakerVoices',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'speakerVoices',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'speakerVoices',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'speakerVoices',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'speakerVoices',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'speakerVoices',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'speakerVoices',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'speakerVoices',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'speakerVoices',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'speakerVoices',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'speakerVoices',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'speakerVoices',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      speakerVoicesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'speakerVoices',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> srtContentIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'srtContent',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      srtContentIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'srtContent',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> srtContentEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'srtContent',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      srtContentGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'srtContent',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> srtContentLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'srtContent',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> srtContentBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'srtContent',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      srtContentStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'srtContent',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> srtContentEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'srtContent',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> srtContentContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'srtContent',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> srtContentMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'srtContent',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      srtContentIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'srtContent',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      srtContentIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'srtContent',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> statusEqualTo(
    DraftStatus value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> statusGreaterThan(
    DraftStatus value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> statusLessThan(
    DraftStatus value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> statusBetween(
    DraftStatus lower,
    DraftStatus upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'status',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> statusStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> statusEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> statusContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> statusMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'status',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'status',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetLanguage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'targetLanguage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'targetLanguage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'targetLanguage',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'targetLanguage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'targetLanguage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'targetLanguage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'targetLanguage',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetLanguage',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'targetLanguage',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageCodeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetLanguageCode',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageCodeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'targetLanguageCode',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageCodeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'targetLanguageCode',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageCodeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'targetLanguageCode',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageCodeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'targetLanguageCode',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageCodeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'targetLanguageCode',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageCodeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'targetLanguageCode',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageCodeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'targetLanguageCode',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageCodeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetLanguageCode',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      targetLanguageCodeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'targetLanguageCode',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> titleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> titleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> titleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> titleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'title',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> titleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> titleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> titleContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> titleMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'title',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      uploadProgressEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uploadProgress',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      uploadProgressGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uploadProgress',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      uploadProgressLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uploadProgress',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition>
      uploadProgressBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uploadProgress',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension IsarDraftQueryObject
    on QueryBuilder<IsarDraft, IsarDraft, QFilterCondition> {
  QueryBuilder<IsarDraft, IsarDraft, QAfterFilterCondition> scriptElement(
      FilterQuery<IsarDialogueLine> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'script');
    });
  }
}

extension IsarDraftQueryLinks
    on QueryBuilder<IsarDraft, IsarDraft, QFilterCondition> {}

extension IsarDraftQuerySortBy on QueryBuilder<IsarDraft, IsarDraft, QSortBy> {
  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy>
      sortByCachedTranslationsJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedTranslationsJson', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy>
      sortByCachedTranslationsJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedTranslationsJson', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByDifficultyLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficultyLevel', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByDifficultyLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficultyLevel', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByError() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'error', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByErrorDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'error', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByGenre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'genre', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByGenreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'genre', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByLessonType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lessonType', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByLessonTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lessonType', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByLocalWavPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localWavPath', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByLocalWavPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localWavPath', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByScenarioContext() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scenarioContext', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByScenarioContextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scenarioContext', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortBySrtContent() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'srtContent', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortBySrtContentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'srtContent', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByTargetLanguage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetLanguage', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByTargetLanguageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetLanguage', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByTargetLanguageCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetLanguageCode', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy>
      sortByTargetLanguageCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetLanguageCode', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByUploadProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uploadProgress', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> sortByUploadProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uploadProgress', Sort.desc);
    });
  }
}

extension IsarDraftQuerySortThenBy
    on QueryBuilder<IsarDraft, IsarDraft, QSortThenBy> {
  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy>
      thenByCachedTranslationsJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedTranslationsJson', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy>
      thenByCachedTranslationsJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cachedTranslationsJson', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByDifficultyLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficultyLevel', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByDifficultyLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'difficultyLevel', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByError() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'error', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByErrorDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'error', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByGenre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'genre', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByGenreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'genre', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByLessonType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lessonType', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByLessonTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lessonType', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByLocalWavPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localWavPath', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByLocalWavPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localWavPath', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByScenarioContext() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scenarioContext', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByScenarioContextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scenarioContext', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenBySrtContent() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'srtContent', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenBySrtContentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'srtContent', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByTargetLanguage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetLanguage', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByTargetLanguageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetLanguage', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByTargetLanguageCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetLanguageCode', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy>
      thenByTargetLanguageCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'targetLanguageCode', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByUploadProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uploadProgress', Sort.asc);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QAfterSortBy> thenByUploadProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uploadProgress', Sort.desc);
    });
  }
}

extension IsarDraftQueryWhereDistinct
    on QueryBuilder<IsarDraft, IsarDraft, QDistinct> {
  QueryBuilder<IsarDraft, IsarDraft, QDistinct>
      distinctByCachedTranslationsJson({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cachedTranslationsJson',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctByDifficultyLevel(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'difficultyLevel',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctByError(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'error', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctByGenre(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'genre', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctByLessonType(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lessonType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctByLocalWavPath(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'localWavPath', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctByScenarioContext(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'scenarioContext',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctBySpeakerNames() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'speakerNames');
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctBySpeakerVoices() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'speakerVoices');
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctBySrtContent(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'srtContent', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctByStatus(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctByTargetLanguage(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetLanguage',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctByTargetLanguageCode(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'targetLanguageCode',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctByTitle(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarDraft, IsarDraft, QDistinct> distinctByUploadProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uploadProgress');
    });
  }
}

extension IsarDraftQueryProperty
    on QueryBuilder<IsarDraft, IsarDraft, QQueryProperty> {
  QueryBuilder<IsarDraft, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<IsarDraft, String?, QQueryOperations>
      cachedTranslationsJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cachedTranslationsJson');
    });
  }

  QueryBuilder<IsarDraft, DateTime?, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<IsarDraft, String, QQueryOperations> difficultyLevelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'difficultyLevel');
    });
  }

  QueryBuilder<IsarDraft, String?, QQueryOperations> errorProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'error');
    });
  }

  QueryBuilder<IsarDraft, String, QQueryOperations> genreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'genre');
    });
  }

  QueryBuilder<IsarDraft, String, QQueryOperations> lessonTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lessonType');
    });
  }

  QueryBuilder<IsarDraft, String?, QQueryOperations> localWavPathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'localWavPath');
    });
  }

  QueryBuilder<IsarDraft, String, QQueryOperations> scenarioContextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'scenarioContext');
    });
  }

  QueryBuilder<IsarDraft, List<IsarDialogueLine>, QQueryOperations>
      scriptProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'script');
    });
  }

  QueryBuilder<IsarDraft, List<String>, QQueryOperations>
      speakerNamesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'speakerNames');
    });
  }

  QueryBuilder<IsarDraft, List<String>, QQueryOperations>
      speakerVoicesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'speakerVoices');
    });
  }

  QueryBuilder<IsarDraft, String?, QQueryOperations> srtContentProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'srtContent');
    });
  }

  QueryBuilder<IsarDraft, DraftStatus, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<IsarDraft, String, QQueryOperations> targetLanguageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetLanguage');
    });
  }

  QueryBuilder<IsarDraft, String, QQueryOperations>
      targetLanguageCodeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'targetLanguageCode');
    });
  }

  QueryBuilder<IsarDraft, String, QQueryOperations> titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }

  QueryBuilder<IsarDraft, double, QQueryOperations> uploadProgressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uploadProgress');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetIsarUploadLogCollection on Isar {
  IsarCollection<IsarUploadLog> get isarUploadLogs => this.collection();
}

const IsarUploadLogSchema = CollectionSchema(
  name: r'IsarUploadLog',
  id: 3290567579031934273,
  properties: {
    r'lessonTitle': PropertySchema(
      id: 0,
      name: r'lessonTitle',
      type: IsarType.string,
    ),
    r'localDraftId': PropertySchema(
      id: 1,
      name: r'localDraftId',
      type: IsarType.long,
    ),
    r'message': PropertySchema(
      id: 2,
      name: r'message',
      type: IsarType.string,
    ),
    r'progress': PropertySchema(
      id: 3,
      name: r'progress',
      type: IsarType.double,
    ),
    r'status': PropertySchema(
      id: 4,
      name: r'status',
      type: IsarType.string,
    ),
    r'supabaseLessonId': PropertySchema(
      id: 5,
      name: r'supabaseLessonId',
      type: IsarType.long,
    ),
    r'timestamp': PropertySchema(
      id: 6,
      name: r'timestamp',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _isarUploadLogEstimateSize,
  serialize: _isarUploadLogSerialize,
  deserialize: _isarUploadLogDeserialize,
  deserializeProp: _isarUploadLogDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _isarUploadLogGetId,
  getLinks: _isarUploadLogGetLinks,
  attach: _isarUploadLogAttach,
  version: '3.1.0+1',
);

int _isarUploadLogEstimateSize(
  IsarUploadLog object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.lessonTitle;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.message;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.status;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _isarUploadLogSerialize(
  IsarUploadLog object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.lessonTitle);
  writer.writeLong(offsets[1], object.localDraftId);
  writer.writeString(offsets[2], object.message);
  writer.writeDouble(offsets[3], object.progress);
  writer.writeString(offsets[4], object.status);
  writer.writeLong(offsets[5], object.supabaseLessonId);
  writer.writeDateTime(offsets[6], object.timestamp);
}

IsarUploadLog _isarUploadLogDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = IsarUploadLog();
  object.id = id;
  object.lessonTitle = reader.readStringOrNull(offsets[0]);
  object.localDraftId = reader.readLongOrNull(offsets[1]);
  object.message = reader.readStringOrNull(offsets[2]);
  object.progress = reader.readDoubleOrNull(offsets[3]);
  object.status = reader.readStringOrNull(offsets[4]);
  object.supabaseLessonId = reader.readLongOrNull(offsets[5]);
  object.timestamp = reader.readDateTimeOrNull(offsets[6]);
  return object;
}

P _isarUploadLogDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readLongOrNull(offset)) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readDoubleOrNull(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readLongOrNull(offset)) as P;
    case 6:
      return (reader.readDateTimeOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _isarUploadLogGetId(IsarUploadLog object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _isarUploadLogGetLinks(IsarUploadLog object) {
  return [];
}

void _isarUploadLogAttach(
    IsarCollection<dynamic> col, Id id, IsarUploadLog object) {
  object.id = id;
}

extension IsarUploadLogQueryWhereSort
    on QueryBuilder<IsarUploadLog, IsarUploadLog, QWhere> {
  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension IsarUploadLogQueryWhere
    on QueryBuilder<IsarUploadLog, IsarUploadLog, QWhereClause> {
  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterWhereClause> idNotEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension IsarUploadLogQueryFilter
    on QueryBuilder<IsarUploadLog, IsarUploadLog, QFilterCondition> {
  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      lessonTitleIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'lessonTitle',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      lessonTitleIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'lessonTitle',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      lessonTitleEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lessonTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      lessonTitleGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lessonTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      lessonTitleLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lessonTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      lessonTitleBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lessonTitle',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      lessonTitleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'lessonTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      lessonTitleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'lessonTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      lessonTitleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'lessonTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      lessonTitleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'lessonTitle',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      lessonTitleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lessonTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      lessonTitleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'lessonTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      localDraftIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'localDraftId',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      localDraftIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'localDraftId',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      localDraftIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'localDraftId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      localDraftIdGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'localDraftId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      localDraftIdLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'localDraftId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      localDraftIdBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'localDraftId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      messageIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'message',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      messageIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'message',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      messageEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'message',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      messageGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'message',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      messageLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'message',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      messageBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'message',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      messageStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'message',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      messageEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'message',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      messageContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'message',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      messageMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'message',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      messageIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'message',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      messageIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'message',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      progressIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'progress',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      progressIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'progress',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      progressEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'progress',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      progressGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'progress',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      progressLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'progress',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      progressBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'progress',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      statusIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'status',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      statusIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'status',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      statusEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      statusGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      statusLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      statusBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'status',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      statusStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      statusEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      statusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'status',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      statusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'status',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      statusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      statusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'status',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      supabaseLessonIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'supabaseLessonId',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      supabaseLessonIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'supabaseLessonId',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      supabaseLessonIdEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'supabaseLessonId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      supabaseLessonIdGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'supabaseLessonId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      supabaseLessonIdLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'supabaseLessonId',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      supabaseLessonIdBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'supabaseLessonId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      timestampIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'timestamp',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      timestampIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'timestamp',
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      timestampEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      timestampGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      timestampLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterFilterCondition>
      timestampBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'timestamp',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension IsarUploadLogQueryObject
    on QueryBuilder<IsarUploadLog, IsarUploadLog, QFilterCondition> {}

extension IsarUploadLogQueryLinks
    on QueryBuilder<IsarUploadLog, IsarUploadLog, QFilterCondition> {}

extension IsarUploadLogQuerySortBy
    on QueryBuilder<IsarUploadLog, IsarUploadLog, QSortBy> {
  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> sortByLessonTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lessonTitle', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy>
      sortByLessonTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lessonTitle', Sort.desc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy>
      sortByLocalDraftId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDraftId', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy>
      sortByLocalDraftIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDraftId', Sort.desc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> sortByMessage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'message', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> sortByMessageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'message', Sort.desc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> sortByProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'progress', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy>
      sortByProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'progress', Sort.desc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy>
      sortBySupabaseLessonId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supabaseLessonId', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy>
      sortBySupabaseLessonIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supabaseLessonId', Sort.desc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> sortByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy>
      sortByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }
}

extension IsarUploadLogQuerySortThenBy
    on QueryBuilder<IsarUploadLog, IsarUploadLog, QSortThenBy> {
  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> thenByLessonTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lessonTitle', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy>
      thenByLessonTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lessonTitle', Sort.desc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy>
      thenByLocalDraftId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDraftId', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy>
      thenByLocalDraftIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localDraftId', Sort.desc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> thenByMessage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'message', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> thenByMessageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'message', Sort.desc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> thenByProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'progress', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy>
      thenByProgressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'progress', Sort.desc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy>
      thenBySupabaseLessonId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supabaseLessonId', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy>
      thenBySupabaseLessonIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'supabaseLessonId', Sort.desc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy> thenByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QAfterSortBy>
      thenByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }
}

extension IsarUploadLogQueryWhereDistinct
    on QueryBuilder<IsarUploadLog, IsarUploadLog, QDistinct> {
  QueryBuilder<IsarUploadLog, IsarUploadLog, QDistinct> distinctByLessonTitle(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lessonTitle', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QDistinct>
      distinctByLocalDraftId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'localDraftId');
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QDistinct> distinctByMessage(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'message', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QDistinct> distinctByProgress() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'progress');
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QDistinct> distinctByStatus(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QDistinct>
      distinctBySupabaseLessonId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'supabaseLessonId');
    });
  }

  QueryBuilder<IsarUploadLog, IsarUploadLog, QDistinct> distinctByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'timestamp');
    });
  }
}

extension IsarUploadLogQueryProperty
    on QueryBuilder<IsarUploadLog, IsarUploadLog, QQueryProperty> {
  QueryBuilder<IsarUploadLog, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<IsarUploadLog, String?, QQueryOperations> lessonTitleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lessonTitle');
    });
  }

  QueryBuilder<IsarUploadLog, int?, QQueryOperations> localDraftIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'localDraftId');
    });
  }

  QueryBuilder<IsarUploadLog, String?, QQueryOperations> messageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'message');
    });
  }

  QueryBuilder<IsarUploadLog, double?, QQueryOperations> progressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'progress');
    });
  }

  QueryBuilder<IsarUploadLog, String?, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<IsarUploadLog, int?, QQueryOperations>
      supabaseLessonIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'supabaseLessonId');
    });
  }

  QueryBuilder<IsarUploadLog, DateTime?, QQueryOperations> timestampProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'timestamp');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const IsarDialogueLineSchema = Schema(
  name: r'IsarDialogueLine',
  id: 4219814932600063602,
  properties: {
    r'characterName': PropertySchema(
      id: 0,
      name: r'characterName',
      type: IsarType.string,
    ),
    r'emotionModifier': PropertySchema(
      id: 1,
      name: r'emotionModifier',
      type: IsarType.string,
    ),
    r'id': PropertySchema(
      id: 2,
      name: r'id',
      type: IsarType.string,
    ),
    r'text': PropertySchema(
      id: 3,
      name: r'text',
      type: IsarType.string,
    )
  },
  estimateSize: _isarDialogueLineEstimateSize,
  serialize: _isarDialogueLineSerialize,
  deserialize: _isarDialogueLineDeserialize,
  deserializeProp: _isarDialogueLineDeserializeProp,
);

int _isarDialogueLineEstimateSize(
  IsarDialogueLine object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.characterName;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.emotionModifier;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.id;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.text;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _isarDialogueLineSerialize(
  IsarDialogueLine object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.characterName);
  writer.writeString(offsets[1], object.emotionModifier);
  writer.writeString(offsets[2], object.id);
  writer.writeString(offsets[3], object.text);
}

IsarDialogueLine _isarDialogueLineDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = IsarDialogueLine();
  object.characterName = reader.readStringOrNull(offsets[0]);
  object.emotionModifier = reader.readStringOrNull(offsets[1]);
  object.id = reader.readStringOrNull(offsets[2]);
  object.text = reader.readStringOrNull(offsets[3]);
  return object;
}

P _isarDialogueLineDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension IsarDialogueLineQueryFilter
    on QueryBuilder<IsarDialogueLine, IsarDialogueLine, QFilterCondition> {
  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      characterNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'characterName',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      characterNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'characterName',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      characterNameEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'characterName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      characterNameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'characterName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      characterNameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'characterName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      characterNameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'characterName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      characterNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'characterName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      characterNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'characterName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      characterNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'characterName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      characterNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'characterName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      characterNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'characterName',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      characterNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'characterName',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      emotionModifierIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'emotionModifier',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      emotionModifierIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'emotionModifier',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      emotionModifierEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'emotionModifier',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      emotionModifierGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'emotionModifier',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      emotionModifierLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'emotionModifier',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      emotionModifierBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'emotionModifier',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      emotionModifierStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'emotionModifier',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      emotionModifierEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'emotionModifier',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      emotionModifierContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'emotionModifier',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      emotionModifierMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'emotionModifier',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      emotionModifierIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'emotionModifier',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      emotionModifierIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'emotionModifier',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      idIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'id',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      idIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'id',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      idEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      idGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      idLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      idBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      idStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'id',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      idEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'id',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      idContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'id',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      idMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'id',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'id',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      textIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'text',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      textIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'text',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      textEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      textGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      textLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      textBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'text',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      textStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      textEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      textContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'text',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      textMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'text',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      textIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'text',
        value: '',
      ));
    });
  }

  QueryBuilder<IsarDialogueLine, IsarDialogueLine, QAfterFilterCondition>
      textIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'text',
        value: '',
      ));
    });
  }
}

extension IsarDialogueLineQueryObject
    on QueryBuilder<IsarDialogueLine, IsarDialogueLine, QFilterCondition> {}
