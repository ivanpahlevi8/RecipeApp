import 'package:quran_project/features/all_surah/domain/entities/surah_data_entity.dart';

class SurahDataModel extends SurahDataEntity {
  SurahDataModel({
    required super.surahNumber,
    required super.surahNameArab,
    required super.surahNameEnglish,
    required super.surahNameTranslation,
    required super.surahNumberAyat,
    required super.surahType,
  });

  factory SurahDataModel.fromJson(Map<String, dynamic> jsonData) {
    return SurahDataModel(
      surahNumber: jsonData['number'] ?? -1,
      surahNameArab: jsonData['name'] ?? "",
      surahNameEnglish: jsonData['englishName'] ?? "",
      surahNameTranslation: jsonData['englishNameTranslation'] ?? "",
      surahNumberAyat: jsonData['numberOfAyahs'] ?? 0,
      surahType: jsonData['revelationType'] ?? false,
    );
  }
}
