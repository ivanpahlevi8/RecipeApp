import 'package:quran_project/features/Search/domain/entities/surah_search_entity.dart';

class SurahSearchModel extends SurahSearchEntity {
  SurahSearchModel({
    required super.number,
    required super.arabName,
    required super.englishName,
    required super.englishNameTranslation,
    required super.surahType,
  });

  factory SurahSearchModel.fromJson(Map<String, dynamic> jsonData) {
    return SurahSearchModel(
      number: jsonData['number'],
      arabName: jsonData['name'],
      englishName: jsonData['englishName'],
      englishNameTranslation: jsonData['englishNameTranslation'],
      surahType: jsonData['revelationType'],
    );
  }
}
