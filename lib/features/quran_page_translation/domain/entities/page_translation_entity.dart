import 'package:quran_project/features/quran_page_translation/domain/entities/page_translation_ayat_entity.dart';

class PageTranslationEntity {
  final int number;
  final List<PageTranslationAyatEntity> ayats;

  const PageTranslationEntity({
    required this.number,
    required this.ayats,
  });
}
