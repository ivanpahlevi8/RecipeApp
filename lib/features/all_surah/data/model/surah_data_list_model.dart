import 'package:quran_project/features/all_surah/data/model/surah_data_model.dart';
import 'package:quran_project/features/all_surah/domain/entities/surah_data_list_entity.dart';

class SurahDataListModel extends SurahDataListEntity {
  SurahDataListModel({required super.allSurahList});

  factory SurahDataListModel.fromJson(Map<String, dynamic> jsonData) {
    // get list of surah list
    List<SurahDataModel> allSurah =
        ((jsonData['data'] ?? []) as List<dynamic>).map((e) {
      return SurahDataModel.fromJson(e);
    }).toList();

    return SurahDataListModel(allSurahList: allSurah);
  }
}
