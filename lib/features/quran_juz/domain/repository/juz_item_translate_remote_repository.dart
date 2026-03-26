import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_data_entity.dart';

abstract class JuzItemTranslateRemoteRepository {
  // create function to get juz item
  Future<Either<Failure, JuzItemDataEntity>> getJuz(int juzNum);
}
