import 'package:quran_project/features/Home/domain/entities/ayat_meta_entity.dart';
import 'package:quran_project/features/Home/domain/entities/surah_list_entity.dart';

class MetaDataEntity {
  final AyatMetaEntity ayatMetaEntity;
  final SurahListEntity surahListEntity;

  const MetaDataEntity({
    required this.ayatMetaEntity,
    required this.surahListEntity,
  });
}
