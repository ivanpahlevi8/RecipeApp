import 'package:quran_project/features/Sajadah/domain/entities/surah_sajda_entity.dart';

class SurahSajdaModel extends SurahSajdaEntity {
  SurahSajdaModel({
    required super.number,
    required super.name,
    required super.englishName,
    required super.englishNameTranslation,
    required super.surahType,
    required super.numberOfAyat,
  });

  factory SurahSajdaModel.fromJson(Map<String, dynamic> jsonData) {
    return SurahSajdaModel(
      number: jsonData['number'] ?? 1,
      name: jsonData['name'] ?? "",
      englishName: jsonData['englishName'] ?? "",
      englishNameTranslation: jsonData['englishNameTranslation'] ?? "",
      surahType: jsonData['revelationType'] ?? "",
      numberOfAyat: jsonData['numberOfAyahs'] ?? 1,
    );
  }
}
