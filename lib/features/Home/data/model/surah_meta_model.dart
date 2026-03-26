import 'package:quran_project/features/Home/domain/entities/surah_meta_entity.dart';

class SurahMetaModel extends SurahMetaEntity {
  SurahMetaModel({
    required super.suratNumber,
    required super.suratNameArab,
    required super.suratNameEnglish,
    required super.suratEnglishTranslation,
    required super.numAyatSurat,
    required super.tipeSurat,
  });

  factory SurahMetaModel.fromJson(Map<String, dynamic> data) {
    return SurahMetaModel(
      suratNumber: data['number'],
      suratNameArab: data['name'],
      suratNameEnglish: data['englishName'],
      suratEnglishTranslation: data['englishNameTranslation'],
      numAyatSurat: data['numberOfAyahs'],
      tipeSurat: data['revelationType'],
    );
  }
}
