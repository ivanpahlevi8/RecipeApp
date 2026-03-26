import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_surah_model.dart';
import 'package:quran_project/features/quran_juz/domain/repository/juz_item_ayat_surah_local_repository.dart';

class JuzItemAyatSurahLocalUsecase {
  // create instance of ayat surah local repo
  final JuzItemAyatSurahLocalRepository juzItemAyatSurahLocalRepository;

  // create constructor
  const JuzItemAyatSurahLocalUsecase(
      {required this.juzItemAyatSurahLocalRepository});

  // create function to delete item ayat surah
  Future<Either<Failure, String>> deleteItemAyatSurah(String surahText) async {
    return juzItemAyatSurahLocalRepository.deleteItemAyatSurah(surahText);
  }

  // create function to ayat surah list
  Future<Either<Failure, List<JuzItemAyatSurahModel>>>
      getItemAyatSurahList() async {
    return juzItemAyatSurahLocalRepository.getItemAyatSurahList();
  }

  // create function to insert ayat surah list
  Future<Either<Failure, String>> insertItemAyatSurah(
      JuzItemAyatSurahModel item) async {
    return juzItemAyatSurahLocalRepository.insertItemAyatSurah(item);
  }
}
