import 'package:quran_project/features/Home/data/model/surah_meta_model.dart';
import 'package:quran_project/features/Home/domain/entities/surah_list_entity.dart';

class SurahListModel extends SurahListEntity {
  SurahListModel({
    required super.numSurah,
    required super.surahRefernce,
  });

  factory SurahListModel.fromJson(Map<String, dynamic> dataJson) {
    // craete list of surah reference
    List<SurahMetaModel> surahReference =
        ((dataJson['references'] ?? []) as List<dynamic>).map((data) {
      return SurahMetaModel.fromJson(data);
    }).toList();

    return SurahListModel(
      numSurah: dataJson['count'],
      surahRefernce: surahReference,
    );
  }
}
