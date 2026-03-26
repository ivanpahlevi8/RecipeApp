import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_data_entity.dart';

abstract class JuzItemRemoteRepository {
  Future<Either<Failure, JuzItemDataEntity>> getJuzItem({
    required int juzNumber,
  });
}
