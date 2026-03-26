import 'package:isar/isar.dart';

part 'juz_item_ayat_surah_collection.g.dart';

@Collection()
class JuzItemAyatSurahCollection {
  Id id = Isar.autoIncrement;

  @Index()
  int? surahNumber;

  @Index(unique: true, replace: false)
  String? surahText;

  @Index(unique: true, replace: false)
  String? surahEnglishName;

  @Index(unique: true, replace: false)
  String? surahEnglishTranslation;

  String? surahRevelationType;

  int? surahAyatNumber;
}
