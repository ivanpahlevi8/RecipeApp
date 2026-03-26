import 'package:quran_project/features/quran_page_arabic/domain/entities/page_arabic_ayat_entity.dart';

class PageArabicEntity {
  final int pageNumber;
  final List<PageArabicAyatEntity> pageAyats;

  const PageArabicEntity({
    required this.pageNumber,
    required this.pageAyats,
  });
}
