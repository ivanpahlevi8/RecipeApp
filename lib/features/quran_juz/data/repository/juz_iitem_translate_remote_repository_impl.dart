import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_juz/data/datasource/juz_item_translate_remote_datasource.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_data_entity.dart';
import 'package:quran_project/features/quran_juz/domain/repository/juz_item_translate_remote_repository.dart';

class JuzIitemTranslateRemoteRepositoryImpl
    implements JuzItemTranslateRemoteRepository {
  // create instance of datasource
  final JuzItemTranslateRemoteDatasource juzItemTranslateRemoteDatasource;

  const JuzIitemTranslateRemoteRepositoryImpl({
    required this.juzItemTranslateRemoteDatasource,
  });

  @override
  Future<Either<Failure, JuzItemDataEntity>> getJuz(int juzNum) async {
    try {
      // get data
      JuzItemDataEntity getData =
          await juzItemTranslateRemoteDatasource.getJuzItemTranslate(
        juzNum: juzNum,
      );

      // return right
      return Right(
        getData,
      );
    } on ServerException {
      // return exception
      return Left(
        ServerFailure(
            errorMessage: "Error when getting juz : $ServerException"),
      );
    }
  }
}
