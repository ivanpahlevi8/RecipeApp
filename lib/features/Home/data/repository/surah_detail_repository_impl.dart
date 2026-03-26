import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Home/data/datasource/surah_detail_remote_datasource.dart';
import 'package:quran_project/features/Home/data/model/surah_detail_model.dart';
import 'package:quran_project/features/Home/domain/entities/surah_detail_entity.dart';
import 'package:quran_project/features/Home/domain/repository/surah_detail_repository.dart';

class SurahDetailRepositoryImpl extends SurahDetailRepository {
  // create instance of surah detail datasource
  final SurahDetailRemoteDatasourceImpl surahDetailRemoteDatasource;

  SurahDetailRepositoryImpl({
    required this.surahDetailRemoteDatasource,
  });

  @override
  Future<Either<Failure, SurahDetailEntity>> getSurahDetail(
      {required int surahNumber}) async {
    try {
      // get data
      SurahDetailModel getData =
          await surahDetailRemoteDatasource.getSurahDetailModel(
        surahNumber: surahNumber.toString(),
      );

      return Right(getData);
    } on ServerException {
      return Left(
        ServerFailure(errorMessage: "Error when getting surah detail"),
      );
    }
  }
}
