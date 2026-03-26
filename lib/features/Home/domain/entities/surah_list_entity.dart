import 'package:quran_project/features/Home/domain/entities/surah_meta_entity.dart';

class SurahListEntity {
  final int numSurah;
  final List<SurahMetaEntity> surahRefernce;

  const SurahListEntity({
    required this.numSurah,
    required this.surahRefernce,
  });
}
