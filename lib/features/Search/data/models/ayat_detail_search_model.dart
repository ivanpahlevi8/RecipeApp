import 'package:quran_project/features/Search/data/models/reciter_audio_edition_model.dart';
import 'package:quran_project/features/Search/data/models/surah_search_model.dart';
import 'package:quran_project/features/Search/domain/entities/ayat_detail_search_entity.dart';

class AyatDetailSearchModel extends AyatDetailSearchEntity {
  AyatDetailSearchModel({
    required super.number,
    required super.audio,
    required super.audioSecondary,
    required super.text,
    required super.reciterEdition,
    required super.surahSearchEntity,
    required super.numberInSurah,
    required super.juz,
    required super.manzil,
    required super.page,
    required super.ruku,
    required super.hizbQuarter,
    required super.isSajda,
  });

  factory AyatDetailSearchModel.fromJson(Map<String, dynamic> jsonData) {
    // create reciter edition model
    ReciterAudioEditionModel reciterAudioEditionModel =
        ReciterAudioEditionModel.fromJson(
      ((jsonData['edition'] ?? {}) as Map<String, dynamic>),
    );

    // create surah model
    SurahSearchModel surahSearchModel = SurahSearchModel.fromJson(
      ((jsonData['surah'] ?? {}) as Map<String, dynamic>),
    );

    return AyatDetailSearchModel(
      number: jsonData['number'] ?? 0,
      audio: jsonData['audio'] ?? "",
      audioSecondary: (jsonData['audioSecondary'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      text: jsonData['text'] ?? "",
      reciterEdition: reciterAudioEditionModel,
      surahSearchEntity: surahSearchModel,
      numberInSurah: jsonData['numberInSurah'] ?? 1,
      juz: jsonData['juz'] ?? 1,
      manzil: jsonData['manzil'] ?? 1,
      page: jsonData['page'] ?? 1,
      ruku: jsonData['ruku'] ?? 1,
      hizbQuarter: jsonData['hizbQuarter'] ?? 1,
      isSajda: jsonData['sajda'] ?? false,
    );
  }
}
