import 'package:quran_project/features/Home/domain/entities/surah_ayat_entity.dart';

class SurahAyatModel extends SurahAyatEntity {
  SurahAyatModel({
    required super.ayatNumber,
    required super.ayatText,
    required super.numberAyatInSurah,
    required super.juzInfo,
    required super.manzilInfo,
    required super.quranPage,
    required super.ruku,
    required super.hizbQuarter,
    required super.isSajda,
  });

  factory SurahAyatModel.fromJson(Map<String, dynamic> jsonData) {
    return SurahAyatModel(
      ayatNumber: jsonData['number'] ?? 0,
      ayatText: jsonData['text'] ?? "No Arab",
      numberAyatInSurah: jsonData['numberInSurah'] ?? 0,
      juzInfo: jsonData['juz'] ?? 0,
      manzilInfo: jsonData['manzil'] ?? 0,
      quranPage: jsonData['page'] ?? 0,
      ruku: jsonData['ruku'] ?? 0,
      hizbQuarter: jsonData['hizbQuarter'] ?? 0,
      isSajda: jsonData['sajda'] ?? false,
    );
  }
}
