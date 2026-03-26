import 'package:isar/isar.dart';

part 'juz_item_ayat_collection.g.dart';

@Collection()
class JuzItemAyatCollection {
  Id id = Isar.autoIncrement;

  @Index()
  int? ayatNumber;

  @Index(unique: true, replace: true)
  String? ayatText;

  int? surahNumber;

  String? surahAyatText;

  String? surahAyatEnglishName;

  String? surahAyatEnglishTranslation;

  String? surahAyatRevelationType;

  int? surahAyatNumber;

  int? ayatNumberInSurah;

  int? ayatJuzNumber;

  int? ayatManzilNumber;

  int? ayatPageNumber;

  int? ayatRukuNumber;

  int? ayatHizbQuarter;

  bool? ayatSajda;
}
