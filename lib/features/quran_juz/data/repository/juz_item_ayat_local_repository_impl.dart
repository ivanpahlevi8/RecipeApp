import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_juz/data/datasource/juz_item_ayat_local_datasource.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_model.dart';
import 'package:quran_project/features/quran_juz/domain/repository/juz_item_ayat_local_repository.dart';

class JuzItemAyatLocalRepositoryImpl implements JuzItemAyatLocalRepository {
  // create instance of item ayat datasource
  final JuzItemAyatLocalDatasource juzItemAyatLocalDatasource;

  const JuzItemAyatLocalRepositoryImpl({
    required this.juzItemAyatLocalDatasource,
  });

  @override
  Future<Either<Failure, String>> deleteItemAyat(String ayatText) async {
    try {
      // get list of item ayat
      String response =
          await juzItemAyatLocalDatasource.deleteAyatItem(ayatText);

      // return response as data
      return right(response);
    } catch (e, s) {
      // return failure
      return left(ServerFailure(
          errorMessage: "Error Happen : ${e.toString()}, ${s.toString()}"));
    }
  }

  @override
  Future<Either<Failure, List<JuzItemAyatModel>>> getItemAyatList() async {
    try {
      // get item ayat list
      List<JuzItemAyatModel> itemAyatList =
          await juzItemAyatLocalDatasource.getListAyatItem();

      // return data
      return right(itemAyatList);
    } catch (e, s) {
      return left(ServerFailure(
          errorMessage: "Error Happen : ${e.toString()}, ${s.toString()}"));
    }
  }

  @override
  Future<Either<Failure, String>> insertItemAyat(
      JuzItemAyatModel itemAyat) async {
    try {
      // insert item ayat
      String response =
          await juzItemAyatLocalDatasource.insertAyatItem(itemAyat);

      // return response as data
      return right(response);
    } catch (e, s) {
      // return as failure
      return left(ServerFailure(
          errorMessage: "Error Happen : ${e.toString()}, ${s.toString()}"));
    }
  }
}
