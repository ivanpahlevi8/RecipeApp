import 'package:quran_project/features/Search/domain/entities/quran_edition_entity.dart';
import 'package:quran_project/features/Search/domain/entities/surah_search_entity.dart';

class SearchEntity {
  final int number;
  final String englishText;
  final QuranEditionEntity edition;
  final SurahSearchEntity surah;
  final int numberInSurah;

  const SearchEntity({
    required this.number,
    required this.englishText,
    required this.edition,
    required this.surah,
    required this.numberInSurah,
  });
}
