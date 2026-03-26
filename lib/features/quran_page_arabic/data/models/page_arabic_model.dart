import 'package:quran_project/features/quran_page_arabic/data/models/page_arabic_ayat_model.dart';
import 'package:quran_project/features/quran_page_arabic/domain/entities/page_arabic_entity.dart';

class PageArabicModel extends PageArabicEntity {
  PageArabicModel({
    required super.pageNumber,
    required super.pageAyats,
  });

  factory PageArabicModel.fromJson(Map<String, dynamic> jsonData) {
    // create page ayats
    final List<PageArabicAyatModel> pageAyats =
        ((jsonData['ayahs'] ?? []) as List<dynamic>).map(
      (data) {
        return PageArabicAyatModel.fromJson(data);
      },
    ).toList();

    return PageArabicModel(
      pageNumber: jsonData['number'] ?? 0,
      pageAyats: pageAyats,
    );
  }
}
