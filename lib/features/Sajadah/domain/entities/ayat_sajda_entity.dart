import 'package:quran_project/features/Sajadah/domain/entities/sajda_entity.dart';
import 'package:quran_project/features/Sajadah/domain/entities/surah_sajda_entity.dart';

class AyatSajdaEntity {
  final int number;
  final String text;
  final SurahSajdaEntity surahSajdaEntity;
  final int numberInSurah;
  final int juz;
  final int manzil;
  final int page;
  final int ruku;
  final int hizbQuarter;
  final SajdaEntity sajdaEntity;

  const AyatSajdaEntity({
    required this.number,
    required this.text,
    required this.surahSajdaEntity,
    required this.numberInSurah,
    required this.juz,
    required this.manzil,
    required this.page,
    required this.ruku,
    required this.hizbQuarter,
    required this.sajdaEntity,
  });
}
