import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/all_surah/data/datasource/all_surah_remote_datasource.dart';
import 'package:quran_project/features/all_surah/domain/entities/surah_data_list_entity.dart';
import 'package:quran_project/features/all_surah/domain/repository/all_surah_repository.dart';

class AllSurahRepositoryImpl implements AllSurahRepository {
  // create instance of datasource
  final AllSurahRemoteDatasource allSurahRemoteDatasource;

  const AllSurahRepositoryImpl({
    required this.allSurahRemoteDatasource,
  });

  @override
  Future<Either<Failure, SurahDataListEntity>> getAllSurah() async {
    try {
      // get data
      var data = await allSurahRemoteDatasource.getAllSurahList();

      return Right(data);
    } on ServerException {
      return Left(
          ServerFailure(errorMessage: "Error when getting all surah list"));
    }
  }
}
