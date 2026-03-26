import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_juz/data/datasource/juz_item_ayat_surah_local_datasource.dart';
import 'package:quran_project/features/quran_juz/data/model/juz_item_ayat_surah_model.dart';
import 'package:quran_project/features/quran_juz/domain/repository/juz_item_ayat_surah_local_repository.dart';

class JuzItemAyatSurahLocalRepositoryImpl
    implements JuzItemAyatSurahLocalRepository {
  // create instance of juz item ayat surah local datasource
  final JuzItemAyatSurahLocalDatasource juzItemAyatSurahLocalDatasource;

  // create constructor
  const JuzItemAyatSurahLocalRepositoryImpl(
      {required this.juzItemAyatSurahLocalDatasource});

  @override
  Future<Either<Failure, String>> deleteItemAyatSurah(String surahText) async {
    try {
      // get data
      String getReponse =
          await juzItemAyatSurahLocalDatasource.deleteAyatSurahLocal(surahText);

      // return response
      return right(getReponse);
    } catch (e, s) {
      // return failure
      return left(ServerFailure(
          errorMessage: "Error happen : ${e.toString()}, ${s.toString()}"));
    }
  }

  @override
  Future<Either<Failure, List<JuzItemAyatSurahModel>>>
      getItemAyatSurahList() async {
    try {
      // get item list
      List<JuzItemAyatSurahModel> getList =
          await juzItemAyatSurahLocalDatasource.getAyatSurahLocal();

      // return data
      return right(getList);
    } catch (e, s) {
      // create error message
      String errMsg = "Error Happen : ${e.toString()}, ${s.toString()}";

      // return failure
      return left(ServerFailure(errorMessage: errMsg));
    }
  }

  @override
  Future<Either<Failure, String>> insertItemAyatSurah(
      JuzItemAyatSurahModel item) async {
    try {
      // insert item
      String response =
          await juzItemAyatSurahLocalDatasource.insertAyatSurahLocal(
        item,
      );

      // return response
      return right(response);
    } catch (e, s) {
      // create error message
      String errMsg = "Error Happen : ${e.toString()}, ${s.toString()}";

      // return failure
      return left(ServerFailure(errorMessage: errMsg));
    }
  }
}
