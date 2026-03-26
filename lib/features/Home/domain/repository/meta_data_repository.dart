import 'package:quran_project/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:quran_project/features/Home/domain/entities/meta_data_entity.dart';

abstract class MetaDataRepository {
  Future<Either<Failure, MetaDataEntity>> getMetaDataQuran();
}
