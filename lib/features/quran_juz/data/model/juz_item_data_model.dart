import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_model.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_edition_model.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_surah_model.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_data_entity.dart';

class JuzItemDataModel extends JuzItemDataEntity {
  JuzItemDataModel({
    required super.dataNumber,
    required super.dataAyats,
    required super.dataSurahs,
    required super.dataEdition,
  });

  factory JuzItemDataModel.fromJson(Map<String, dynamic> jsonData) {
    // populated ayat data
    final List<JuzItemAyatModel> ayatData =
        ((jsonData['ayahs'] ?? []) as List<dynamic>).map((e) {
      return JuzItemAyatModel.fromJson(e);
    }).toList();

    // populated surah data
    final List<JuzItemSurahModel> surahData =
        ((jsonData['surahs'] ?? {}) as Map<String, dynamic>)
            .values
            .map((element) {
      return JuzItemSurahModel.fromJson(element);
    }).toList();

    // populated data edition
    final JuzItemEditionModel juzEdition = JuzItemEditionModel.fromJson(
      ((jsonData['edition'] ?? {}) as Map<String, dynamic>),
    );

    // return model
    return JuzItemDataModel(
      dataNumber: jsonData['number'] ?? 0,
      dataAyats: ayatData,
      dataSurahs: surahData,
      dataEdition: juzEdition,
    );
  }
}
