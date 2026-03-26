class SurahAyatAudioEntity {
  final int ayatNumberQuran;
  final String audioSource;
  final List<String> audioSecondary;
  final String surahArabText;
  final int ayatNumberSurah;
  final int juzNumber;
  final int manzilNumber;
  final int pageNumber;
  final int rukuNumber;
  final int hizbQuarter;
  final bool isSajadah;

  const SurahAyatAudioEntity({
    required this.ayatNumberQuran,
    required this.audioSource,
    required this.audioSecondary,
    required this.surahArabText,
    required this.ayatNumberSurah,
    required this.juzNumber,
    required this.manzilNumber,
    required this.pageNumber,
    required this.rukuNumber,
    required this.hizbQuarter,
    required this.isSajadah,
  });
}
