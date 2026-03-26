import 'package:quran_project/features/quran_juz/domain/entity/juz_item_ayat_entitiy.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_ayat_surah_entity.dart';

class JuzItemSurahAyatDataEntity {
  final JuzItemAyatSurahEntity surahEntity;
  final List<JuzItemAyatEntitiy> ayatEntity;

  const JuzItemSurahAyatDataEntity({
    required this.surahEntity,
    required this.ayatEntity,
  });
}
