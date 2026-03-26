// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'juz_item_ayat_surah_collection.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetJuzItemAyatSurahCollectionCollection on Isar {
  IsarCollection<JuzItemAyatSurahCollection> get juzItemAyatSurahCollections =>
      this.collection();
}

const JuzItemAyatSurahCollectionSchema = CollectionSchema(
  name: r'JuzItemAyatSurahCollection',
  id: 5961410583622496079,
  properties: {
    r'surahAyatNumber': PropertySchema(
      id: 0,
      name: r'surahAyatNumber',
      type: IsarType.long,
    ),
    r'surahEnglishName': PropertySchema(
      id: 1,
      name: r'surahEnglishName',
      type: IsarType.string,
    ),
    r'surahEnglishTranslation': PropertySchema(
      id: 2,
      name: r'surahEnglishTranslation',
      type: IsarType.string,
    ),
    r'surahNumber': PropertySchema(
      id: 3,
      name: r'surahNumber',
      type: IsarType.long,
    ),
    r'surahRevelationType': PropertySchema(
      id: 4,
      name: r'surahRevelationType',
      type: IsarType.string,
    ),
    r'surahText': PropertySchema(
      id: 5,
      name: r'surahText',
      type: IsarType.string,
    )
  },
  estimateSize: _juzItemAyatSurahCollectionEstimateSize,
  serialize: _juzItemAyatSurahCollectionSerialize,
  deserialize: _juzItemAyatSurahCollectionDeserialize,
  deserializeProp: _juzItemAyatSurahCollectionDeserializeProp,
  idName: r'id',
  indexes: {
    r'surahNumber': IndexSchema(
      id: 9024003441292455669,
      name: r'surahNumber',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'surahNumber',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    ),
    r'surahText': IndexSchema(
      id: -6994991300789048948,
      name: r'surahText',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'surahText',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'surahEnglishName': IndexSchema(
      id: 3069276391864525042,
      name: r'surahEnglishName',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'surahEnglishName',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'surahEnglishTranslation': IndexSchema(
      id: -7732833142590409030,
      name: r'surahEnglishTranslation',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'surahEnglishTranslation',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _juzItemAyatSurahCollectionGetId,
  getLinks: _juzItemAyatSurahCollectionGetLinks,
  attach: _juzItemAyatSurahCollectionAttach,
  version: '3.1.0+1',
);

int _juzItemAyatSurahCollectionEstimateSize(
  JuzItemAyatSurahCollection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.surahEnglishName;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.surahEnglishTranslation;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.surahRevelationType;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.surahText;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _juzItemAyatSurahCollectionSerialize(
  JuzItemAyatSurahCollection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.surahAyatNumber);
  writer.writeString(offsets[1], object.surahEnglishName);
  writer.writeString(offsets[2], object.surahEnglishTranslation);
  writer.writeLong(offsets[3], object.surahNumber);
  writer.writeString(offsets[4], object.surahRevelationType);
  writer.writeString(offsets[5], object.surahText);
}

JuzItemAyatSurahCollection _juzItemAyatSurahCollectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = JuzItemAyatSurahCollection();
  object.id = id;
  object.surahAyatNumber = reader.readLongOrNull(offsets[0]);
  object.surahEnglishName = reader.readStringOrNull(offsets[1]);
  object.surahEnglishTranslation = reader.readStringOrNull(offsets[2]);
  object.surahNumber = reader.readLongOrNull(offsets[3]);
  object.surahRevelationType = reader.readStringOrNull(offsets[4]);
  object.surahText = reader.readStringOrNull(offsets[5]);
  return object;
}

P _juzItemAyatSurahCollectionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongOrNull(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readLongOrNull(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _juzItemAyatSurahCollectionGetId(JuzItemAyatSurahCollection object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _juzItemAyatSurahCollectionGetLinks(
    JuzItemAyatSurahCollection object) {
  return [];
}

void _juzItemAyatSurahCollectionAttach(
    IsarCollection<dynamic> col, Id id, JuzItemAyatSurahCollection object) {
  object.id = id;
}

extension JuzItemAyatSurahCollectionByIndex
    on IsarCollection<JuzItemAyatSurahCollection> {
  Future<JuzItemAyatSurahCollection?> getBySurahText(String? surahText) {
    return getByIndex(r'surahText', [surahText]);
  }

  JuzItemAyatSurahCollection? getBySurahTextSync(String? surahText) {
    return getByIndexSync(r'surahText', [surahText]);
  }

  Future<bool> deleteBySurahText(String? surahText) {
    return deleteByIndex(r'surahText', [surahText]);
  }

  bool deleteBySurahTextSync(String? surahText) {
    return deleteByIndexSync(r'surahText', [surahText]);
  }

  Future<List<JuzItemAyatSurahCollection?>> getAllBySurahText(
      List<String?> surahTextValues) {
    final values = surahTextValues.map((e) => [e]).toList();
    return getAllByIndex(r'surahText', values);
  }

  List<JuzItemAyatSurahCollection?> getAllBySurahTextSync(
      List<String?> surahTextValues) {
    final values = surahTextValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'surahText', values);
  }

  Future<int> deleteAllBySurahText(List<String?> surahTextValues) {
    final values = surahTextValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'surahText', values);
  }

  int deleteAllBySurahTextSync(List<String?> surahTextValues) {
    final values = surahTextValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'surahText', values);
  }

  Future<Id> putBySurahText(JuzItemAyatSurahCollection object) {
    return putByIndex(r'surahText', object);
  }

  Id putBySurahTextSync(JuzItemAyatSurahCollection object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'surahText', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllBySurahText(List<JuzItemAyatSurahCollection> objects) {
    return putAllByIndex(r'surahText', objects);
  }

  List<Id> putAllBySurahTextSync(List<JuzItemAyatSurahCollection> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'surahText', objects, saveLinks: saveLinks);
  }

  Future<JuzItemAyatSurahCollection?> getBySurahEnglishName(
      String? surahEnglishName) {
    return getByIndex(r'surahEnglishName', [surahEnglishName]);
  }

  JuzItemAyatSurahCollection? getBySurahEnglishNameSync(
      String? surahEnglishName) {
    return getByIndexSync(r'surahEnglishName', [surahEnglishName]);
  }

  Future<bool> deleteBySurahEnglishName(String? surahEnglishName) {
    return deleteByIndex(r'surahEnglishName', [surahEnglishName]);
  }

  bool deleteBySurahEnglishNameSync(String? surahEnglishName) {
    return deleteByIndexSync(r'surahEnglishName', [surahEnglishName]);
  }

  Future<List<JuzItemAyatSurahCollection?>> getAllBySurahEnglishName(
      List<String?> surahEnglishNameValues) {
    final values = surahEnglishNameValues.map((e) => [e]).toList();
    return getAllByIndex(r'surahEnglishName', values);
  }

  List<JuzItemAyatSurahCollection?> getAllBySurahEnglishNameSync(
      List<String?> surahEnglishNameValues) {
    final values = surahEnglishNameValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'surahEnglishName', values);
  }

  Future<int> deleteAllBySurahEnglishName(
      List<String?> surahEnglishNameValues) {
    final values = surahEnglishNameValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'surahEnglishName', values);
  }

  int deleteAllBySurahEnglishNameSync(List<String?> surahEnglishNameValues) {
    final values = surahEnglishNameValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'surahEnglishName', values);
  }

  Future<Id> putBySurahEnglishName(JuzItemAyatSurahCollection object) {
    return putByIndex(r'surahEnglishName', object);
  }

  Id putBySurahEnglishNameSync(JuzItemAyatSurahCollection object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'surahEnglishName', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllBySurahEnglishName(
      List<JuzItemAyatSurahCollection> objects) {
    return putAllByIndex(r'surahEnglishName', objects);
  }

  List<Id> putAllBySurahEnglishNameSync(
      List<JuzItemAyatSurahCollection> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'surahEnglishName', objects,
        saveLinks: saveLinks);
  }

  Future<JuzItemAyatSurahCollection?> getBySurahEnglishTranslation(
      String? surahEnglishTranslation) {
    return getByIndex(r'surahEnglishTranslation', [surahEnglishTranslation]);
  }

  JuzItemAyatSurahCollection? getBySurahEnglishTranslationSync(
      String? surahEnglishTranslation) {
    return getByIndexSync(
        r'surahEnglishTranslation', [surahEnglishTranslation]);
  }

  Future<bool> deleteBySurahEnglishTranslation(
      String? surahEnglishTranslation) {
    return deleteByIndex(r'surahEnglishTranslation', [surahEnglishTranslation]);
  }

  bool deleteBySurahEnglishTranslationSync(String? surahEnglishTranslation) {
    return deleteByIndexSync(
        r'surahEnglishTranslation', [surahEnglishTranslation]);
  }

  Future<List<JuzItemAyatSurahCollection?>> getAllBySurahEnglishTranslation(
      List<String?> surahEnglishTranslationValues) {
    final values = surahEnglishTranslationValues.map((e) => [e]).toList();
    return getAllByIndex(r'surahEnglishTranslation', values);
  }

  List<JuzItemAyatSurahCollection?> getAllBySurahEnglishTranslationSync(
      List<String?> surahEnglishTranslationValues) {
    final values = surahEnglishTranslationValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'surahEnglishTranslation', values);
  }

  Future<int> deleteAllBySurahEnglishTranslation(
      List<String?> surahEnglishTranslationValues) {
    final values = surahEnglishTranslationValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'surahEnglishTranslation', values);
  }

  int deleteAllBySurahEnglishTranslationSync(
      List<String?> surahEnglishTranslationValues) {
    final values = surahEnglishTranslationValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'surahEnglishTranslation', values);
  }

  Future<Id> putBySurahEnglishTranslation(JuzItemAyatSurahCollection object) {
    return putByIndex(r'surahEnglishTranslation', object);
  }

  Id putBySurahEnglishTranslationSync(JuzItemAyatSurahCollection object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'surahEnglishTranslation', object,
        saveLinks: saveLinks);
  }

  Future<List<Id>> putAllBySurahEnglishTranslation(
      List<JuzItemAyatSurahCollection> objects) {
    return putAllByIndex(r'surahEnglishTranslation', objects);
  }

  List<Id> putAllBySurahEnglishTranslationSync(
      List<JuzItemAyatSurahCollection> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'surahEnglishTranslation', objects,
        saveLinks: saveLinks);
  }
}

extension JuzItemAyatSurahCollectionQueryWhereSort on QueryBuilder<
    JuzItemAyatSurahCollection, JuzItemAyatSurahCollection, QWhere> {
  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhere> anySurahNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'surahNumber'),
      );
    });
  }
}

extension JuzItemAyatSurahCollectionQueryWhere on QueryBuilder<
    JuzItemAyatSurahCollection, JuzItemAyatSurahCollection, QWhereClause> {
  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> idBetween(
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

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahNumberIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'surahNumber',
        value: [null],
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahNumberIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'surahNumber',
        lower: [null],
        includeLower: false,
        upper: [],
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahNumberEqualTo(int? surahNumber) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'surahNumber',
        value: [surahNumber],
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahNumberNotEqualTo(int? surahNumber) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahNumber',
              lower: [],
              upper: [surahNumber],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahNumber',
              lower: [surahNumber],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahNumber',
              lower: [surahNumber],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahNumber',
              lower: [],
              upper: [surahNumber],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahNumberGreaterThan(
    int? surahNumber, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'surahNumber',
        lower: [surahNumber],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahNumberLessThan(
    int? surahNumber, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'surahNumber',
        lower: [],
        upper: [surahNumber],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahNumberBetween(
    int? lowerSurahNumber,
    int? upperSurahNumber, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'surahNumber',
        lower: [lowerSurahNumber],
        includeLower: includeLower,
        upper: [upperSurahNumber],
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahTextIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'surahText',
        value: [null],
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahTextIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'surahText',
        lower: [null],
        includeLower: false,
        upper: [],
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahTextEqualTo(String? surahText) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'surahText',
        value: [surahText],
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahTextNotEqualTo(String? surahText) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahText',
              lower: [],
              upper: [surahText],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahText',
              lower: [surahText],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahText',
              lower: [surahText],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahText',
              lower: [],
              upper: [surahText],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahEnglishNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'surahEnglishName',
        value: [null],
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahEnglishNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'surahEnglishName',
        lower: [null],
        includeLower: false,
        upper: [],
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahEnglishNameEqualTo(String? surahEnglishName) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'surahEnglishName',
        value: [surahEnglishName],
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahEnglishNameNotEqualTo(String? surahEnglishName) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahEnglishName',
              lower: [],
              upper: [surahEnglishName],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahEnglishName',
              lower: [surahEnglishName],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahEnglishName',
              lower: [surahEnglishName],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahEnglishName',
              lower: [],
              upper: [surahEnglishName],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahEnglishTranslationIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'surahEnglishTranslation',
        value: [null],
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterWhereClause> surahEnglishTranslationIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'surahEnglishTranslation',
        lower: [null],
        includeLower: false,
        upper: [],
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
          QAfterWhereClause>
      surahEnglishTranslationEqualTo(String? surahEnglishTranslation) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'surahEnglishTranslation',
        value: [surahEnglishTranslation],
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
          QAfterWhereClause>
      surahEnglishTranslationNotEqualTo(String? surahEnglishTranslation) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahEnglishTranslation',
              lower: [],
              upper: [surahEnglishTranslation],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahEnglishTranslation',
              lower: [surahEnglishTranslation],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahEnglishTranslation',
              lower: [surahEnglishTranslation],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'surahEnglishTranslation',
              lower: [],
              upper: [surahEnglishTranslation],
              includeUpper: false,
            ));
      }
    });
  }
}

extension JuzItemAyatSurahCollectionQueryFilter on QueryBuilder<
    JuzItemAyatSurahCollection, JuzItemAyatSurahCollection, QFilterCondition> {
  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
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

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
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

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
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

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahAyatNumberIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'surahAyatNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahAyatNumberIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'surahAyatNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahAyatNumberEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahAyatNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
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

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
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

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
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

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'surahEnglishName',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'surahEnglishName',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishNameEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahEnglishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishNameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'surahEnglishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishNameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'surahEnglishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishNameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'surahEnglishName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'surahEnglishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'surahEnglishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
          QAfterFilterCondition>
      surahEnglishNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'surahEnglishName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
          QAfterFilterCondition>
      surahEnglishNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'surahEnglishName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahEnglishName',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'surahEnglishName',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishTranslationIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'surahEnglishTranslation',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishTranslationIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'surahEnglishTranslation',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishTranslationEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahEnglishTranslation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishTranslationGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'surahEnglishTranslation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishTranslationLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'surahEnglishTranslation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishTranslationBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'surahEnglishTranslation',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishTranslationStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'surahEnglishTranslation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishTranslationEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'surahEnglishTranslation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
          QAfterFilterCondition>
      surahEnglishTranslationContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'surahEnglishTranslation',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
          QAfterFilterCondition>
      surahEnglishTranslationMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'surahEnglishTranslation',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishTranslationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahEnglishTranslation',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahEnglishTranslationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'surahEnglishTranslation',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahNumberIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'surahNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahNumberIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'surahNumber',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahNumberEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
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

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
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

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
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

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahRevelationTypeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'surahRevelationType',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahRevelationTypeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'surahRevelationType',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahRevelationTypeEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahRevelationType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahRevelationTypeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'surahRevelationType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahRevelationTypeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'surahRevelationType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahRevelationTypeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'surahRevelationType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahRevelationTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'surahRevelationType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahRevelationTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'surahRevelationType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
          QAfterFilterCondition>
      surahRevelationTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'surahRevelationType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
          QAfterFilterCondition>
      surahRevelationTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'surahRevelationType',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahRevelationTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahRevelationType',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahRevelationTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'surahRevelationType',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahTextIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'surahText',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahTextIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'surahText',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahTextEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahTextGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'surahText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahTextLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'surahText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahTextBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'surahText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahTextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'surahText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahTextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'surahText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
          QAfterFilterCondition>
      surahTextContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'surahText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
          QAfterFilterCondition>
      surahTextMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'surahText',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'surahText',
        value: '',
      ));
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterFilterCondition> surahTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'surahText',
        value: '',
      ));
    });
  }
}

extension JuzItemAyatSurahCollectionQueryObject on QueryBuilder<
    JuzItemAyatSurahCollection, JuzItemAyatSurahCollection, QFilterCondition> {}

extension JuzItemAyatSurahCollectionQueryLinks on QueryBuilder<
    JuzItemAyatSurahCollection, JuzItemAyatSurahCollection, QFilterCondition> {}

extension JuzItemAyatSurahCollectionQuerySortBy on QueryBuilder<
    JuzItemAyatSurahCollection, JuzItemAyatSurahCollection, QSortBy> {
  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> sortBySurahAyatNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> sortBySurahAyatNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> sortBySurahEnglishName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahEnglishName', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> sortBySurahEnglishNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahEnglishName', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> sortBySurahEnglishTranslation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahEnglishTranslation', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> sortBySurahEnglishTranslationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahEnglishTranslation', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> sortBySurahNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> sortBySurahNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> sortBySurahRevelationType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahRevelationType', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> sortBySurahRevelationTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahRevelationType', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> sortBySurahText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahText', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> sortBySurahTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahText', Sort.desc);
    });
  }
}

extension JuzItemAyatSurahCollectionQuerySortThenBy on QueryBuilder<
    JuzItemAyatSurahCollection, JuzItemAyatSurahCollection, QSortThenBy> {
  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> thenBySurahAyatNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> thenBySurahAyatNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahAyatNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> thenBySurahEnglishName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahEnglishName', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> thenBySurahEnglishNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahEnglishName', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> thenBySurahEnglishTranslation() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahEnglishTranslation', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> thenBySurahEnglishTranslationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahEnglishTranslation', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> thenBySurahNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahNumber', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> thenBySurahNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahNumber', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> thenBySurahRevelationType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahRevelationType', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> thenBySurahRevelationTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahRevelationType', Sort.desc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> thenBySurahText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahText', Sort.asc);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QAfterSortBy> thenBySurahTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'surahText', Sort.desc);
    });
  }
}

extension JuzItemAyatSurahCollectionQueryWhereDistinct on QueryBuilder<
    JuzItemAyatSurahCollection, JuzItemAyatSurahCollection, QDistinct> {
  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QDistinct> distinctBySurahAyatNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'surahAyatNumber');
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QDistinct> distinctBySurahEnglishName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'surahEnglishName',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
          QDistinct>
      distinctBySurahEnglishTranslation({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'surahEnglishTranslation',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QDistinct> distinctBySurahNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'surahNumber');
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QDistinct> distinctBySurahRevelationType({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'surahRevelationType',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, JuzItemAyatSurahCollection,
      QDistinct> distinctBySurahText({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'surahText', caseSensitive: caseSensitive);
    });
  }
}

extension JuzItemAyatSurahCollectionQueryProperty on QueryBuilder<
    JuzItemAyatSurahCollection, JuzItemAyatSurahCollection, QQueryProperty> {
  QueryBuilder<JuzItemAyatSurahCollection, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, int?, QQueryOperations>
      surahAyatNumberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'surahAyatNumber');
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, String?, QQueryOperations>
      surahEnglishNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'surahEnglishName');
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, String?, QQueryOperations>
      surahEnglishTranslationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'surahEnglishTranslation');
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, int?, QQueryOperations>
      surahNumberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'surahNumber');
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, String?, QQueryOperations>
      surahRevelationTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'surahRevelationType');
    });
  }

  QueryBuilder<JuzItemAyatSurahCollection, String?, QQueryOperations>
      surahTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'surahText');
    });
  }
}
