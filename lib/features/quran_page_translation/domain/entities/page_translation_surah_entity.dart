class PageTranslationSurahEntity {
  final int surahNumber;
  final String surahNameArab;
  final String surahNameEnglish;
  final String surahNameTranslationEnglish;
  final String surahNameRevelationType;
  final int numberOfAyats;

  const PageTranslationSurahEntity({
    required this.surahNumber,
    required this.surahNameEnglish,
    required this.surahNameTranslationEnglish,
    required this.surahNameRevelationType,
    required this.surahNameArab,
    required this.numberOfAyats,
  });
}
