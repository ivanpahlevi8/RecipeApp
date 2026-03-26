import 'package:quran_project/features/quran_juz/domain/entity/juz_item_ayat_surah_entity.dart';

class JuzItemAyatSurahModel extends JuzItemAyatSurahEntity {
  JuzItemAyatSurahModel({
    required super.surahNumber,
    required super.surahText,
    required super.surahEnglishName,
    required super.surahEnglishTranslation,
    required super.surahRevelationType,
    required super.surahAyatNumber,
  });

  factory JuzItemAyatSurahModel.fromJson(Map<String, dynamic> jsonData) {
    return JuzItemAyatSurahModel(
      surahNumber: jsonData['number'] ?? 0,
      surahText: jsonData['name'] ?? "",
      surahEnglishName: jsonData['englishName'] ?? "",
      surahEnglishTranslation: jsonData['englishNameTranslation'] ?? "",
      surahRevelationType: jsonData['revelationType'] ?? "",
      surahAyatNumber: jsonData['numberOfAyahs'] ?? 0,
    );
  }
}
