import 'package:dartz/dartz.dart';
import 'package:quran_project/core/errors/failure.dart';
import 'package:quran_project/features/quran_juz/domain/entity/juz_item_data_entity.dart';
import 'package:quran_project/features/quran_juz/domain/repository/juz_item_remote_repository.dart';

class JuzItemUsecase {
  // create instance of repository
  final JuzItemRemoteRepository juzItemRemoteRepository;

  const JuzItemUsecase({
    required this.juzItemRemoteRepository,
  });

  Future<Either<Failure, JuzItemDataEntity>> getJuzItemData({
    required int juzNum,
  }) async {
    // get data
    var getData = await juzItemRemoteRepository.getJuzItem(juzNumber: juzNum);

    // return data
    return getData;
  }
}
