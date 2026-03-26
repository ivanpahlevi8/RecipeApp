import 'package:quran_project/features/quran_juz/domain/entity/juz_item_ayat_entitiy.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_edition_entity.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_surah_entity.dart';

class JuzItemDataEntity {
  final int dataNumber;
  final List<JuzItemAyatEntitiy> dataAyats;
  final List<JuzItemSurahEntity> dataSurahs;
  final JuzItemEditionEntity dataEdition;

  const JuzItemDataEntity({
    required this.dataNumber,
    required this.dataAyats,
    required this.dataSurahs,
    required this.dataEdition,
  });
}
