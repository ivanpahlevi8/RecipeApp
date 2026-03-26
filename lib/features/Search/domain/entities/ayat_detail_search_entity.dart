import 'package:quran_project/features/Search/domain/entities/reciter_audio_edition_entity.dart';
import 'package:quran_project/features/Search/domain/entities/surah_search_entity.dart';

class AyatDetailSearchEntity {
  final int number;
  final String audio;
  final List<String> audioSecondary;
  final String text;
  final ReciterAudioEditionEntity reciterEdition;
  final SurahSearchEntity surahSearchEntity;
  final int numberInSurah;
  final int juz;
  final int manzil;
  final int page;
  final int ruku;
  final int hizbQuarter;
  final bool isSajda;

  const AyatDetailSearchEntity({
    required this.number,
    required this.audio,
    required this.audioSecondary,
    required this.text,
    required this.reciterEdition,
    required this.surahSearchEntity,
    required this.numberInSurah,
    required this.juz,
    required this.manzil,
    required this.page,
    required this.ruku,
    required this.hizbQuarter,
    required this.isSajda,
  });
}
