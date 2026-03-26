import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_model.dart';
import 'package:quran_project/features/quran_juz/domain/repository/juz_item_ayat_local_repository.dart';

class JuzItemAyatLocalUsecase {
  // create object of juz item repositiry
  final JuzItemAyatLocalRepository juzItemAyatLocalRepository;

  const JuzItemAyatLocalUsecase({
    required this.juzItemAyatLocalRepository,
  });

  // create function to get list of item ayat
  Future<Either<Failure, List<JuzItemAyatModel>>> getItemAyatList() {
    return juzItemAyatLocalRepository.getItemAyatList();
  }

  // create fucntion to insert item ayat
  Future<Either<Failure, String>> insertItemAyat(JuzItemAyatModel juzItemAyat) {
    return juzItemAyatLocalRepository.insertItemAyat(juzItemAyat);
  }

  // create function to delete item ayat
  Future<Either<Failure, String>> deleteItemAyat(String ayatText) {
    return juzItemAyatLocalRepository.deleteItemAyat(ayatText);
  }
}
