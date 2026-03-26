import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/exceptions.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Home/data/datasource/meta_data_remote_datasource.dart';
import 'package:quran_project/features/Home/domain/entities/meta_data_entity.dart';
import 'package:quran_project/features/Home/domain/repository/meta_data_repository.dart';

class MetaDataRepositoryImpl implements MetaDataRepository {
  // create instance of remote datasoource
  final MetaDataRemoteDatasourceImpl metaDataRemoteDatasource;

  const MetaDataRepositoryImpl({
    required this.metaDataRemoteDatasource,
  });

  @override
  Future<Either<Failure, MetaDataEntity>> getMetaDataQuran() async {
    try {
      // get data
      var response = await metaDataRemoteDatasource.getMetaDataQuran();

      return Right(response);
    } on ServerException {
      return Left(
          ServerFailure(errorMessage: "Error when getting Al-Quran Meta Data"));
    }
  }
}
