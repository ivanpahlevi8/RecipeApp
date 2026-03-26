// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'juz_item_ayat_collection.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetJuzItemAyatCollectionCollection on Isar {
  IsarCollection<JuzItemAyatCollection> get juzItemAyatCollections =>
      this.collection();
}

const JuzItemAyatCollectionSchema = CollectionSchema(
  name: r'JuzItemAyatCollection',
  id: 3117301230859946711,
  properties: {
    r'ayatHizbQuarter': PropertySchema(
      id: 0,
      name: r'ayatHizbQuarter',
      type: IsarType.long,
    ),
    r'ayatJuzNumber': PropertySchema(
      id: 1,
      name: r'ayatJuzNumber',
      type: IsarType.long,
    ),
    r'ayatManzilNumber': PropertySchema(
      id: 2,
      name: r'ayatManzilNumber',
      type: IsarType.long,
    ),
    r'ayatNumber': PropertySchema(
      id: 3,
      name: r'ayatNumber',
      type: IsarType.long,
    ),
    r'ayatNumberInSurah': PropertySchema(
      id: 4,
      name: r'ayatNumberInSurah',
      type: IsarType.long,
    ),
    r'ayatPageNumber': PropertySchema(
      id: 5,
      name: r'ayatPageNumber',
      type: IsarType.long,
    ),
    r'ayatRukuNumber': PropertySchema(
      id: 6,
      name: r'ayatRukuNumber',
      type: IsarType.long,
    ),
    r'ayatSajda': PropertySchema(
      id: 7,
      name: r'ayatSajda',
      type: IsarType.bool,
    ),
    r'ayatText': PropertySchema(
      id: 8,
      name: r'ayatText',
      type: IsarType.string,
    ),
    r'surahAyatEnglishName': PropertySchema(
      id: 9,
      name: r'surahAyatEnglishName',
      type: IsarType.string,
    ),
    r'surahAyatEnglishTranslation': PropertySchema(
      id: 10,
      name: r'surahAyatEnglishTranslation',
      type: IsarType.string,
    ),
    r'surahAyatNumber': PropertySchema(
      id: 11,
      name: r'surahAyatNumber',
      type: IsarType.long,
    ),
    r'surahAyatRevelationType': PropertySchema(
      id: 12,
      name: r'surahAyatRevelationType',
      type: IsarType.string,
    ),
    r'surahAyatText': PropertySchema(
      id: 13,
      name: r'surahAyatText',
      type: IsarType.string,
    ),
    r'surahNumber': PropertySchema(
      id: 14,
      name: r'surahNumber',
      type: IsarType.long,
    )
  },
  estimateSize: _juzItemAyatCollectionEstimateSize,
  serialize: _juzItemAyatCollectionSerialize,
  deserialize: _juzItemAyatCollectionDeserialize,
  deserializeProp: _juzItemAyatCollectionDeserializeProp,
  idName: r'id',
  indexes: {
    r'ayatNumber': IndexSchema(
      id: -34546861294223638,
      name: r'ayatNumber',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'ayatNumber',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    ),
    r'ayatText': IndexSchema(
      id: -5342690987866691963,
      name: r'ayatText',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'ayatText',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _juzItemAyatCollectionGetId,
  getLinks: _juzItemAyatCollectionGetLinks,
  attach: _juzItemAyatCollectionAttach,
  version: '3.1.0+1',
);

int _juzItemAyatCollectionEstimateSize(
  JuzItemAyatCollection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.ayatText;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.surahAyatEnglishName;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.surahAyatEnglishTranslation;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.surahAyatRevelationType;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.surahAyatText;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _juzItemAyatCollectionSerialize(
  JuzItemAyatCollection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.ayatHizbQuarter);
  writer.writeLong(offsets[1], object.ayatJuzNumber);
  writer.writeLong(offsets[2], object.ayatManzilNumber);
  writer.writeLong(offsets[3], object.ayatNumber);
  writer.writeLong(offsets[4], object.ayatNumberInSurah);
  writer.writeLong(offsets[5], object.ayatPageNumber);
  writer.writeLong(offsets[6], object.ayatRukuNumber);
  writer.writeBool(offsets[7], object.ayatSajda);
  writer.writeString(offsets[8], object.ayatText);
  writer.writeString(offsets[9], object.surahAyatEnglishName);
  writer.writeString(offsets[10], object.surahAyatEnglishTranslation);
  writer.writeLong(offsets[11], object.surahAyatNumber);
  writer.writeString(offsets[12], object.surahAyatRevelationType);
  writer.writeString(offsets[13], object.surahAyatText);
  writer.writeLong(offsets[14], object.surahNumber);
}

JuzItemAyatCollection _juzItemAyatCollectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = JuzItemAyatCollection();
  object.ayatHizbQuarter = reader.readLongOrNull(offsets[0]);
  object.ayatJuzNumber = reader.readLongOrNull(offsets[1]);
  object.ayatManzilNumber = reader.readLongOrNull(offsets[2]);
  object.ayatNumber = reader.readLongOrNull(offsets[3]);
  object.ayatNumberInSurah = reader.readLongOrNull(offsets[4]);
  object.ayatPageNumber = reader.readLongOrNull(offsets[5]);
  object.ayatRukuNumber = reader.readLongOrNull(offsets[6]);
  object.ayatSajda = reader.readBoolOrNull(offsets[7]);
  object.ayatText = reader.readStringOrNull(offsets[8]);
  object.id = id;
  object.surahAyatEnglishName = reader.readStringOrNull(offsets[9]);
  object.surahAyatEnglishTranslation = reader.readStringOrNull(offsets[10]);
  object.surahAyatNumber = reader.readLongOrNull(offsets[11]);
  object.surahAyatRevelationType = reader.readStringOrNull(offsets[12]);
  object.surahAyatText = reader.readStringOrNull(offsets[13]);
  object.surahNumber = reader.readLongOrNull(offsets[14]);
  return object;
}

P _juzItemAyatCollectionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongOrNull(offset)) as P;
    case 1:
      return (reader.readLongOrNull(offset)) as P;
    case 2:
      return (reader.readLongOrNull(offset)) as P;
    case 3:
      return (reader.readLongOrNull(offset)) as P;
    case 4:
      return (reader.readLongOrNull(offset)) as P;
    case 5:
      return (reader.readLongOrNull(offset)) as P;
    case 6:
      return (reader.readLongOrNull(offset)) as P;
    case 7:
      return (reader.readBoolOrNull(offset)) as P;
    case 8:
      return (reader.readStringOrNull(offset)) as P;
    case 9:
      return (reader.readStringOrNull(offset)) as P;
    case 10:
      return (reader.readStringOrNull(offset)) as P;
    case 11:
      return (reader.readLongOrNull(offset)) as P;
    case 12:
      return (reader.readStringOrNull(offset)) as P;
    case 13:
      return (reader.readStringOrNull(offset)) as P;
    case 14:
      return (reader.readLongOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _juzItemAyatCollectionGetId(JuzItemAyatCollection object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _juzItemAyatCollectionGetLinks(
    JuzItemAyatCollection object) {
  return [];
}

void _juzItemAyatCollectionAttach(
    IsarCollection<dynamic> col, Id id, JuzItemAyatCollection object) {
  object.id = id;
}

extension JuzItemAyatCollectionByIndex
    on IsarCollection<JuzItemAyatCollection> {
  Future<JuzItemAyatCollection?> getByAyatText(String? ayatText) {
    return getByIndex(r'ayatText', [ayatText]);
  }

  JuzItemAyatCollection? getByAyatTextSync(String? ayatText) {
    return getByIndexSync(r'ayatText', [ayatText]);
  }

  Future<bool> deleteByAyatText(String? ayatText) {
    return deleteByIndex(r'ayatText', [ayatText]);
  }

  bool deleteByAyatTextSync(String? ayatText) {
    return deleteByIndexSync(r'ayatText', [ayatText]);
  }

  Future<List<JuzItemAyatCollection?>> getAllByAyatText(
      List<String?> ayatTextValues) {
    final values = ayatTextValues.map((e) => [e]).toList();
    return getAllByIndex(r'ayatText', values);
  }

  List<JuzItemAyatCollection?> getAllByAyatTextSync(
      List<String?> ayatTextValues) {
    final values = ayatTextValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'ayatText', values);
  }

  Future<int> deleteAllByAyatText(List<String?> ayatTextValues) {
    final values = ayatTextValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'ayatText', values);
  }

  int deleteAllByAyatTextSync(List<String?> ayatTextValues) {
    final values = ayatTextValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'ayatText', values);
  }

  Future<Id> putByAyatText(JuzItemAyatCollection object) {
    return putByIndex(r'ayatText', object);
  }

  Id putByAyatTextSync(JuzItemAyatCollection object, {bool saveLinks = true}) {
    return putByIndexSync(r'ayatText', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByAyatText(List<JuzItemAyatCollection> objects) {
    return putAllByIndex(r'ayatText', objects);
  }

  List<Id> putAllByAyatTextSync(List<JuzItemAyatCollection> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'ayatText', objects, saveLinks: saveLinks);
  }
}

extension JuzItemAyatCollectionQueryWhereSort
    on QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QWhere> {
  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhere>
      anyAyatNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'ayatNumber'),
      );
    });
  }
}

extension JuzItemAyatCollectionQueryWhere on QueryBuilder<JuzItemAyatCollection,
    JuzItemAyatCollection, QWhereClause> {
  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      idNotEqualTo(Id id) {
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

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      idBetween(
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

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      ayatNumberIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'ayatNumber',
        value: [null],
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      ayatNumberIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'ayatNumber',
        lower: [null],
        includeLower: false,
        upper: [],
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      ayatNumberEqualTo(int? ayatNumber) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'ayatNumber',
        value: [ayatNumber],
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      ayatNumberNotEqualTo(int? ayatNumber) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'ayatNumber',
              lower: [],
              upper: [ayatNumber],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'ayatNumber',
              lower: [ayatNumber],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'ayatNumber',
              lower: [ayatNumber],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'ayatNumber',
              lower: [],
              upper: [ayatNumber],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      ayatNumberGreaterThan(
    int? ayatNumber, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'ayatNumber',
        lower: [ayatNumber],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      ayatNumberLessThan(
    int? ayatNumber, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'ayatNumber',
        lower: [],
        upper: [ayatNumber],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      ayatNumberBetween(
    int? lowerAyatNumber,
    int? upperAyatNumber, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'ayatNumber',
        lower: [lowerAyatNumber],
        includeLower: includeLower,
        upper: [upperAyatNumber],
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      ayatTextIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'ayatText',
        value: [null],
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      ayatTextIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'ayatText',
        lower: [null],
        includeLower: false,
        upper: [],
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      ayatTextEqualTo(String? ayatText) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'ayatText',
        value: [ayatText],
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterWhereClause>
      ayatTextNotEqualTo(String? ayatText) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'ayatText',
              lower: [],
              upper: [ayatText],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'ayatText',
              lower: [ayatText],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'ayatText',
              lower: [ayatText],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'ayatText',
              lower: [],
              upper: [ayatText],
              includeUpper: false,
            ));
      }
    });
  }
}

extension JuzItemAyatCollectionQueryFilter on QueryBuilder<
    JuzItemAyatCollection, JuzItemAyatCollection, QFilterCondition> {
  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatHizbQuarterIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ayatHizbQuarter',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatHizbQuarterIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ayatHizbQuarter',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatHizbQuarterEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ayatHizbQuarter',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatHizbQuarterGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ayatHizbQuarter',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatHizbQuarterLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ayatHizbQuarter',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatHizbQuarterBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ayatHizbQuarter',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatJuzNumberIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ayatJuzNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatJuzNumberIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ayatJuzNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatJuzNumberEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ayatJuzNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatJuzNumberGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ayatJuzNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatJuzNumberLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ayatJuzNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatJuzNumberBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ayatJuzNumber',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatManzilNumberIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ayatManzilNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatManzilNumberIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ayatManzilNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatManzilNumberEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ayatManzilNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatManzilNumberGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ayatManzilNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatManzilNumberLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ayatManzilNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatManzilNumberBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ayatManzilNumber',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatNumberIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ayatNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatNumberIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ayatNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatNumberEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ayatNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatNumberGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ayatNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatNumberLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ayatNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatNumberBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ayatNumber',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatNumberInSurahIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ayatNumberInSurah',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatNumberInSurahIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ayatNumberInSurah',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatNumberInSurahEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ayatNumberInSurah',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatNumberInSurahGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ayatNumberInSurah',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatNumberInSurahLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ayatNumberInSurah',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatNumberInSurahBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ayatNumberInSurah',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatPageNumberIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ayatPageNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatPageNumberIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ayatPageNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatPageNumberEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ayatPageNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatPageNumberGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ayatPageNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatPageNumberLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ayatPageNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatPageNumberBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ayatPageNumber',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatRukuNumberIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ayatRukuNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatRukuNumberIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ayatRukuNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatRukuNumberEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ayatRukuNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatRukuNumberGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ayatRukuNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatRukuNumberLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ayatRukuNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatRukuNumberBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ayatRukuNumber',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatSajdaIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ayatSajda',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatSajdaIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ayatSajda',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatSajdaEqualTo(bool? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ayatSajda',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatTextIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ayatText',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatTextIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ayatText',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatTextEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ayatText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatTextGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ayatText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatTextLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ayatText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatTextBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ayatText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatTextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'ayatText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatTextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'ayatText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
          QAfterFilterCondition>
      ayatTextContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'ayatText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
          QAfterFilterCondition>
      ayatTextMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'ayatText',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ayatText',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> ayatTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'ayatText',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> idLessThan(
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

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> idBetween(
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

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'surahAyatEnglishName',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'surahAyatEnglishName',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishNameEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahAyatEnglishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishNameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'surahAyatEnglishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishNameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'surahAyatEnglishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishNameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'surahAyatEnglishName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'surahAyatEnglishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'surahAyatEnglishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
          QAfterFilterCondition>
      surahAyatEnglishNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'surahAyatEnglishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
          QAfterFilterCondition>
      surahAyatEnglishNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'surahAyatEnglishName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahAyatEnglishName',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'surahAyatEnglishName',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishTranslationIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'surahAyatEnglishTranslation',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishTranslationIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'surahAyatEnglishTranslation',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishTranslationEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahAyatEnglishTranslation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishTranslationGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'surahAyatEnglishTranslation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishTranslationLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'surahAyatEnglishTranslation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishTranslationBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'surahAyatEnglishTranslation',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishTranslationStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'surahAyatEnglishTranslation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishTranslationEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'surahAyatEnglishTranslation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
          QAfterFilterCondition>
      surahAyatEnglishTranslationContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'surahAyatEnglishTranslation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
          QAfterFilterCondition>
      surahAyatEnglishTranslationMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'surahAyatEnglishTranslation',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishTranslationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahAyatEnglishTranslation',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatEnglishTranslationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'surahAyatEnglishTranslation',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatNumberIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'surahAyatNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatNumberIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'surahAyatNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatNumberEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahAyatNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatNumberGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'surahAyatNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatNumberLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'surahAyatNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatNumberBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'surahAyatNumber',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatRevelationTypeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'surahAyatRevelationType',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatRevelationTypeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'surahAyatRevelationType',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatRevelationTypeEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahAyatRevelationType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatRevelationTypeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'surahAyatRevelationType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatRevelationTypeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'surahAyatRevelationType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatRevelationTypeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'surahAyatRevelationType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatRevelationTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'surahAyatRevelationType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatRevelationTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'surahAyatRevelationType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
          QAfterFilterCondition>
      surahAyatRevelationTypeContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'surahAyatRevelationType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
          QAfterFilterCondition>
      surahAyatRevelationTypeMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'surahAyatRevelationType',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatRevelationTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahAyatRevelationType',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatRevelationTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'surahAyatRevelationType',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatTextIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'surahAyatText',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatTextIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'surahAyatText',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatTextEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahAyatText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatTextGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'surahAyatText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatTextLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'surahAyatText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatTextBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'surahAyatText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatTextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'surahAyatText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatTextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'surahAyatText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
          QAfterFilterCondition>
      surahAyatTextContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'surahAyatText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
          QAfterFilterCondition>
      surahAyatTextMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'surahAyatText',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahAyatText',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahAyatTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'surahAyatText',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahNumberIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'surahNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahNumberIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'surahNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahNumberEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahNumberGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'surahNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahNumberLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'surahNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection,
      QAfterFilterCondition> surahNumberBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'surahNumber',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension JuzItemAyatCollectionQueryObject on QueryBuilder<
    JuzItemAyatCollection, JuzItemAyatCollection, QFilterCondition> {}

extension JuzItemAyatCollectionQueryLinks on QueryBuilder<JuzItemAyatCollection,
    JuzItemAyatCollection, QFilterCondition> {}

extension JuzItemAyatCollectionQuerySortBy
    on QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QSortBy> {
  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatHizbQuarter() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatHizbQuarter', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatHizbQuarterDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatHizbQuarter', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatJuzNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatJuzNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatJuzNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatJuzNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatManzilNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatManzilNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatManzilNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatManzilNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatNumberInSurah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatNumberInSurah', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatNumberInSurahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatNumberInSurah', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatPageNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatPageNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatPageNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatPageNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatRukuNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatRukuNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatRukuNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatRukuNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatSajda() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatSajda', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatSajdaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatSajda', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatText', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortByAyatTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatText', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortBySurahAyatEnglishName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatEnglishName', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortBySurahAyatEnglishNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatEnglishName', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortBySurahAyatEnglishTranslation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatEnglishTranslation', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortBySurahAyatEnglishTranslationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatEnglishTranslation', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortBySurahAyatNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortBySurahAyatNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortBySurahAyatRevelationType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatRevelationType', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortBySurahAyatRevelationTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatRevelationType', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortBySurahAyatText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatText', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortBySurahAyatTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatText', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortBySurahNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      sortBySurahNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahNumber', Sort.desc);
    });
  }
}

extension JuzItemAyatCollectionQuerySortThenBy
    on QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QSortThenBy> {
  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatHizbQuarter() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatHizbQuarter', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatHizbQuarterDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatHizbQuarter', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatJuzNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatJuzNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatJuzNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatJuzNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatManzilNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatManzilNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatManzilNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatManzilNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatNumberInSurah() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatNumberInSurah', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatNumberInSurahDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatNumberInSurah', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatPageNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatPageNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatPageNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatPageNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatRukuNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatRukuNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatRukuNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatRukuNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatSajda() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatSajda', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatSajdaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatSajda', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatText', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByAyatTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ayatText', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenBySurahAyatEnglishName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatEnglishName', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenBySurahAyatEnglishNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatEnglishName', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenBySurahAyatEnglishTranslation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatEnglishTranslation', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenBySurahAyatEnglishTranslationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatEnglishTranslation', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenBySurahAyatNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenBySurahAyatNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenBySurahAyatRevelationType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatRevelationType', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenBySurahAyatRevelationTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatRevelationType', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenBySurahAyatText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatText', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenBySurahAyatTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatText', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenBySurahNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QAfterSortBy>
      thenBySurahNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahNumber', Sort.desc);
    });
  }
}

extension JuzItemAyatCollectionQueryWhereDistinct
    on QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct> {
  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctByAyatHizbQuarter() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ayatHizbQuarter');
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctByAyatJuzNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ayatJuzNumber');
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctByAyatManzilNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ayatManzilNumber');
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctByAyatNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ayatNumber');
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctByAyatNumberInSurah() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ayatNumberInSurah');
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctByAyatPageNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ayatPageNumber');
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctByAyatRukuNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ayatRukuNumber');
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctByAyatSajda() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ayatSajda');
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctByAyatText({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ayatText', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctBySurahAyatEnglishName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'surahAyatEnglishName',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctBySurahAyatEnglishTranslation({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'surahAyatEnglishTranslation',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctBySurahAyatNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'surahAyatNumber');
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctBySurahAyatRevelationType({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'surahAyatRevelationType',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctBySurahAyatText({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'surahAyatText',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JuzItemAyatCollection, JuzItemAyatCollection, QDistinct>
      distinctBySurahNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'surahNumber');
    });
  }
}

extension JuzItemAyatCollectionQueryProperty on QueryBuilder<
    JuzItemAyatCollection, JuzItemAyatCollection, QQueryProperty> {
  QueryBuilder<JuzItemAyatCollection, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<JuzItemAyatCollection, int?, QQueryOperations>
      ayatHizbQuarterProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ayatHizbQuarter');
    });
  }

  QueryBuilder<JuzItemAyatCollection, int?, QQueryOperations>
      ayatJuzNumberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ayatJuzNumber');
    });
  }

  QueryBuilder<JuzItemAyatCollection, int?, QQueryOperations>
      ayatManzilNumberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ayatManzilNumber');
    });
  }

  QueryBuilder<JuzItemAyatCollection, int?, QQueryOperations>
      ayatNumberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ayatNumber');
    });
  }

  QueryBuilder<JuzItemAyatCollection, int?, QQueryOperations>
      ayatNumberInSurahProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ayatNumberInSurah');
    });
  }

  QueryBuilder<JuzItemAyatCollection, int?, QQueryOperations>
      ayatPageNumberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ayatPageNumber');
    });
  }

  QueryBuilder<JuzItemAyatCollection, int?, QQueryOperations>
      ayatRukuNumberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ayatRukuNumber');
    });
  }

  QueryBuilder<JuzItemAyatCollection, bool?, QQueryOperations>
      ayatSajdaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ayatSajda');
    });
  }

  QueryBuilder<JuzItemAyatCollection, String?, QQueryOperations>
      ayatTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ayatText');
    });
  }

  QueryBuilder<JuzItemAyatCollection, String?, QQueryOperations>
      surahAyatEnglishNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'surahAyatEnglishName');
    });
  }

  QueryBuilder<JuzItemAyatCollection, String?, QQueryOperations>
      surahAyatEnglishTranslationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'surahAyatEnglishTranslation');
    });
  }

  QueryBuilder<JuzItemAyatCollection, int?, QQueryOperations>
      surahAyatNumberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'surahAyatNumber');
    });
  }

  QueryBuilder<JuzItemAyatCollection, String?, QQueryOperations>
      surahAyatRevelationTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'surahAyatRevelationType');
    });
  }

  QueryBuilder<JuzItemAyatCollection, String?, QQueryOperations>
      surahAyatTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'surahAyatText');
    });
  }

  QueryBuilder<JuzItemAyatCollection, int?, QQueryOperations>
      surahNumberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'surahNumber');
    });
  }
}
