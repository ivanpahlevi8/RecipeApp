import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_surah_model.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_ayat_entitiy.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_ayat_surah_entity.dart';

class JuzItemAyatModel extends JuzItemAyatEntitiy {
  JuzItemAyatModel({
    required super.ayatNumber,
    required super.ayatText,
    required super.ayatSurah,
    required super.ayatNumberInSurah,
    required super.ayatJuzNumber,
    required super.ayatManzilNumber,
    required super.ayatPageNumber,
    required super.ayatRukuNumber,
    required super.ayatHizbQuarter,
    required super.ayatSajda,
  });

  factory JuzItemAyatModel.fromJson(Map<String, dynamic> jsonData) {
    // parse the ayat surah model
    final JuzItemAyatSurahEntity ayatSurahModel =
        JuzItemAyatSurahModel.fromJson(
            (jsonData['surah'] ?? {}) as Map<String, dynamic>);

    return JuzItemAyatModel(
      ayatNumber: jsonData['number'] ?? 0,
      ayatText: jsonData['text'] ?? "",
      ayatSurah: ayatSurahModel,
      ayatNumberInSurah: jsonData['numberInSurah'] ?? 0,
      ayatJuzNumber: jsonData['juz'] ?? 0,
      ayatManzilNumber: jsonData['manzil'] ?? 0,
      ayatPageNumber: jsonData['page'] ?? 0,
      ayatRukuNumber: jsonData['ruku'],
      ayatHizbQuarter: jsonData['hizbQuarter'] ?? 0,
      ayatSajda: false,
    );
  }
}
