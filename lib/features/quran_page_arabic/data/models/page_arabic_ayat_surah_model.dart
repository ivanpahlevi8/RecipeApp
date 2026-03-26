import 'package:quran_project/features/quran_page_arabic/domain/entities/page_arabic_ayat_surah_entity.dart';

class PageArabicAyatSurahModel extends PageArabicAyatSurahEntity {
  PageArabicAyatSurahModel({
    required super.surahAyatNumber,
    required super.surahAyatText,
    required super.surahAyatEnglishName,
    required super.surahAyatEnglishTranslation,
    required super.surahAyatRevelationType,
    required super.surahNumberOfAyats,
  });

  factory PageArabicAyatSurahModel.fromJson(Map<String, dynamic> jsonData) {
    return PageArabicAyatSurahModel(
      surahAyatNumber: jsonData['number'] ?? 0,
      surahAyatText: jsonData['name'] ?? "",
      surahAyatEnglishName: jsonData['englishName'] ?? "",
      surahAyatEnglishTranslation: jsonData['englishNameTranslation'] ?? "",
      surahAyatRevelationType: jsonData['revelationType'] ?? "",
      surahNumberOfAyats: jsonData['numberOfAyahs'] ?? 0,
    );
  }
}
