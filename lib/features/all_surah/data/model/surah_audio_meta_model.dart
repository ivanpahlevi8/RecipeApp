import 'package:quran_project/features/all_surah/data/model/surah_ayat_audio_model.dart';
import 'package:quran_project/features/all_surah/domain/entities/surah_audio_meta_entity.dart';

class SurahAudioMetaModel extends SurahAudioMetaEntity {
  SurahAudioMetaModel({
    required super.surahNumber,
    required super.surahNameArab,
    required super.surahNameEnglish,
    required super.surahTranslation,
    required super.surahType,
    required super.numberOFAyat,
    required super.ayatReferences,
  });

  factory SurahAudioMetaModel.fromJson(Map<String, dynamic> jsonData) {
    // create ayah references list
    List<SurahAyatAudioModel> ayatReferences =
        ((jsonData['ayahs'] ?? []) as List<dynamic>).map((e) {
      return SurahAyatAudioModel.fromJson(e);
    }).toList();

    return SurahAudioMetaModel(
      surahNumber: jsonData['number'] ?? 0,
      surahNameArab: jsonData['name'] ?? "",
      surahNameEnglish: jsonData['englishName'] ?? "",
      surahTranslation: jsonData['englishNameTranslation'] ?? "",
      surahType: jsonData['revelationType'] ?? "",
      numberOFAyat: jsonData['numberOfAyahs'] ?? 0,
      ayatReferences: ayatReferences,
    );
  }
}
