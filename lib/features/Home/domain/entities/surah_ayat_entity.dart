class SurahAyatEntity {
  final int ayatNumber;
  final String ayatText;
  final int numberAyatInSurah;
  final int juzInfo;
  final int manzilInfo;
  final int quranPage;
  final int ruku;
  final int hizbQuarter;
  final bool isSajda;

  const SurahAyatEntity({
    required this.ayatNumber,
    required this.ayatText,
    required this.numberAyatInSurah,
    required this.juzInfo,
    required this.manzilInfo,
    required this.quranPage,
    required this.ruku,
    required this.hizbQuarter,
    required this.isSajda,
  });
}
