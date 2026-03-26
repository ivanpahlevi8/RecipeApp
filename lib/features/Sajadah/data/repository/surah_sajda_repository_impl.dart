import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Sajadah/data/datasource/surah_sajda_remote_datasource.dart';
import 'package:quran_project/features/Sajadah/data/models/ayat_sajda_list_model.dart';
import 'package:quran_project/features/Sajadah/domain/repository/surah_sajda_repository.dart';

class SurahSajdaRepositoryImpl implements SurahSajdaRepository {
  // create datasource instance
  final SurahSajdaRemoteDatasource surahSajdaRemoteDatasource;

  const SurahSajdaRepositoryImpl({
    required this.surahSajdaRemoteDatasource,
  });

  @override
  Future<Either<Failure, AyatSajdaListModel>> getAyatsSajda() async {
    try {
      // get data
      AyatSajdaListModel getData =
          await surahSajdaRemoteDatasource.getAyatsSajda();

      // return data
      return Right(getData);
    } on ServerException {
      return Left(
          ServerFailure(errorMessage: "Error when getting ayats sajda"));
    }
  }
}
