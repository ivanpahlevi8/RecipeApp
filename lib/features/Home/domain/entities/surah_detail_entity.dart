import 'package:quran_project/features/Home/domain/entities/surah_ayat_entity.dart';

class SurahDetailEntity {
  final int surahNumber;
  final String surahNameArab;
  final String surahNameEnglish;
  final String surahNameTranslation;
  final String surahType;
  final int numberOfAyat;
  final List<SurahAyatEntity> listAyats;

  const SurahDetailEntity({
    required this.surahNumber,
    required this.surahNameArab,
    required this.surahNameEnglish,
    required this.surahNameTranslation,
    required this.surahType,
    required this.numberOfAyat,
    required this.listAyats,
  });
}
