import 'package:quran_project/features/quran_page_translation/data/model/page_translation_ayat_model.dart';
import 'package:quran_project/features/quran_page_translation/domain/entities/page_translation_entity.dart';

class PageTranslationModel extends PageTranslationEntity {
  PageTranslationModel({
    required super.number,
    required super.ayats,
  });

  factory PageTranslationModel.fromJson(Map<String, dynamic> jsonData) {
    // create ayat list object
    final List<PageTranslationAyatModel> ayatList =
        ((jsonData['ayahs'] ?? []) as List<dynamic>).map((data) {
      return PageTranslationAyatModel.fromJson(data);
    }).toList();

    return PageTranslationModel(
      number: jsonData['number'],
      ayats: ayatList,
    );
  }
}
