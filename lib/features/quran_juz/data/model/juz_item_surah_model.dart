import 'package:quran_project/features/quran_juz/domain/entity/juz_item_surah_entity.dart';

class JuzItemSurahModel extends JuzItemSurahEntity {
  JuzItemSurahModel({
    required super.surahNumber,
    required super.surahName,
    required super.surahEnglishName,
    required super.surahEnglishNameTranslation,
    required super.surahRevelation,
    required super.numberOfAyats,
  });

  factory JuzItemSurahModel.fromJson(Map<String, dynamic> jsonData) {
    return JuzItemSurahModel(
      surahNumber: jsonData['number'] ?? 0,
      surahName: jsonData['name'] ?? "",
      surahEnglishName: jsonData['englishName'] ?? "",
      surahEnglishNameTranslation: jsonData['englishNameTranslation'] ?? "",
      surahRevelation: jsonData['revelationType'] ?? "",
      numberOfAyats: jsonData['numberOfAyahs'] ?? "",
    );
  }
}
