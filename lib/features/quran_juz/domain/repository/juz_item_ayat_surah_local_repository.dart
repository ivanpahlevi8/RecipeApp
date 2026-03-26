import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_surah_model.dart';

abstract class JuzItemAyatSurahLocalRepository {
  // create function to insert ayat surah collection
  Future<Either<Failure, String>> insertItemAyatSurah(
      JuzItemAyatSurahModel item);

  // create function to get list of ayat surah collection
  Future<Either<Failure, List<JuzItemAyatSurahModel>>> getItemAyatSurahList();

  // create function to delete ayat surah collection
  Future<Either<Failure, String>> deleteItemAyatSurah(String surahText);
}
