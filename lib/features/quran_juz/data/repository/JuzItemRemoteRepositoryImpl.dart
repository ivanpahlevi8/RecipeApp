import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_juz/data/datasource/juz_item_remote_datasource.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_data_entity.dart';
import 'package:quran_project/features/quran_juz/domain/repository/juz_item_remote_repository.dart';

class JuzItemRemoteRepositoryImpl implements JuzItemRemoteRepository {
  // create instance of remote data source
  final JuzItemRemoteDatasource juzItemRemoteDatasource;

  const JuzItemRemoteRepositoryImpl({
    required this.juzItemRemoteDatasource,
  });

  @override
  Future<Either<Failure, JuzItemDataEntity>> getJuzItem(
      {required int juzNumber}) async {
    try {
      // get data
      final getData = await juzItemRemoteDatasource.getJuzItemDataModel(
        juzNumber: juzNumber,
      );

      // return data
      return Right(
        getData,
      );
    } on ServerException {
      return Left(
        ServerFailure(
            errorMessage:
                "Error when getting juz data with juz number : $juzNumber"),
      );
    }
  }
}
