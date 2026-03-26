import 'package:quran_project/features/Home/data/model/ayat_meta_model.dart';
import 'package:quran_project/features/Home/data/model/surah_list_model.dart';
import 'package:quran_project/features/Home/domain/entities/meta_data_entity.dart';

class MetaDataModel extends MetaDataEntity {
  MetaDataModel({
    required super.ayatMetaEntity,
    required super.surahListEntity,
  });

  factory MetaDataModel.fromJson(Map<String, dynamic> dataJson) {
    return MetaDataModel(
      ayatMetaEntity: AyatMetaModel.fromJson(dataJson['ayahs']),
      surahListEntity: SurahListModel.fromJson(dataJson['surahs']),
    );
  }
}
