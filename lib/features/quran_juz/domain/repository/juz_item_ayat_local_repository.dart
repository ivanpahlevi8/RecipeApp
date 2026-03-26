import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_model.dart';

abstract class JuzItemAyatLocalRepository {
  // create function to get list of item ayat
  Future<Either<Failure, List<JuzItemAyatModel>>> getItemAyatList();

  // create function to insert item ayat
  Future<Either<Failure, String>> insertItemAyat(JuzItemAyatModel itemAyat);

  // create function to delete item ayat
  Future<Either<Failure, String>> deleteItemAyat(String ayatText);
}
