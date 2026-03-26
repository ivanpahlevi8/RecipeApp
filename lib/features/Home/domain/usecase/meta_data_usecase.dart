import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/Home/data/repository/meta_data_repository_impl.dart';
import 'package:quran_project/features/Home/domain/entities/meta_data_entity.dart';

class MetaDataUsecase {
  // create instance of repository
  final MetaDataRepositoryImpl metaDataRepository;

  const MetaDataUsecase({
    required this.metaDataRepository,
  });

  Future<Either<Failure, MetaDataEntity>> getQuranMetaData() async {
    return await metaDataRepository.getMetaDataQuran();
  }
}
