import 'package:quran_project/features/Sajadah/data/models/sajda_model.dart';
import 'package:quran_project/features/Sajadah/data/models/surah_sajda_model.dart';
import 'package:quran_project/features/Sajadah/domain/entities/ayat_sajda_entity.dart';
import 'package:quran_project/features/Sajadah/domain/entities/sajda_entity.dart';
import 'package:quran_project/features/Sajadah/domain/entities/surah_sajda_entity.dart';

class AyatSajdaModel extends AyatSajdaEntity {
  AyatSajdaModel({
    required super.number,
    required super.text,
    required super.surahSajdaEntity,
    required super.numberInSurah,
    required super.juz,
    required super.manzil,
    required super.page,
    required super.ruku,
    required super.hizbQuarter,
    required super.sajdaEntity,
  });

  factory AyatSajdaModel.fromJson(Map<String, dynamic> jsonData) {
    // create surah sajda entity
    SurahSajdaEntity surahSajdaEntity = SurahSajdaModel.fromJson(
      (jsonData['surah'] ?? {}) as Map<String, dynamic>,
    );

    // create sajda entity
    SajdaEntity sajdaEntity = SajdaModel.fromJson(
      (jsonData['sajda'] ?? {}) as Map<String, dynamic>,
    );

    return AyatSajdaModel(
      number: jsonData['number'] ?? 1,
      text: jsonData['text'] ?? "",
      surahSajdaEntity: surahSajdaEntity,
      numberInSurah: jsonData['numberInSurah'] ?? 1,
      juz: jsonData['juz'] ?? 1,
      manzil: jsonData['manzil'] ?? 1,
      page: jsonData['page'] ?? 1,
      ruku: jsonData['ruku'] ?? 1,
      hizbQuarter: jsonData['hizbQuarter'] ?? 1,
      sajdaEntity: sajdaEntity,
    );
  }
}
