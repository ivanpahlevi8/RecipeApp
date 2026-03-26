import 'package:quran_project/features/all_surah/domain/entities/surah_ayat_audio_entity.dart';

class SurahAudioMetaEntity {
  final int surahNumber;
  final String surahNameArab;
  final String surahNameEnglish;
  final String surahTranslation;
  final String surahType;
  final int numberOFAyat;
  final List<SurahAyatAudioEntity> ayatReferences;

  const SurahAudioMetaEntity({
    required this.surahNumber,
    required this.surahNameArab,
    required this.surahNameEnglish,
    required this.surahTranslation,
    required this.surahType,
    required this.numberOFAyat,
    required this.ayatReferences,
  });
}
