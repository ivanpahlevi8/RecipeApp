import 'package:quran_project/features/all_surah/domain/entities/surah_ayat_audio_entity.dart';

class SurahAyatAudioModel extends SurahAyatAudioEntity {
  SurahAyatAudioModel({
    required super.ayatNumberQuran,
    required super.audioSource,
    required super.audioSecondary,
    required super.surahArabText,
    required super.ayatNumberSurah,
    required super.juzNumber,
    required super.manzilNumber,
    required super.pageNumber,
    required super.rukuNumber,
    required super.hizbQuarter,
    required super.isSajadah,
  });

  factory SurahAyatAudioModel.fromJson(Map<String, dynamic> jsonData) {
    // get strling list of audion secondary
    List<String> secondaryAudio =
        (jsonData['audioSecondary'] ?? []).cast<String>();

    return SurahAyatAudioModel(
      ayatNumberQuran: jsonData['number'] ?? 0,
      audioSource: jsonData['audio'] ?? 0,
      audioSecondary: secondaryAudio,
      surahArabText: jsonData['text'] ?? "",
      ayatNumberSurah: jsonData['numberInSurah'] ?? 0,
      juzNumber: jsonData['juz'] ?? 0,
      manzilNumber: jsonData['manzil'] ?? 0,
      pageNumber: jsonData['page'] ?? 0,
      rukuNumber: jsonData['ruku'] ?? 0,
      hizbQuarter: jsonData['hizbQuarter'] ?? 0,
      isSajadah: jsonData['sajda'] ?? false,
    );
  }
}
