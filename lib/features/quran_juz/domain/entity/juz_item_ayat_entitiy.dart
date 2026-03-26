import 'package:quran_project/features/quran_juz/domain/entity/juz_item_ayat_surah_entity.dart';

class JuzItemAyatEntitiy {
  final int ayatNumber;
  final String ayatText;
  final JuzItemAyatSurahEntity ayatSurah;
  final int ayatNumberInSurah;
  final int ayatJuzNumber;
  final int ayatManzilNumber;
  final int ayatPageNumber;
  final int ayatRukuNumber;
  final int ayatHizbQuarter;
  final bool ayatSajda;

  const JuzItemAyatEntitiy({
    required this.ayatNumber,
    required this.ayatText,
    required this.ayatSurah,
    required this.ayatNumberInSurah,
    required this.ayatJuzNumber,
    required this.ayatManzilNumber,
    required this.ayatPageNumber,
    required this.ayatRukuNumber,
    required this.ayatHizbQuarter,
    required this.ayatSajda,
  });
}
