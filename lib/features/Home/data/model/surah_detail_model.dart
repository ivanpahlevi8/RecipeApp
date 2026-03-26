import 'package:quran_project/features/Home/data/model/surah_ayat_model.dart';
import 'package:quran_project/features/Home/domain/entities/surah_detail_entity.dart';

class SurahDetailModel extends SurahDetailEntity {
  SurahDetailModel({
    required super.surahNumber,
    required super.surahNameArab,
    required super.surahNameEnglish,
    required super.surahNameTranslation,
    required super.surahType,
    required super.numberOfAyat,
    required super.listAyats,
  });

  factory SurahDetailModel.fromJson(Map<String, dynamic> jsonData) {
    // create list of ayats
    List<SurahAyatModel> listOfAyat =
        ((jsonData['ayahs'] ?? []) as List<dynamic>).map((data) {
      return SurahAyatModel.fromJson(data);
    }).toList();

    return SurahDetailModel(
      surahNumber: jsonData['number'] ?? 0,
      surahNameArab: jsonData['name'] ?? "",
      surahNameEnglish: jsonData['englishName'] ?? "",
      surahNameTranslation: jsonData['englishNameTranslation'] ?? "",
      surahType: jsonData['revelationType'] ?? "",
      numberOfAyat: jsonData['numberOfAyahs'] ?? 0,
      listAyats: listOfAyat,
    );
  }
}
