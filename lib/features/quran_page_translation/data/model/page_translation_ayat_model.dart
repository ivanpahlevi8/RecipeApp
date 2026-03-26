import 'package:quran_project/features/quran_page_translation/data/model/page_translation_surah_model.dart';
import 'package:quran_project/features/quran_page_translation/domain/entities/page_translation_ayat_entity.dart';

class PageTranslationAyatModel extends PageTranslationAyatEntity {
  PageTranslationAyatModel({
    required super.ayatNumber,
    required super.ayatText,
    required super.ayatPageSurah,
    required super.ayatNumberInSurah,
    required super.ayatNumberInJuz,
    required super.ayatNumberInManzil,
    required super.ayatNumberInPage,
    required super.ayatNumberRuku,
    required super.ayatNumberHizbQuarter,
    required super.ayatSajda,
  });

  factory PageTranslationAyatModel.fromJson(Map<String, dynamic> jsonData) {
    // get surah model
    final PageTranslationSurahModel surahModel =
        PageTranslationSurahModel.fromJson(
      (jsonData['surah'] ?? {}) as Map<String, dynamic>,
    );

    return PageTranslationAyatModel(
      ayatNumber: jsonData['number'] ?? 0,
      ayatText: jsonData['text'] ?? "",
      ayatPageSurah: surahModel,
      ayatNumberInSurah: jsonData['numberInSurah'] ?? 0,
      ayatNumberInJuz: jsonData['juz'] ?? 0,
      ayatNumberInManzil: jsonData['manzil'] ?? 0,
      ayatNumberInPage: jsonData['page'] ?? 0,
      ayatNumberRuku: jsonData['ruku'] ?? 0,
      ayatNumberHizbQuarter: jsonData['hizbQuarter'] ?? 0,
      ayatSajda: jsonData['sajda'] ?? false,
    );
  }
}
