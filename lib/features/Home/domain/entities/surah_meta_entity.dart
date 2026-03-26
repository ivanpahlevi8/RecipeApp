class SurahMetaEntity {
  final int suratNumber;
  final String suratNameArab;
  final String suratNameEnglish;
  final String suratEnglishTranslation;
  final int numAyatSurat;
  final String tipeSurat;

  const SurahMetaEntity({
    required this.suratNumber,
    required this.suratNameArab,
    required this.suratNameEnglish,
    required this.suratEnglishTranslation,
    required this.numAyatSurat,
    required this.tipeSurat,
  });
}
