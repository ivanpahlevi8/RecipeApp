import 'package:quran_project/features/Search/data/models/quran_edition_model.dart';
import 'package:quran_project/features/Search/data/models/surah_search_model.dart';
import 'package:quran_project/features/Search/domain/entities/search_entity.dart';

class SearchModel extends SearchEntity {
  SearchModel({
    required super.number,
    required super.englishText,
    required super.edition,
    required super.surah,
    required super.numberInSurah,
  });

  factory SearchModel.fromJson(Map<String, dynamic> jsonData) {
    // create edition model
    QuranEditionModel quranEditionModel = QuranEditionModel.fromJson(
        (jsonData['edition'] ?? {}) as Map<String, dynamic>);

    // create surah model
    SurahSearchModel surahSearchModel = SurahSearchModel.fromJson(
        (jsonData['surah'] ?? {}) as Map<String, dynamic>);

    return SearchModel(
      number: jsonData['number'],
      englishText: jsonData['text'],
      edition: quranEditionModel,
      surah: surahSearchModel,
      numberInSurah: jsonData['numberInSurah'],
    );
  }
}
