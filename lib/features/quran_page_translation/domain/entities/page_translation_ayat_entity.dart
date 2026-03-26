import 'package:quran_project/features/quran_page_translation/domain/entities/page_translation_surah_entity.dart';

class PageTranslationAyatEntity {
  final int ayatNumber;
  final String ayatText;
  final PageTranslationSurahEntity ayatPageSurah;
  final int ayatNumberInSurah;
  final int ayatNumberInJuz;
  final int ayatNumberInManzil;
  final int ayatNumberInPage;
  final int ayatNumberRuku;
  final int ayatNumberHizbQuarter;
  final bool ayatSajda;

  const PageTranslationAyatEntity({
    required this.ayatNumber,
    required this.ayatText,
    required this.ayatPageSurah,
    required this.ayatNumberInSurah,
    required this.ayatNumberInJuz,
    required this.ayatNumberInManzil,
    required this.ayatNumberInPage,
    required this.ayatNumberRuku,
    required this.ayatNumberHizbQuarter,
    required this.ayatSajda,
  });
}
