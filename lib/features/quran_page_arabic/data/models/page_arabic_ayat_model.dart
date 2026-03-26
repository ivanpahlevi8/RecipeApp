import 'package:quran_project/features/quran_page_arabic/data/models/page_arabic_ayat_surah_model.dart';
import 'package:quran_project/features/quran_page_arabic/domain/entities/page_arabic_ayat_entity.dart';

class PageArabicAyatModel extends PageArabicAyatEntity {
  PageArabicAyatModel({
    required super.ayatNumber,
    required super.ayatText,
    required super.ayatSurah,
    required super.ayatNumberInSurah,
    required super.ayatJuz,
    required super.ayatManzil,
    required super.ayatPage,
    required super.ayatRuku,
    required super.ayatHizbQuarter,
    required super.ayatSajda,
  });

  factory PageArabicAyatModel.fromJson(Map<String, dynamic> jsonData) {
    // create ayat surah model
    final PageArabicAyatSurahModel surahModel =
        PageArabicAyatSurahModel.fromJson(
      (jsonData['surah'] ?? {}) as Map<String, dynamic>,
    );

    return PageArabicAyatModel(
      ayatNumber: jsonData['number'] ?? 0,
      ayatText: jsonData['text'] ?? "",
      ayatSurah: surahModel,
      ayatNumberInSurah: jsonData['numberInSurah'] ?? 0,
      ayatJuz: jsonData['juz'],
      ayatManzil: jsonData['manzil'],
      ayatPage: jsonData['page'],
      ayatRuku: jsonData['ruku'],
      ayatHizbQuarter: jsonData['hizbQuarter'],
      ayatSajda: jsonData['sajda'],
    );
  }
}
