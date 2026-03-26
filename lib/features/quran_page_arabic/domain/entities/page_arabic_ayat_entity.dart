import 'package:quran_project/features/quran_page_arabic/domain/entities/page_arabic_ayat_surah_entity.dart';

class PageArabicAyatEntity {
  final int ayatNumber;
  final String ayatText;
  final PageArabicAyatSurahEntity ayatSurah;
  final int ayatNumberInSurah;
  final int ayatJuz;
  final int ayatManzil;
  final int ayatPage;
  final int ayatRuku;
  final int ayatHizbQuarter;
  final bool ayatSajda;

  const PageArabicAyatEntity({
    required this.ayatNumber,
    required this.ayatText,
    required this.ayatSurah,
    required this.ayatNumberInSurah,
    required this.ayatJuz,
    required this.ayatManzil,
    required this.ayatPage,
    required this.ayatRuku,
    required this.ayatHizbQuarter,
    required this.ayatSajda,
  });
}
