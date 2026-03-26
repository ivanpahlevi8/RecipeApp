import 'package:quran_project/features/quran_page_translation/domain/entities/page_translation_surah_entity.dart';

class PageTranslationSurahModel extends PageTranslationSurahEntity {
  PageTranslationSurahModel({
    required super.surahNumber,
    required super.surahNameEnglish,
    required super.surahNameTranslationEnglish,
    required super.surahNameRevelationType,
    required super.surahNameArab,
    required super.numberOfAyats,
  });

  factory PageTranslationSurahModel.fromJson(Map<String, dynamic> jsonData) {
    return PageTranslationSurahModel(
      surahNumber: jsonData['number'] ?? 0,
      surahNameEnglish: jsonData['name'] ?? "",
      surahNameTranslationEnglish: jsonData['englishName'] ?? "",
      surahNameRevelationType: jsonData['englishNameTranslation'] ?? "",
      surahNameArab: jsonData['revelationType'] ?? "",
      numberOfAyats: jsonData['numberOfAyahs'] ?? 0,
    );
  }
}
